import Route from '@ember/routing/route';
import { haalVeilig } from '../utils/api';

export default class ToekomstRoute extends Route {
  model() {
    return haalVeilig('/projects?sort=order&page[size]=50');
  }
}
