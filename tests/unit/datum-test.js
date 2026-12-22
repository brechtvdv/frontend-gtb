import { module, test } from 'qunit';
import {
  aantalNachten,
  maandRooster,
  nachtBezet,
  periodeVrij,
} from 'frontend-gtb/utils/datum';

module('Unit | datum', function () {
  const bezet = [{ van: '2027-01-10', tot: '2027-01-12' }];

  test('wisseldag is vrij, bezette nacht niet', function (assert) {
    assert.true(nachtBezet('2027-01-11', bezet));
    assert.false(nachtBezet('2027-01-12', bezet));
    assert.true(periodeVrij('2027-01-08', '2027-01-10', bezet));
    assert.false(periodeVrij('2027-01-08', '2027-01-11', bezet));
  });

  test('nachten over de zomeruurgrens', function (assert) {
    assert.strictEqual(aantalNachten('2027-03-27', '2027-03-29'), 2);
  });

  test('maandrooster begint op maandag en rolt over het jaar', function (assert) {
    const r = maandRooster('2026-12-22', 1);
    assert.strictEqual(r.dagen.indexOf('2027-01-01'), 4);
    assert.strictEqual(r.dagen.at(-1), '2027-01-31');
  });
});
