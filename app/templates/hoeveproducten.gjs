import { pageTitle } from 'ember-page-title';
import { fotoHoning, site } from '../data/site';
import Foto from '../components/foto';
import Laadfout from '../components/laadfout';
import Tekst from '../components/tekst';

<template>
  {{pageTitle "Hoeveproducten"}}
  <div class="pagina">
    <h1>Van de hoeve</h1>
    {{#if @model.mislukt}}<Laadfout />{{/if}}
    {{#each @model.items key="id" as |product|}}
      <article class="product">
        <Foto @foto={{fotoHoning}} />
        <div class="proza">
          <h2>{{product.name}}</h2>
          <p><Tekst @tekst={{product.description}} /></p>
          <dl class="praktisch">
            <div><dt>Inhoud</dt><dd><Tekst @tekst={{product.unit}} /></dd></div>
            <div><dt>Prijs</dt><dd><Tekst @tekst={{product.price}} /></dd></div>
            <div><dt>Voorraad</dt><dd><Tekst
                  @tekst={{product.availability}}
                /></dd></div>
          </dl>
          {{#if site.email}}
            <p><a
                class="knop"
                href="mailto:{{site.email}}?subject=Bestelling%20{{product.name}}"
              >Bestel per e-mail</a></p>
          {{/if}}
          <p>Logeer je in de gîte? Vraag er gerust naar bij aankomst.</p>
        </div>
      </article>
    {{/each}}
  </div>
</template>
