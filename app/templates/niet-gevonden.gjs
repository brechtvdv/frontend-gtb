import { pageTitle } from 'ember-page-title';
import { LinkTo } from '@ember/routing';

<template>
  {{pageTitle "Niet gevonden"}}
  <div class="pagina proza">
    <h1>Deze pagina bestaat niet</h1>
    <p>Misschien is ze verplaatst. Ga terug naar
      <LinkTo @route="index">de gîte</LinkTo>.</p>
  </div>
</template>
