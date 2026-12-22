import { pageTitle } from 'ember-page-title';
import Laadfout from '../components/laadfout';
import Tekst from '../components/tekst';

<template>
  {{pageTitle "Toekomst"}}
  <div class="pagina">
    <h1>Wat er nog groeit</h1>
    <p class="inleiding">De gîte is een begin. Dit staat nog op het plan.</p>
    {{#if @model.mislukt}}<Laadfout />{{/if}}
    {{#each @model.items key="id" as |project|}}
      <article class="project">
        <div
          class="plantplan"
          role="img"
          aria-label="Plantplan met rijen bomen"
        ></div>
        <div class="proza">
          <h2>{{project.title}}</h2>
          <p class="datum">{{project.status}}</p>
          <p><Tekst @tekst={{project.description}} /></p>
        </div>
      </article>
    {{/each}}
  </div>
</template>
