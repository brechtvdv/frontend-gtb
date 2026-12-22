import { pageTitle } from 'ember-page-title';
import { site } from '../data/site';
import Tekst from '../components/tekst';

<template>
  {{pageTitle "Privacy"}}
  <div class="pagina proza">
    <h1>Privacy</h1>
    <p>Verantwoordelijke voor deze site:
      <Tekst @tekst={{site.uitbater}} />,
      <Tekst @tekst={{site.adres}} />.</p>
    <h2>Wat we bewaren</h2>
    <p>Stuur je een aanvraag, dan bewaren we je naam, e-mailadres,
      telefoonnummer, datums en bericht. We gebruiken die alleen om je aanvraag
      te beantwoorden en je verblijf te regelen. We bewaren ze
      <Tekst @tekst="[bewaartermijn]" />
      en verkopen of delen ze niet voor reclame.</p>
    <h2>Cookies</h2>
    <p>De site gebruikt een technische sessiecookie die nodig is om te werken.
      Er zijn geen advertentie- of volgcookies.</p>
    <h2>Je rechten</h2>
    <p>Je kan je gegevens altijd opvragen, laten verbeteren of laten wissen
      {{#if site.email}}via
        <a href="mailto:{{site.email}}">{{site.email}}</a>{{else}}via
        <Tekst @tekst="[e-mailadres]" />{{/if}}. Ben je het niet eens met hoe we
      ermee omgaan, dan kan je terecht bij de
      <a
        href="https://www.gegevensbeschermingsautoriteit.be"
        rel="noopener"
      >Gegevensbeschermingsautoriteit</a>.</p>
  </div>
</template>
