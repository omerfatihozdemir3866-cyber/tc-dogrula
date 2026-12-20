// Package tcdogrula, TC Kimlik numarasının kurala uyup uymadığını kontrol eder.
package tcdogrula

// Hata, numaranın neden geçersiz olduğunu söyler.
type Hata struct {
	Kod   string
	Mesaj string
}

func (h *Hata) Error() string { return h.Mesaj }

// Neden işlevinin döndürebileceği hatalar. errors.Is ile karşılaştırılabilir.
var (
	ErrRakam   = &Hata{"RAKAM", "TC Kimlik numarası sadece rakamlardan oluşmalıdır."}
	ErrUzunluk = &Hata{"UZUNLUK", "TC Kimlik numarası 11 haneli olmalıdır."}
	ErrIlkHane = &Hata{"ILK_HANE", "TC Kimlik numarası 0 ile başlayamaz."}
	ErrHane10  = &Hata{"HANE_10", "10. hane kurala uymuyor."}
	ErrHane11  = &Hata{"HANE_11", "11. hane kurala uymuyor."}
)

// Dogrula, numara TC Kimlik kuralına uyuyorsa true döndürür.
func Dogrula(tc string) bool { return Neden(tc) == nil }

// Neden, numara geçerliyse nil, değilse hatayı (*Hata) döndürür.
func Neden(tc string) error {
	if tc == "" {
		return ErrRakam
	}
	for i := 0; i < len(tc); i++ {
		if tc[i] < '0' || tc[i] > '9' {
			return ErrRakam
		}
	}
	if len(tc) != 11 {
		return ErrUzunluk
	}
	if tc[0] == '0' {
		return ErrIlkHane
	}

	tekler, ciftler := 0, 0
	for i := 0; i < 9; i++ {
		if i%2 == 0 {
			tekler += int(tc[i] - '0')
		} else {
			ciftler += int(tc[i] - '0')
		}
	}

	hane10 := mod10(tekler*7 - ciftler)
	if int(tc[9]-'0') != hane10 {
		return ErrHane10
	}
	if int(tc[10]-'0') != mod10(tekler+ciftler+hane10) {
		return ErrHane11
	}
	return nil
}

// Go'da -8 % 10 sonucu -8'dir. Bu işlev her zaman 0-9 arası sonuç verir.
func mod10(sayi int) int { return (sayi%10 + 10) % 10 }
