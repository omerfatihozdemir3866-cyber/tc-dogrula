import json
import unittest
from pathlib import Path

from tc_dogrula import dogrula, neden

VERI = json.loads(
    (Path(__file__).parent.parent / "test-numaralari.json").read_text(encoding="utf-8")
)


class Testler(unittest.TestCase):
    def test_gecerli(self):
        self.assertTrue(VERI["gecerli"])
        for x in VERI["gecerli"]:
            self.assertTrue(dogrula(x["tc"]), x)
            self.assertIsNone(neden(x["tc"]), x)

    def test_gecersiz(self):
        self.assertTrue(VERI["gecersiz"])
        for x in VERI["gecersiz"]:
            self.assertFalse(dogrula(x["tc"]), x)
            self.assertEqual(neden(x["tc"]).kod, x["kod"], x)

    def test_sira_disi_degerler(self):
        for x in (None, 10000000146, [], b"10000000146"):
            self.assertEqual(neden(x).kod, "TIP")
        self.assertEqual(neden("10000000146\n").kod, "RAKAM")
        self.assertEqual(neden("١٠٠٠٠٠٠٠١٤٦").kod, "RAKAM")

    def test_sadece_dogru_son_iki_hane(self):
        for n in range(1000, 10000):
            a, b, c, d = str(n)
            ilk = a + c + b + c + b + c + b + d + b
            h = [int(x) for x in ilk]
            on = (7 * sum(h[0::2]) + 9 * sum(h[1::2])) % 10
            dogru = f"{ilk}{on}{(sum(h) + on) % 10}"
            kabul = [t for t in (f"{ilk}{s:02d}" for s in range(100)) if dogrula(t)]
            self.assertEqual(kabul, [dogru])


if __name__ == "__main__":
    unittest.main()
