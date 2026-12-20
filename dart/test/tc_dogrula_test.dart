import 'dart:convert';
import 'dart:io';

import 'package:tc_dogrula/tc_dogrula.dart';
import 'package:test/test.dart';

void main() {
  test('ortak test numaraları', () {
    final metin = File('../test-numaralari.json').readAsStringSync();
    final veri = jsonDecode(metin) as Map<String, dynamic>;
    final gecerli = veri['gecerli'] as List;
    final gecersiz = veri['gecersiz'] as List;
    expect(gecerli, isNotEmpty);
    expect(gecersiz, isNotEmpty);

    for (final x in gecerli) {
      expect(dogrula(x['tc'] as String), isTrue, reason: '$x');
      expect(neden(x['tc'] as String), isNull, reason: '$x');
    }
    for (final x in gecersiz) {
      expect(dogrula(x['tc'] as String), isFalse, reason: '$x');
      expect(neden(x['tc'] as String)?.kod, x['kod'], reason: '$x');
    }
    expect(neden(null), Hata.tip);
    expect(neden('10000000146\n'), Hata.rakam);
  });

  test('sadece doğru son iki hane kabul edilir', () {
    for (var n = 1000; n < 10000; n++) {
      final a = n ~/ 1000, b = n ~/ 100 % 10, c = n ~/ 10 % 10, d = n % 10;
      final ilk = '$a$c$b$c$b$c$b$d$b';
      final tek = a + 4 * b, cift = 3 * c + d;
      final on = (7 * tek + 9 * cift) % 10;
      final kabul = [
        for (var s = 0; s < 100; s++) '$ilk${s ~/ 10}${s % 10}',
      ].where(dogrula);
      expect(kabul, ['$ilk$on${(tek + cift + on) % 10}']);
    }
  });
}
