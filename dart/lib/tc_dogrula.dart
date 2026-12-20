/// TC Kimlik numarasının kurala uyup uymadığını kontrol eder.
library;

/// Numaranın neden geçersiz olduğu.
enum Hata {
  tip('TIP', 'TC Kimlik numarası boş (null) olamaz.'),
  rakam('RAKAM', 'TC Kimlik numarası sadece rakamlardan oluşmalıdır.'),
  uzunluk('UZUNLUK', 'TC Kimlik numarası 11 haneli olmalıdır.'),
  ilkHane('ILK_HANE', 'TC Kimlik numarası 0 ile başlayamaz.'),
  hane10('HANE_10', '10. hane kurala uymuyor.'),
  hane11('HANE_11', '11. hane kurala uymuyor.');

  const Hata(this.kod, this.mesaj);

  final String kod;
  final String mesaj;
}

final _rakamlar = RegExp(r'^[0-9]+$');

/// Numara TC Kimlik kuralına uyuyorsa true döndürür.
bool dogrula(String? tc) => neden(tc) == null;

/// Numara geçerliyse null, değilse hatayı döndürür.
Hata? neden(String? tc) {
  if (tc == null) return Hata.tip;
  if (!_rakamlar.hasMatch(tc)) return Hata.rakam;
  if (tc.length != 11) return Hata.uzunluk;
  if (tc[0] == '0') return Hata.ilkHane;

  final h = tc.split('').map(int.parse).toList();
  final tekler = h[0] + h[2] + h[4] + h[6] + h[8];
  final ciftler = h[1] + h[3] + h[5] + h[7];
  // Dart'ta % sonucu hiç negatif olmaz, ek düzeltme gerekmez.
  final hane10 = (tekler * 7 - ciftler) % 10;
  if (h[9] != hane10) return Hata.hane10;
  if (h[10] != (tekler + ciftler + hane10) % 10) return Hata.hane11;
  return null;
}
