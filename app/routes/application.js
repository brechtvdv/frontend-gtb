import Route from '@ember/routing/route';
import { service } from '@ember/service';

export default class ApplicationRoute extends Route {
  @service router;

  constructor() {
    super(...arguments);
    this.router.on('routeDidChange', (overgang) => {
      const anker = window.location.hash.slice(1);
      if (anker) {
        // Links als /#reserveren: wacht tot de pagina er staat.
        requestAnimationFrame(() =>
          document.getElementById(anker)?.scrollIntoView(),
        );
      } else if (overgang.from) {
        window.scrollTo(0, 0);
      }
    });
  }
}
