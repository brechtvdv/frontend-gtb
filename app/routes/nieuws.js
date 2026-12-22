import Route from '@ember/routing/route';
import { haalVeilig } from '../utils/api';

export default class NieuwsRoute extends Route {
  model() {
    return haalVeilig('/news-items?sort=-published&page[size]=50');
  }
}
