import { LinkTo } from '@ember/routing';
import { get } from '@ember/helper';
import { fotos, praktisch } from '../data/site';
import { toonDatum } from '../utils/datum';
import Foto from '../components/foto';
import Reserveren from '../components/reserveren';
import Tekst from '../components/tekst';

<template>
  <section class="hero">
    <div class="hero-tekst">
      <h1>Logeren op een hoeve tussen twee beken</h1>
      <p class="inleiding">Een gîte voor vier in een oude vierkantshoeve in
        Sint-Goriks-Oudenhove, in de Vlaamse Ardennen. Vanaf de hoeve stap je zo
        de Steenbergse bossen in.</p>
      <p class="acties">
        <a class="knop" href="#reserveren">Bekijk vrije data</a>
        <a href="#praktisch">Wat je er vindt</a>
      </p>
    </div>
    <img
      class="hero-kaart"
      src="/kaart.svg"
      width="435"
      height="530"
      alt="Getekende kaart: de hoeve op haar perceel, waar twee beken met bomen langs de oevers samenkomen"
    />
  </section>

  <section class="fotos" aria-label="Foto's">
    {{#each fotos as |foto|}}
      <Foto @foto={{foto}} class={{if foto.breed "breed"}} />
    {{/each}}
  </section>

  <section class="kolommen">
    <h2>De dag begint op de binnenkoer</h2>
    <div class="proza">
      <p>De vier vleugels van de hoeve sluiten het erf af van de wereld. Je
        parkeert op het terrein, zet je tas neer en bent er. Koken doe je in je
        eigen keuken.</p>
      <p>Trek je wandelschoenen aan en je staat meteen in de Steenbergse bossen:
        een lappendeken van bos, grasland, akkers en beken. In het voorjaar
        kleuren bosanemonen er de bodem wit, en met wat geduld zie je een ree.
      </p>
      <p><LinkTo @route="in-de-buurt">Wandelingen, fietsroutes en adressen in de
          buurt</LinkTo></p>
    </div>
  </section>

  <section class="kolommen" id="praktisch">
    <h2>Praktisch</h2>
    <dl class="praktisch">
      {{#each praktisch as |rij|}}
        <div><dt>{{get rij 0}}</dt><dd><Tekst @tekst={{get rij 1}} /></dd></div>
      {{/each}}
    </dl>
  </section>

  <section class="perceel" id="reserveren">
    <div class="perceel-binnen">
      <h2>Wanneer kom je?</h2>
      <Reserveren
        @bezet={{@model.bezet.items}}
        @mislukt={{@model.bezet.mislukt}}
      />
    </div>
  </section>

  {{#if @model.nieuws}}
    <section class="kolommen">
      <h2>Laatste nieuws</h2>
      <div class="proza">
        <h3>{{@model.nieuws.title}}</h3>
        <p class="datum">{{toonDatum @model.nieuws.published}}</p>
        <p><LinkTo @route="nieuws">Lees het bericht</LinkTo></p>
      </div>
    </section>
  {{/if}}
</template>
