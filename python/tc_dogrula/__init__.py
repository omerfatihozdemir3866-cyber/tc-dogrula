"""TC Kimlik numarasının kurala uyup uymadığını kontrol eder."""

import re
from typing import NamedTuple, Optional

__all__ = ["Hata", "dogrula", "neden"]


class Hata(NamedTuple):
    kod: str
    mesaj: str


_MESAJLAR = {
    "TIP": "TC Kimlik numarası metin olmalıdır.",
    "RAKAM": "TC Kimlik numarası sadece rakamlardan oluşmalıdır.",
    "UZUNLUK": "TC Kimlik numarası 11 haneli olmalıdır.",
    "ILK_HANE": "TC Kimlik numarası 0 ile başlayamaz.",
    "HANE_10": "10. hane kurala uymuyor.",
    "HANE_11": "11. hane kurala uymuyor.",
}


def _hata_kodu(tc: object) -> Optional[str]:
    if not isinstance(tc, str):
        return "TIP"
    if not re.fullmatch("[0-9]+", tc):
        return "RAKAM"
    if len(tc) != 11:
        return "UZUNLUK"
    if tc[0] == "0":
        return "ILK_HANE"

    haneler = [int(x) for x in tc]
    tekler = sum(haneler[0:9:2])
    ciftler = sum(haneler[1:8:2])
    # Python'da % 10 sonucu hep 0-9 arasıdır, ek düzeltme gerekmez.
    hane10 = (tekler * 7 - ciftler) % 10
    if haneler[9] != hane10:
        return "HANE_10"
    if haneler[10] != (tekler + ciftler + hane10) % 10:
        return "HANE_11"
    return None


def dogrula(tc: object) -> bool:
    """Numara TC Kimlik kuralına uyuyorsa True döndürür."""
    return _hata_kodu(tc) is None


def neden(tc: object) -> Optional[Hata]:
    """Numara geçerliyse None, değilse hatanın kodunu ve mesajını döndürür."""
    kod = _hata_kodu(tc)
    return None if kod is None else Hata(kod, _MESAJLAR[kod])
