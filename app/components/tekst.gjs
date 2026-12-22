// Toont tekst en markeert wat tussen [vierkante haken] staat als in te vullen.
const delen = (tekst) =>
  String(tekst ?? '')
    .split(/(\[[^\]]+\])/)
    .filter(Boolean)
    .map((t) =>
      t.startsWith('[')
        ? { open: true, tekst: t.slice(1, -1) }
        : { open: false, tekst: t },
    );

<template>
  {{~#each (delen @tekst) as |deel|~}}
    {{~#if deel.open~}}
      <mark class="invullen" title="Nog in te vullen">{{deel.tekst}}</mark>
    {{~else~}}
      {{deel.tekst}}
    {{~/if~}}
  {{~/each~}}
</template>
