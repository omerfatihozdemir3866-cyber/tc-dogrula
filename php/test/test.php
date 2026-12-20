<?php

declare(strict_types=1);

require __DIR__ . '/../src/TcKimlik.php';

use TcDogrula\TcKimlik;

function esit(mixed $beklenen, mixed $gelen, string $ad): void
{
    if ($beklenen !== $gelen) {
        fwrite(STDERR, "HATA: $ad: " . json_encode([$beklenen, $gelen]) . PHP_EOL);
        exit(1);
    }
}

$veri = json_decode(file_get_contents(__DIR__ . '/../../test-numaralari.json'), true, 512, JSON_THROW_ON_ERROR);
esit(true, count($veri['gecerli']) > 0 && count($veri['gecersiz']) > 0, 'veri');

foreach ($veri['gecerli'] as $x) {
    esit(true, TcKimlik::dogrula($x['tc']), $x['tc']);
    esit(null, TcKimlik::neden($x['tc']), $x['tc']);
}
foreach ($veri['gecersiz'] as $x) {
    esit(false, TcKimlik::dogrula($x['tc']), $x['tc']);
    esit($x['kod'], TcKimlik::neden($x['tc'])['kod'], $x['tc']);
}
foreach ([null, 10000000146, [], 1.5, true] as $x) {
    esit('TIP', TcKimlik::neden($x)['kod'], 'tip');
}
esit('RAKAM', TcKimlik::neden("10000000146\n")['kod'], 'satır sonu');

for ($n = 1000; $n < 10000; $n++) {
    [$a, $b, $c, $d] = str_split((string) $n);
    $ilk = $a . $c . $b . $c . $b . $c . $b . $d . $b;
    $tek = (int) $a + 4 * (int) $b;
    $cift = 3 * (int) $c + (int) $d;
    $on = (7 * $tek + 9 * $cift) % 10;
    $dogru = $ilk . $on . (($tek + $cift + $on) % 10);
    $kabul = [];
    for ($s = 0; $s < 100; $s++) {
        $tc = sprintf('%s%02d', $ilk, $s);
        if (TcKimlik::dogrula($tc)) {
            $kabul[] = $tc;
        }
    }
    esit([$dogru], $kabul, $ilk);
}

echo 'PHP ' . PHP_VERSION . ': bütün testler geçti' . PHP_EOL;
