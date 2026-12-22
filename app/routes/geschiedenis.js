import Route from '@ember/routing/route';
import { haalVeilig } from '../utils/api';

export default class GeschiedenisRoute extends Route {
  model() {
    return haalVeilig('/history-events?sort=year&page[size]=100');
  }
}
