import Route from '@ember/routing/route';
import { haalVeilig } from '../utils/api';

export default class HoeveproductenRoute extends Route {
  model() {
    return haalVeilig('/products?sort=order&page[size]=50');
  }
}
