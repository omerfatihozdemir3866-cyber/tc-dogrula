<?php

declare(strict_types=1);

namespace TcDogrula;

final class TcKimlik
{
    private const MESAJLAR = [
        'TIP' => 'TC Kimlik numarası metin olmalıdır.',
        'RAKAM' => 'TC Kimlik numarası sadece rakamlardan oluşmalıdır.',
        'UZUNLUK' => 'TC Kimlik numarası 11 haneli olmalıdır.',
        'ILK_HANE' => 'TC Kimlik numarası 0 ile başlayamaz.',
        'HANE_10' => '10. hane kurala uymuyor.',
        'HANE_11' => '11. hane kurala uymuyor.',
    ];

    /** Numara TC Kimlik kuralına uyuyorsa true döndürür. */
    public static function dogrula(mixed $tc): bool
    {
        return self::hataKodu($tc) === null;
    }

    /**
     * Numara geçerliyse null, değilse hatanın kodunu ve mesajını döndürür.
     *
     * @return array{kod: string, mesaj: string}|null
     */
    public static function neden(mixed $tc): ?array
    {
        $kod = self::hataKodu($tc);

        return $kod === null ? null : ['kod' => $kod, 'mesaj' => self::MESAJLAR[$kod]];
    }

    private static function hataKodu(mixed $tc): ?string
    {
        if (!is_string($tc)) {
            return 'TIP';
        }
        if (preg_match('/^[0-9]+$/D', $tc) !== 1) {
            return 'RAKAM';
        }
        if (strlen($tc) !== 11) {
            return 'UZUNLUK';
        }
        if ($tc[0] === '0') {
            return 'ILK_HANE';
        }

        $h = array_map('intval', str_split($tc));
        $tekler = $h[0] + $h[2] + $h[4] + $h[6] + $h[8];
        $ciftler = $h[1] + $h[3] + $h[5] + $h[7];
        $hane10 = self::mod10($tekler * 7 - $ciftler);
        if ($h[9] !== $hane10) {
            return 'HANE_10';
        }
        if ($h[10] !== self::mod10($tekler + $ciftler + $hane10)) {
            return 'HANE_11';
        }

        return null;
    }

    /** PHP'de -8 % 10 sonucu -8'dir. Bu işlev her zaman 0-9 arası sonuç verir. */
    private static function mod10(int $sayi): int
    {
        return (($sayi % 10) + 10) % 10;
    }
}
