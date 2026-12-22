import Component from '@glimmer/component';
import { tracked } from '@glimmer/tracking';
import { on } from '@ember/modifier';
import { fn } from '@ember/helper';
import { site } from '../data/site';
import {
  aantalNachten,
  maandRooster,
  nachtBezet,
  periodeVrij,
  toonDag,
  toonDatum,
  vandaag,
} from '../utils/datum';
import { verstuurAanvraag } from '../utils/api';

const WEEKDAGEN = ['ma', 'di', 'wo', 'do', 'vr', 'za', 'zo'];
const MAX_MAANDEN = 17;

export default class Reserveren extends Component {
  vandaag = vandaag();
  @tracked verschuiving = 0;
  @tracked van = '';
  @tracked tot = '';
  @tracked fout = null;
  @tracked bezig = false;
  @tracked verstuurd = false;

  get maanden() {
    return [0, 1].map((i) => {
      const { titel, dagen } = maandRooster(
        this.vandaag,
        this.verschuiving + i,
      );
      return { titel, dagen: dagen.map((d) => this.maakDag(d)) };
    });
  }

  maakDag(iso) {
    if (!iso) return { leeg: true };
    const { van, tot, vandaag } = this;
    const bezet = nachtBezet(iso, this.args.bezet);
    // Een bezette nacht kan nog wel vertrekdag zijn van de gekozen periode.
    const kanVertrek =
      van && !tot && iso > van && periodeVrij(van, iso, this.args.bezet);
    const gekozen = iso === van || iso === tot;
    const klassen = ['dag'];
    if (bezet) klassen.push('bezet');
    if (gekozen) klassen.push('gekozen');
    if (tot && iso > van && iso < tot) klassen.push('tussen');
    const staat = iso === van ? 'aankomst' : iso === tot ? 'vertrek' : '';
    return {
      iso,
      nummer: Number(iso.slice(8)),
      klasse: klassen.join(' '),
      uit: iso < vandaag || (bezet && !kanVertrek && !gekozen),
      gekozen: gekozen ? 'true' : 'false',
      label: [toonDag(iso), bezet && 'bezet', staat].filter(Boolean).join(', '),
    };
  }

  get isEerste() {
    return this.verschuiving <= 0;
  }
  get isLaatste() {
    return this.verschuiving >= MAX_MAANDEN;
  }

  get samenvatting() {
    if (!this.van) return 'Kies je aankomstdag.';
    if (!this.tot)
      return `Aankomst op ${toonDatum(this.van)}. Kies nu je vertrekdag.`;
    const n = aantalNachten(this.van, this.tot);
    return `Van ${toonDatum(this.van)} tot ${toonDatum(this.tot)}, ${n} ${n === 1 ? 'nacht' : 'nachten'}.`;
  }

  blader = (stap) => {
    this.verschuiving = Math.min(
      MAX_MAANDEN,
      Math.max(0, this.verschuiving + stap),
    );
  };

  kies = (iso) => {
    this.fout = null;
    const nieuw =
      !this.van ||
      this.tot ||
      iso <= this.van ||
      !periodeVrij(this.van, iso, this.args.bezet);
    if (nieuw) {
      this.van = iso;
      this.tot = '';
    } else {
      this.tot = iso;
    }
  };

  zet = (veld, event) => {
    this[veld] = event.target.value;
    this.fout = null;
  };

  verstuur = async (event) => {
    event.preventDefault();
    this.fout = null;
    if (!this.van || !this.tot || this.tot <= this.van) {
      this.fout = 'Kies een aankomstdag en een latere vertrekdag.';
      return;
    }
    if (!periodeVrij(this.van, this.tot, this.args.bezet)) {
      this.fout = 'In die periode is de gîte al bezet. Kies andere datums.';
      return;
    }
    const velden = Object.fromEntries(new FormData(event.target));
    this.bezig = true;
    try {
      await verstuurAanvraag({ ...velden, personen: Number(velden.personen) });
      this.verstuurd = true;
    } catch (e) {
      this.fout = e.message;
    } finally {
      this.bezig = false;
    }
  };

  <template>
    {{#if this.verstuurd}}
      <div class="bedankt" role="status">
        <h3>Je aanvraag is verstuurd</h3>
        <p>{{this.samenvatting}}</p>
        <p>We bekijken ze persoonlijk en antwoorden per e-mail. Je verblijf ligt
          pas vast wanneer wij het bevestigen.</p>
      </div>
    {{else}}
      <div class="reserveren">
        <div class="kalender">
          {{#if @mislukt}}
            <p class="fout">De kalender kon niet geladen worden. Je kan wel een
              aanvraag sturen; wij kijken na of je datums vrij zijn.</p>
          {{/if}}
          <div class="kalender-knoppen">
            <button
              type="button"
              disabled={{this.isEerste}}
              {{on "click" (fn this.blader -1)}}
            >Vorige maand</button>
            <button
              type="button"
              disabled={{this.isLaatste}}
              {{on "click" (fn this.blader 1)}}
            >Volgende maand</button>
          </div>
          <div class="maanden">
            {{#each this.maanden as |maand|}}
              <div class="maand" role="group" aria-label={{maand.titel}}>
                <h3>{{maand.titel}}</h3>
                <div class="rooster">
                  {{#each WEEKDAGEN as |w|}}
                    <span class="weekdag" aria-hidden="true">{{w}}</span>
                  {{/each}}
                  {{#each maand.dagen as |dag|}}
                    {{#if dag.leeg}}
                      <span></span>
                    {{else}}
                      <button
                        type="button"
                        class={{dag.klasse}}
                        disabled={{dag.uit}}
                        aria-pressed={{dag.gekozen}}
                        aria-label={{dag.label}}
                        {{on "click" (fn this.kies dag.iso)}}
                      >{{dag.nummer}}</button>
                    {{/if}}
                  {{/each}}
                </div>
              </div>
            {{/each}}
          </div>
          <p class="legende"><span class="staal"></span>
            Doorstreept is bezet</p>
        </div>

        <form {{on "submit" this.verstuur}}>
          <p class="samenvatting" aria-live="polite">{{this.samenvatting}}</p>
          <div class="twee">
            <label>Aankomst
              <input
                type="date"
                name="van"
                required
                min={{this.vandaag}}
                value={{this.van}}
                {{on "change" (fn this.zet "van")}}
              /></label>
            <label>Vertrek
              <input
                type="date"
                name="tot"
                required
                min={{this.vandaag}}
                value={{this.tot}}
                {{on "change" (fn this.zet "tot")}}
              /></label>
          </div>
          <label>Aantal personen
            <select name="personen">
              <option value="1">1 persoon</option>
              <option value="2" selected>2 personen</option>
              <option value="3">3 personen</option>
              <option value="4">4 personen</option>
            </select></label>
          <label>Naam
            <input
              name="naam"
              required
              maxlength="120"
              autocomplete="name"
            /></label>
          <label>E-mailadres
            <input
              type="email"
              name="email"
              required
              maxlength="200"
              autocomplete="email"
            /></label>
          <label>Telefoon, als je wil
            <input
              type="tel"
              name="telefoon"
              maxlength="40"
              autocomplete="tel"
            /></label>
          <label>Bericht, als je wil
            <textarea
              name="bericht"
              rows="3"
              maxlength="2000"
            ></textarea></label>
          <div class="lokveld" aria-hidden="true"><label>Website
              <input
                name="website"
                tabindex="-1"
                autocomplete="off"
              /></label></div>
          {{#if this.fout}}<p class="fout" role="alert">{{this.fout}}</p>{{/if}}
          <button type="submit" class="knop" disabled={{this.bezig}}>
            {{if this.bezig "Bezig met versturen" "Aanvraag versturen"}}
          </button>
          <p class="klein">Dit is een vrijblijvende aanvraag. Je kan ook
            <a href={{site.airbnb}} rel="noopener">via Airbnb boeken</a>.</p>
        </form>
      </div>
    {{/if}}
  </template>
}
