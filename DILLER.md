# Dillere göre kurulum ve kullanım

Her dilde aynı iki işlev vardır: `dogrula` numaranın kurala uyup uymadığını, `neden` ise neden uymadığını söyler. Hata kodları bütün dillerde aynıdır ([liste](README.md#kullanım)).

JavaScript için [README](README.md) dosyasına bakın. Paketler henüz npm, PyPI, Packagist gibi yerlerde değildir, doğrudan GitHub'dan kurulur.

## Python

Python 3.9 veya üstü.

```
pip install "git+https://github.com/omerfatihozdemir3866-cyber/tc-dogrula@python/v1.0.0#subdirectory=python"
```

```python
from tc_dogrula import dogrula, neden

dogrula("19191909122")    # True
neden("10000000147").kod  # "HANE_11"
```

## PHP

PHP 8.1 veya üstü.

```
composer config repositories.tc-dogrula vcs https://github.com/omerfatihozdemir3866-cyber/tc-dogrula
composer require omerfatihozdemir3866-cyber/tc-dogrula:^1.1
```

```php
use TcDogrula\TcKimlik;

TcKimlik::dogrula('19191909122');       // true
TcKimlik::neden('10000000147')['kod'];  // 'HANE_11'
```

## Java

Java 11 veya üstü. [java/v1.0.0 sürümünden](https://github.com/omerfatihozdemir3866-cyber/tc-dogrula/releases/tag/java/v1.0.0) `tc-dogrula-1.0.0.jar` dosyasını indirip projenize ekleyin.

```java
import tcdogrula.TcKimlik;

TcKimlik.dogrula("19191909122"); // true
TcKimlik.neden("10000000147");   // HANE_11
```

## C#

.NET Standard 2.0 destekleyen bütün .NET sürümleri. [csharp/v1.0.0 sürümünden](https://github.com/omerfatihozdemir3866-cyber/tc-dogrula/releases/tag/csharp/v1.0.0) `TcDogrula.1.0.0.nupkg` dosyasını `paketler` adlı bir klasöre indirin.

```
dotnet add package TcDogrula --source ./paketler
```

```csharp
using TcDogrula;

TcKimlik.Dogrula("19191909122");    // true
TcKimlik.Neden("10000000147")?.Kod; // "HANE_11"
```

## Go

Go 1.21 veya üstü.

```
go get github.com/omerfatihozdemir3866-cyber/tc-dogrula/go@v1.0.0
```

```go
import tcdogrula "github.com/omerfatihozdemir3866-cyber/tc-dogrula/go"

tcdogrula.Dogrula("19191909122") // true
tcdogrula.Neden("10000000147")   // tcdogrula.ErrHane11
```

## Rust

```
cargo add tc-dogrula --git https://github.com/omerfatihozdemir3866-cyber/tc-dogrula --tag rust/v1.0.0
```

```rust
tc_dogrula::dogrula("19191909122"); // true
tc_dogrula::neden("10000000147");   // Some(Hata::Hane11)
```

## Swift

`Package.swift` dosyanıza ekleyin:

```swift
.package(url: "https://github.com/omerfatihozdemir3866-cyber/tc-dogrula", from: "1.1.0")
```

Hedefinizin bağımlılıklarına `.product(name: "TcDogrula", package: "tc-dogrula")` yazın.

```swift
import TcDogrula

TcKimlik.dogrula("19191909122") // true
TcKimlik.neden("10000000147")   // .hane11
```

## Dart ve Flutter

Dart 3 veya üstü. `pubspec.yaml` dosyanıza ekleyin:

```yaml
dependencies:
  tc_dogrula:
    git:
      url: https://github.com/omerfatihozdemir3866-cyber/tc-dogrula
      path: dart
      ref: dart/v1.0.0
```

```dart
import 'package:tc_dogrula/tc_dogrula.dart';

dogrula('19191909122'); // true
neden('10000000147');   // Hata.hane11
```
