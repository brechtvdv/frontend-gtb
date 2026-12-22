import { pageTitle } from 'ember-page-title';
import Laadfout from '../components/laadfout';
import Tekst from '../components/tekst';

<template>
  {{pageTitle "Geschiedenis"}}
  <div class="pagina">
    <h1>De hoeve door de tijd</h1>
    <p class="inleiding">Van de oudste kaarten tot vandaag, stroomafwaarts
      gelezen.</p>
    {{#if @model.mislukt}}<Laadfout />{{/if}}
    <ol class="tijdlijn">
      {{#each @model.items key="id" as |moment|}}
        <li>
          <p class="periode"><Tekst @tekst={{moment.period}} /></p>
          <div class="proza">
            <h2>{{moment.title}}</h2>
            <p><Tekst @tekst={{moment.description}} /></p>
          </div>
        </li>
      {{/each}}
    </ol>
  </div>
</template>
