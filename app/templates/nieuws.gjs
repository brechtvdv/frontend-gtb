import { pageTitle } from 'ember-page-title';
import { site } from '../data/site';
import { toonDatum } from '../utils/datum';
import Laadfout from '../components/laadfout';

const alineas = (tekst) => tekst.split(/\n\s*\n/);

<template>
  {{pageTitle "Nieuws"}}
  <div class="pagina">
    <h1>Nieuws van de hoeve</h1>
    {{#if @model.mislukt}}<Laadfout />{{/if}}
    {{#each @model.items key="id" as |bericht|}}
      <article class="bericht">
        <time datetime={{bericht.published}}>{{toonDatum
            bericht.published
          }}</time>
        <div class="proza">
          <h2>{{bericht.title}}</h2>
          {{#each (alineas bericht.body) as |alinea|}}<p
              class="regels"
            >{{alinea}}</p>{{/each}}
        </div>
      </article>
    {{else}}
      {{#unless @model.mislukt}}
        <p class="inleiding">Hier verschijnt binnenkort het eerste bericht.
          Intussen delen we foto's op
          <a href={{site.instagram}} rel="noopener">Instagram</a>.</p>
      {{/unless}}
    {{/each}}
  </div>
</template>
