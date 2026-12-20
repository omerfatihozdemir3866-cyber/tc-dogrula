# tc_dogrula

TC Kimlik numarasının kurala uyup uymadığını kontrol eden küçük bir kütüphane. Başka pakete ihtiyaç duymaz.

Checks whether a Turkish identity number (TC Kimlik No, TCKN) follows the checksum rule. No dependencies.

```
dart pub add tc_dogrula
```

```dart
import 'package:tc_dogrula/tc_dogrula.dart';

dogrula('19191909122'); // true
neden('10000000147');   // Hata.hane11
```

`dogrula` numaranın kurala uyup uymadığını, `neden` ise neden uymadığını söyler. Boşluklar silinmez, kullanıcıdan gelen metni önce temizleyin.

Sadece kurala bakar. Numaranın gerçek bir kişiye ait olduğunu göstermez ve hiçbir yere veri göndermez.

Diğer diller, hata kodları ve yapay test numaraları: [GitHub](https://github.com/omerfatihozdemir3866-cyber/tc-dogrula)

Lisans: MIT
