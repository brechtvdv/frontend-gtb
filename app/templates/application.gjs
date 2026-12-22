import { pageTitle } from 'ember-page-title';
import { LinkTo } from '@ember/routing';
import { site } from '../data/site';
import Tekst from '../components/tekst';

<template>
  {{pageTitle "'t Goed tussen Beken"}}
  <a class="overslaan" href="#inhoud">Naar de inhoud</a>
  <header class="kop">
    <LinkTo @route="index" class="woordmerk"><img
        src="/woordmerk.svg"
        alt="'t Goed tussen Beken"
        width="1185"
        height="82"
      /></LinkTo>
    <nav aria-label="Hoofdmenu">
      <LinkTo @route="index">De gîte</LinkTo>
      <LinkTo @route="in-de-buurt">In de buurt</LinkTo>
      <LinkTo @route="nieuws">Nieuws</LinkTo>
      <LinkTo @route="geschiedenis">Geschiedenis</LinkTo>
      <LinkTo @route="hoeveproducten">Hoeveproducten</LinkTo>
      <LinkTo @route="toekomst">Toekomst</LinkTo>
    </nav>
    <a class="knop kop-knop" href="/#reserveren">Reserveren</a>
  </header>

  <main id="inhoud" tabindex="-1">{{outlet}}</main>

  <footer class="voet">
    <img class="voet-kaart" src="/kaart-nacht.svg" alt="" loading="lazy" />
    <div class="voet-tekst">
      <img
        class="voet-merk"
        src="/woordmerk-licht.svg"
        alt="'t Goed tussen Beken"
        width="1185"
        height="82"
      />
      <address>
        <p><Tekst @tekst={{site.adres}} /></p>
        {{#if site.email}}<p><a
              href="mailto:{{site.email}}"
            >{{site.email}}</a></p>{{/if}}
        {{#if site.telefoon}}<p><a
              href="tel:{{site.telefoon}}"
            >{{site.telefoon}}</a></p>{{/if}}
      </address>
      <ul>
        <li><a href={{site.instagram}} rel="noopener">Instagram</a></li>
        <li><a href={{site.airbnb}} rel="noopener">Airbnb</a></li>
        <li><LinkTo @route="privacy">Privacy</LinkTo></li>
      </ul>
      <p class="klein"><Tekst @tekst={{site.registratie}} /></p>
    </div>
  </footer>
</template>
