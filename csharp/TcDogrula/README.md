# TcDogrula

TC Kimlik numarasının kurala uyup uymadığını kontrol eden küçük bir kütüphane. Başka pakete ihtiyaç duymaz.

Checks whether a Turkish identity number (TC Kimlik No, TCKN) follows the checksum rule. No dependencies.

```
dotnet add package TcDogrula
```

```csharp
using TcDogrula;

TcKimlik.Dogrula("19191909122");    // true
TcKimlik.Neden("10000000147")?.Kod; // "HANE_11"
```

`dogrula` numaranın kurala uyup uymadığını, `neden` ise neden uymadığını söyler. Boşluklar silinmez, kullanıcıdan gelen metni önce temizleyin.

Sadece kurala bakar. Numaranın gerçek bir kişiye ait olduğunu göstermez ve hiçbir yere veri göndermez.

Diğer diller, hata kodları ve yapay test numaraları: [GitHub](https://github.com/omerfatihozdemir3866-cyber/tc-dogrula)

Lisans: MIT
