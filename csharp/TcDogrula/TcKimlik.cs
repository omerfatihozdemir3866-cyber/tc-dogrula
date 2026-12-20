namespace TcDogrula;

/// <summary>Numaranın neden geçersiz olduğu.</summary>
public sealed class Hata
{
    internal Hata(string kod, string mesaj)
    {
        Kod = kod;
        Mesaj = mesaj;
    }

    /// <summary>Hata kodu, örneğin HANE_10.</summary>
    public string Kod { get; }

    /// <summary>Türkçe açıklama.</summary>
    public string Mesaj { get; }
}

/// <summary>TC Kimlik numarasının kurala uyup uymadığını kontrol eder.</summary>
public static class TcKimlik
{
    private static readonly Hata Tip = new("TIP", "TC Kimlik numarası boş (null) olamaz.");
    private static readonly Hata Rakam = new("RAKAM", "TC Kimlik numarası sadece rakamlardan oluşmalıdır.");
    private static readonly Hata Uzunluk = new("UZUNLUK", "TC Kimlik numarası 11 haneli olmalıdır.");
    private static readonly Hata IlkHane = new("ILK_HANE", "TC Kimlik numarası 0 ile başlayamaz.");
    private static readonly Hata Hane10 = new("HANE_10", "10. hane kurala uymuyor.");
    private static readonly Hata Hane11 = new("HANE_11", "11. hane kurala uymuyor.");

    /// <summary>Numara TC Kimlik kuralına uyuyorsa true döndürür.</summary>
    public static bool Dogrula(string? tc) => Neden(tc) is null;

    /// <summary>Numara geçerliyse null, değilse hatayı döndürür.</summary>
    public static Hata? Neden(string? tc)
    {
        if (tc is null) return Tip;
        if (tc.Length == 0) return Rakam;
        foreach (char c in tc)
        {
            if (c < '0' || c > '9') return Rakam;
        }
        if (tc.Length != 11) return Uzunluk;
        if (tc[0] == '0') return IlkHane;

        int tekler = 0, ciftler = 0;
        for (int i = 0; i < 9; i++)
        {
            if (i % 2 == 0) tekler += tc[i] - '0';
            else ciftler += tc[i] - '0';
        }

        int onuncu = Mod10(tekler * 7 - ciftler);
        if (tc[9] - '0' != onuncu) return Hane10;
        if (tc[10] - '0' != Mod10(tekler + ciftler + onuncu)) return Hane11;
        return null;
    }

    // C#'ta -8 % 10 sonucu -8'dir. Bu işlev her zaman 0-9 arası sonuç verir.
    private static int Mod10(int sayi) => ((sayi % 10) + 10) % 10;
}
