/// TC Kimlik numarasının kurala uyup uymadığını kontrol eder.
public enum TcKimlik {
    /// Numaranın neden geçersiz olduğu.
    public enum Hata: String, Error, Sendable {
        case rakam = "RAKAM"
        case uzunluk = "UZUNLUK"
        case ilkHane = "ILK_HANE"
        case hane10 = "HANE_10"
        case hane11 = "HANE_11"

        public var kod: String { rawValue }

        public var mesaj: String {
            switch self {
            case .rakam: return "TC Kimlik numarası sadece rakamlardan oluşmalıdır."
            case .uzunluk: return "TC Kimlik numarası 11 haneli olmalıdır."
            case .ilkHane: return "TC Kimlik numarası 0 ile başlayamaz."
            case .hane10: return "10. hane kurala uymuyor."
            case .hane11: return "11. hane kurala uymuyor."
            }
        }
    }

    /// Numara TC Kimlik kuralına uyuyorsa true döndürür.
    public static func dogrula(_ tc: String) -> Bool {
        neden(tc) == nil
    }

    /// Numara geçerliyse nil, değilse hatayı döndürür.
    public static func neden(_ tc: String) -> Hata? {
        let h = tc.utf8.map { Int($0) - 48 }
        guard !h.isEmpty, h.allSatisfy({ (0...9).contains($0) }) else { return .rakam }
        guard h.count == 11 else { return .uzunluk }
        guard h[0] != 0 else { return .ilkHane }

        let tekler = h[0] + h[2] + h[4] + h[6] + h[8]
        let ciftler = h[1] + h[3] + h[5] + h[7]
        let hane10 = mod10(tekler * 7 - ciftler)
        guard h[9] == hane10 else { return .hane10 }
        guard h[10] == mod10(tekler + ciftler + hane10) else { return .hane11 }
        return nil
    }

    // Swift'te -8 % 10 sonucu -8'dir. Bu işlev her zaman 0-9 arası sonuç verir.
    private static func mod10(_ sayi: Int) -> Int {
        ((sayi % 10) + 10) % 10
    }
}
