import test from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { dogrula, neden } from '../src/index.js';

const { gecerli, gecersiz } = JSON.parse(
  readFileSync(new URL('../test-numaralari.json', import.meta.url), 'utf8'),
);

// Kütüphaneden bağımsız hesap: 7 x tek + 9 x çift hiç negatif olmaz.
function tamamla(ilkDokuz) {
  const h = Array.from(ilkDokuz, Number);
  const onuncu = h.reduce((t, x, i) => t + x * (i % 2 === 0 ? 7 : 9), 0) % 10;
  const onbirinci = (h.reduce((t, x) => t + x, 0) + onuncu) % 10;
  return `${ilkDokuz}${onuncu}${onbirinci}`;
}

function fark(tc) {
  const h = Array.from(tc, Number);
  return (h[0] + h[2] + h[4] + h[6] + h[8]) * 7 - (h[1] + h[3] + h[5] + h[7]);
}

// İnternette sık görülen hatalı kod ve yanlış düzeltmesi.
function eskiKod(tc, duzelt = (x) => x) {
  const h = Array.from(tc, Number);
  const onuncu = duzelt(fark(tc) % 10);
  return h[9] === onuncu && h.slice(0, 10).reduce((t, x) => t + x, 0) % 10 === h[10];
}

for (const { tc, fark: beklenen, not } of gecerli) {
  test(`geçerli: ${tc} (${not})`, () => {
    assert.equal(fark(tc), beklenen);
    assert.equal(tamamla(tc.slice(0, 9)), tc);
    assert.equal(dogrula(tc), true);
    assert.equal(neden(tc), null);
    assert.equal(dogrula(Number(tc)), true);
  });
}

for (const { tc, kod, not } of gecersiz) {
  test(`geçersiz: "${tc}" (${not})`, () => {
    assert.equal(dogrula(tc), false);
    assert.equal(neden(tc).kod, kod);
    assert.ok(neden(tc).mesaj.length > 0);
  });
}

test('metin veya sayı olmayan değerlerde çökmez', () => {
  for (const x of [undefined, null, {}, [], ['10000000146'], true, Symbol('x'), 10000000146n]) {
    assert.equal(dogrula(x), false);
    assert.equal(neden(x).kod, 'TIP');
  }
  for (const x of [NaN, Infinity, -10000000146, 1.5]) assert.equal(neden(x).kod, 'RAKAM');
  assert.equal(neden('10000000146\n').kod, 'RAKAM');
  assert.equal(neden('١٠٠٠٠٠٠٠١٤٦').kod, 'RAKAM');
});

// 10. ve 11. hane sadece bu iki toplama bağlı olduğu için bütün durumlar denenmiş olur.
test('olabilecek bütün tek/çift toplamlarında sadece doğru son iki hane kabul edilir', () => {
  const dagit = (toplam, adet, ilk) => {
    const h = Array(adet).fill(0);
    h[0] = ilk;
    let kalan = toplam - ilk;
    for (let i = 0; i < adet; i++) {
      const ek = Math.min(9 - h[i], kalan);
      h[i] += ek;
      kalan -= ek;
    }
    return h;
  };
  let durum = 0;
  for (let tek = 1; tek <= 45; tek++) {
    for (let cift = 0; cift <= 36; cift++) {
      const t = dagit(tek, 5, 1);
      const c = dagit(cift, 4, 0);
      const ilkDokuz = [t[0], c[0], t[1], c[1], t[2], c[2], t[3], c[3], t[4]].join('');
      const kabul = [];
      for (let son = 0; son < 100; son++) {
        const tc = ilkDokuz + String(son).padStart(2, '0');
        if (dogrula(tc)) kabul.push(tc);
      }
      assert.deepEqual(kabul, [tamamla(ilkDokuz)]);
      durum++;
    }
  }
  assert.equal(durum, 45 * 37);
});

test('test numaraları hatalı kodu ve Math.abs düzeltmesini yakalar', () => {
  const reddedilen = gecerli.filter(({ tc }) => !eskiKod(tc)).map(({ tc }) => tc);
  assert.deepEqual(reddedilen, ['19191909122', '39090909054', '19090901098', '19090909018']);
  assert.equal(eskiKod('19191909188', Math.abs), true);
  assert.equal(dogrula('19191909188'), false);
});
