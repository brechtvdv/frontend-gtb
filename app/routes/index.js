import Route from '@ember/routing/route';
import { haalVeilig } from '../utils/api';

export default class IndexRoute extends Route {
  async model() {
    const [bezet, nieuws] = await Promise.all([
      haalVeilig('/bezet'),
      haalVeilig('/news-items?sort=-published&page[size]=1'),
    ]);
    return { bezet, nieuws: nieuws.items[0] };
  }
}
