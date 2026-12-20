# tc-dogrula

[![Test](https://github.com/omerfatihozdemir3866-cyber/tc-dogrula/actions/workflows/test.yml/badge.svg)](https://github.com/omerfatihozdemir3866-cyber/tc-dogrula/actions/workflows/test.yml)

TC Kimlik numarasının kurala uyup uymadığını kontrol eden küçük bir kütüphane. Başka pakete ihtiyaç duymaz.

Bu sayfa JavaScript sürümünü anlatır. **Python, PHP, Java, C#, Go, Rust, Swift ve Dart** için [DILLER.md](DILLER.md) dosyasına bakın.

[English](README.en.md)

## Kurulum (JavaScript)

Henüz npm'de yok. Doğrudan GitHub'dan kurulur (Node.js 20 veya üstü):

```
npm install github:omerfatihozdemir3866-cyber/tc-dogrula#v1.1.0
```

Tarayıcıda kurulum gerekmez:

```html
<script type="module">
  import { dogrula } from 'https://cdn.jsdelivr.net/gh/omerfatihozdemir3866-cyber/tc-dogrula@1.1.0/src/index.js';
  console.log(dogrula('19191909122')); // true
</script>
```

## Kullanım

```js
import { dogrula, neden } from 'tc-dogrula';

dogrula('19191909122'); // true
dogrula('10000000147'); // false

neden('19191909122'); // null
neden('10000000147'); // { kod: 'HANE_11', mesaj: '11. hane kurala uymuyor.' }
```

Boşluklar silinmez. Kullanıcıdan gelen metni önce `trim()` ile temizleyin.

| Kod | Anlamı |
|---|---|
| `TIP` | Metin veya sayı değil |
| `RAKAM` | Rakam dışında karakter var ya da boş |
| `UZUNLUK` | 11 hane değil |
| `ILK_HANE` | 0 ile başlıyor |
| `HANE_10` | 10. hane yanlış |
| `HANE_11` | 11. hane yanlış |

## Neden bir kütüphane daha?

10\. hane şöyle bulunur: (tek hanelerin toplamı x 7 - çift hanelerin toplamı) mod 10.

Birçok kod bunu doğrudan `% 10` ile yapar. JavaScript, PHP, Java, C#, Go, Rust ve Swift'te negatif bir sayının `%` sonucu da negatif olabilir:

```js
-8 % 10;               // -8  (yanlış)
((-8 % 10) + 10) % 10; //  2  (doğru)
```

Bu yüzden bazı geçerli numaralar reddedilir. 900 milyon olası numaradan 95.245'i, yani yaklaşık 9.450'de 1'i bu hatadan etkilenir. `Math.abs` kullanmak da yanlıştır, çünkü 2 yerine 8 bulur.

## Kendi kodunuzu deneyin

[test-numaralari.json](test-numaralari.json) dosyasında geçerli ve geçersiz yapay numaralar var. Hangi dili kullanırsanız kullanın, kodunuzu bunlarla deneyebilirsiniz. En önemlisi `19191909122`: kodunuz bunu reddediyorsa hata sizde de var.

## Neyi yapmaz?

Sadece numaranın kurala uyduğunu söyler. Numaranın gerçek bir kişiye ait olduğunu göstermez ve kimlik doğrulama yerine geçmez. Hiçbir yere veri göndermez.

## Test

```
npm test
```

Bütün diller her değişiklikte [GitHub Actions](.github/workflows/test.yml) üzerinde derlenip test edilir.

## Hata bildirme

Bir sorun bulursanız [bildirim açın](https://github.com/omerfatihozdemir3866-cyber/tc-dogrula/issues). Gerçek TC Kimlik numarası yazmayın; yapay numaralardan birini kullanın.

## Lisans

MIT
