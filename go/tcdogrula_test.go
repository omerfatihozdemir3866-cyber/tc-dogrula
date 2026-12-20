package tcdogrula

import (
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"testing"
)

func TestNumaralar(t *testing.T) {
	ham, err := os.ReadFile("../test-numaralari.json")
	if err != nil {
		t.Fatal(err)
	}
	var veri struct {
		Gecerli, Gecersiz []struct{ Tc, Kod string }
	}
	if err := json.Unmarshal(ham, &veri); err != nil {
		t.Fatal(err)
	}
	if len(veri.Gecerli) == 0 || len(veri.Gecersiz) == 0 {
		t.Fatal("veri boş")
	}
	for _, x := range veri.Gecerli {
		if !Dogrula(x.Tc) || Neden(x.Tc) != nil {
			t.Errorf("%s geçerli olmalı", x.Tc)
		}
	}
	for _, x := range veri.Gecersiz {
		var h *Hata
		if Dogrula(x.Tc) || !errors.As(Neden(x.Tc), &h) || h.Kod != x.Kod {
			t.Errorf("%q: beklenen %s, gelen %v", x.Tc, x.Kod, h)
		}
	}
	if !errors.Is(Neden("10000000146\n"), ErrRakam) {
		t.Error("satır sonu kabul edilmemeli")
	}
}

func TestSadeceDogruSonIkiHane(t *testing.T) {
	for n := 1000; n < 10000; n++ {
		a, b, c, d := n/1000, n/100%10, n/10%10, n%10
		ilk := fmt.Sprintf("%d%d%d%d%d%d%d%d%d", a, c, b, c, b, c, b, d, b)
		tek, cift := a+4*b, 3*c+d
		on := (7*tek + 9*cift) % 10
		dogru := fmt.Sprintf("%s%d%d", ilk, on, (tek+cift+on)%10)
		kabul := ""
		for s := 0; s < 100; s++ {
			if tc := fmt.Sprintf("%s%02d", ilk, s); Dogrula(tc) {
				kabul += tc
			}
		}
		if kabul != dogru {
			t.Fatalf("beklenen %s, gelen %s", dogru, kabul)
		}
	}
}
