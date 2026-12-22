import { pageTitle } from 'ember-page-title';
import Laadfout from '../components/laadfout';
import Tekst from '../components/tekst';

<template>
  {{pageTitle "In de buurt"}}
  <div class="pagina">
    <h1>Op pad vanaf de hoeve</h1>
    <p class="inleiding">Wandelen, fietsen, kijken en eten in Zottegem en de
      Zwalmstreek. Kijk openingsuren even na voor je vertrekt.</p>
    {{#if @model.mislukt}}<Laadfout />{{/if}}
    {{#each @model.groepen key="naam" as |groep|}}
      <section class="groep">
        <h2>{{groep.naam}}</h2>
        <ul>
          {{#each groep.tips key="id" as |tip|}}
            <li>
              <h3>
                {{#if tip.link}}
                  <a href={{tip.link}} rel="noopener">{{tip.name}}</a>
                {{else}}
                  <Tekst @tekst={{tip.name}} />
                {{/if}}
              </h3>
              <p><Tekst @tekst={{tip.description}} /></p>
              <p class="datum"><Tekst @tekst={{tip.facts}} /></p>
            </li>
          {{/each}}
        </ul>
      </section>
    {{/each}}
  </div>
</template>
