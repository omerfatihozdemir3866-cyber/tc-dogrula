# tc-dogrula

A small, dependency-free library that checks whether a Turkish identity number (TC Kimlik No, TCKN) follows the checksum rule.

This page covers JavaScript (Node.js and browsers). For **Python, PHP, Java, C#, Go, Rust, Swift and Dart**, see the install commands and examples in [DILLER.md](DILLER.md) (in Turkish).

Not on npm yet. Install from GitHub (Node.js 20 or later):

```
npm install github:omerfatihozdemir3866-cyber/tc-dogrula#v1.1.0
```

```js
import { dogrula, neden } from 'tc-dogrula';

dogrula('19191909122'); // true   (dogrula = validate)
neden('10000000147');   // { kod: 'HANE_11', mesaj: '...' }   (neden = reason)
```

Error codes: `TIP` (not a string or number), `RAKAM` (non-digit characters or empty), `UZUNLUK` (not 11 digits), `ILK_HANE` (starts with 0), `HANE_10` (wrong 10th digit), `HANE_11` (wrong 11th digit).

## Why another one?

The 10th digit is (sum of odd-position digits x 7 - sum of even-position digits) mod 10. Many implementations use `% 10` directly, but in JavaScript, PHP, Java, C#, Go, Rust and Swift the result of `%` can be negative. They reject 95,245 of the 900 million possible valid numbers, about 1 in 9,450.

[test-numaralari.json](test-numaralari.json) contains synthetic valid (`gecerli`) and invalid (`gecersiz`) numbers you can use to test code in any language. If your code rejects `19191909122`, it has this bug.

## Reporting bugs

Please do not post real identity numbers in issues. Use one of the synthetic ones.

## Limits

It only checks the checksum. It does not prove that a number belongs to a real person. It sends no data anywhere.

MIT license.
