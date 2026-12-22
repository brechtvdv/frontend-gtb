import EmberRouter from '@embroider/router';
import config from 'frontend-gtb/config/environment';

export default class Router extends EmberRouter {
  location = config.locationType;
  rootURL = config.rootURL;
}

Router.map(function () {
  this.route('in-de-buurt');
  this.route('nieuws');
  this.route('geschiedenis');
  this.route('hoeveproducten');
  this.route('toekomst');
  this.route('privacy');
  this.route('niet-gevonden', { path: '/*pad' });
});
