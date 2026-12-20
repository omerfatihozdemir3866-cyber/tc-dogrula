const MESAJLAR = {
  TIP: 'TC Kimlik numarası metin veya sayı olmalıdır.',
  RAKAM: 'TC Kimlik numarası sadece rakamlardan oluşmalıdır.',
  UZUNLUK: 'TC Kimlik numarası 11 haneli olmalıdır.',
  ILK_HANE: 'TC Kimlik numarası 0 ile başlayamaz.',
  HANE_10: '10. hane kurala uymuyor.',
  HANE_11: '11. hane kurala uymuyor.',
};

// JavaScript'te -8 % 10 sonucu -8'dir. Bu işlev her zaman 0-9 arası sonuç verir.
// Düz % kullanılırsa 19191909122 gibi geçerli numaralar reddedilir.
const mod10 = (sayi) => ((sayi % 10) + 10) % 10;

function sonHaneleriHesapla([h1, h2, h3, h4, h5, h6, h7, h8, h9]) {
  const tekler = h1 + h3 + h5 + h7 + h9;
  const ciftler = h2 + h4 + h6 + h8;
  const hane10 = mod10(tekler * 7 - ciftler);
  const hane11 = mod10(tekler + ciftler + hane10);
  return [hane10, hane11];
}

function hataKodu(tc) {
  if (typeof tc !== 'string' && typeof tc !== 'number') return 'TIP';

  const metin = String(tc);
  if (!/^[0-9]+$/.test(metin)) return 'RAKAM';
  if (metin.length !== 11) return 'UZUNLUK';
  if (metin.startsWith('0')) return 'ILK_HANE';

  const haneler = Array.from(metin, Number);
  const [hane10, hane11] = sonHaneleriHesapla(haneler);
  if (haneler[9] !== hane10) return 'HANE_10';
  if (haneler[10] !== hane11) return 'HANE_11';

  return null;
}

/**
 * Numaranın TC Kimlik kuralına uyup uymadığını söyler.
 * @param {unknown} tc
 * @returns {boolean}
 */
export function dogrula(tc) {
  return hataKodu(tc) === null;
}

/**
 * Numaranın neden geçersiz olduğunu söyler. Numara geçerliyse null döndürür.
 * @param {unknown} tc
 * @returns {{ kod: string, mesaj: string } | null}
 */
export function neden(tc) {
  const kod = hataKodu(tc);
  return kod === null ? null : { kod, mesaj: MESAJLAR[kod] };
}
