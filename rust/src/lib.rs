//! TC Kimlik numarasının kurala uyup uymadığını kontrol eder.
//!
//! ```
//! assert!(tc_dogrula::dogrula("19191909122"));
//! assert_eq!(tc_dogrula::neden("10000000147"), Some(tc_dogrula::Hata::Hane11));
//! ```

use std::fmt;

/// Numaranın neden geçersiz olduğu.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Hata {
    Rakam,
    Uzunluk,
    IlkHane,
    Hane10,
    Hane11,
}

impl Hata {
    /// Diğer dillerdeki sürümlerle aynı olan hata kodu.
    pub fn kod(self) -> &'static str {
        match self {
            Hata::Rakam => "RAKAM",
            Hata::Uzunluk => "UZUNLUK",
            Hata::IlkHane => "ILK_HANE",
            Hata::Hane10 => "HANE_10",
            Hata::Hane11 => "HANE_11",
        }
    }
}

impl fmt::Display for Hata {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.write_str(match self {
            Hata::Rakam => "TC Kimlik numarası sadece rakamlardan oluşmalıdır.",
            Hata::Uzunluk => "TC Kimlik numarası 11 haneli olmalıdır.",
            Hata::IlkHane => "TC Kimlik numarası 0 ile başlayamaz.",
            Hata::Hane10 => "10. hane kurala uymuyor.",
            Hata::Hane11 => "11. hane kurala uymuyor.",
        })
    }
}

impl std::error::Error for Hata {}

/// Numara TC Kimlik kuralına uyuyorsa `true` döndürür.
pub fn dogrula(tc: &str) -> bool {
    neden(tc).is_none()
}

/// Numara geçerliyse `None`, değilse hatayı döndürür.
pub fn neden(tc: &str) -> Option<Hata> {
    if tc.is_empty() || !tc.bytes().all(|b| b.is_ascii_digit()) {
        return Some(Hata::Rakam);
    }
    if tc.len() != 11 {
        return Some(Hata::Uzunluk);
    }
    let h: Vec<i32> = tc.bytes().map(|b| i32::from(b - b'0')).collect();
    if h[0] == 0 {
        return Some(Hata::IlkHane);
    }

    let tekler = h[0] + h[2] + h[4] + h[6] + h[8];
    let ciftler = h[1] + h[3] + h[5] + h[7];
    // Rust'ta -8 % 10 sonucu -8'dir; rem_euclid 2 verir.
    let hane10 = (tekler * 7 - ciftler).rem_euclid(10);
    if h[9] != hane10 {
        return Some(Hata::Hane10);
    }
    if h[10] != (tekler + ciftler + hane10) % 10 {
        return Some(Hata::Hane11);
    }
    None
}
