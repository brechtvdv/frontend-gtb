import Route from '@ember/routing/route';
import { haalVeilig } from '../utils/api';

export default class InDeBuurtRoute extends Route {
  async model() {
    const { items, mislukt } = await haalVeilig(
      '/tips?sort=order&page[size]=100',
    );
    const groepen = new Map();
    for (const tip of items) {
      if (!groepen.has(tip.category)) groepen.set(tip.category, []);
      groepen.get(tip.category).push(tip);
    }
    return {
      mislukt,
      groepen: [...groepen].map(([naam, tips]) => ({ naam, tips })),
    };
  }
}
