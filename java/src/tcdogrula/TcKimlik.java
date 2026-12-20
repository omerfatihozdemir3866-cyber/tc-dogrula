package tcdogrula;

/** TC Kimlik numarasının kurala uyup uymadığını kontrol eder. */
public final class TcKimlik {
    private TcKimlik() {}

    /** Numaranın neden geçersiz olduğu. */
    public enum Hata {
        TIP("TC Kimlik numarası boş (null) olamaz."),
        RAKAM("TC Kimlik numarası sadece rakamlardan oluşmalıdır."),
        UZUNLUK("TC Kimlik numarası 11 haneli olmalıdır."),
        ILK_HANE("TC Kimlik numarası 0 ile başlayamaz."),
        HANE_10("10. hane kurala uymuyor."),
        HANE_11("11. hane kurala uymuyor.");

        private final String mesaj;

        Hata(String mesaj) {
            this.mesaj = mesaj;
        }

        public String mesaj() {
            return mesaj;
        }
    }

    /** Numara TC Kimlik kuralına uyuyorsa true döndürür. */
    public static boolean dogrula(String tc) {
        return neden(tc) == null;
    }

    /** Numara geçerliyse null, değilse hatayı döndürür. */
    public static Hata neden(String tc) {
        if (tc == null) return Hata.TIP;
        if (!tc.matches("[0-9]+")) return Hata.RAKAM;
        if (tc.length() != 11) return Hata.UZUNLUK;
        if (tc.charAt(0) == '0') return Hata.ILK_HANE;

        int tekler = 0;
        int ciftler = 0;
        for (int i = 0; i < 9; i++) {
            int hane = tc.charAt(i) - '0';
            if (i % 2 == 0) tekler += hane;
            else ciftler += hane;
        }

        // Java'da -8 % 10 sonucu -8'dir; floorMod 2 verir.
        int hane10 = Math.floorMod(tekler * 7 - ciftler, 10);
        if (tc.charAt(9) - '0' != hane10) return Hata.HANE_10;
        if (tc.charAt(10) - '0' != (tekler + ciftler + hane10) % 10) return Hata.HANE_11;
        return null;
    }
}
