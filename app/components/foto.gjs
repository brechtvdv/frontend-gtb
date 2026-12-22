<template>
  <figure class="foto" ...attributes>
    {{#if @foto.bestand}}
      <img src={{@foto.bestand}} alt={{@foto.alt}} loading="lazy" />
    {{else}}
      <div class="foto-leeg"><p>Hier komt een foto: {{@foto.alt}}</p></div>
    {{/if}}
  </figure>
</template>
