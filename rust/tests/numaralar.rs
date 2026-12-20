use tc_dogrula::{dogrula, neden, Hata};

#[test]
fn ortak_test_numaralari() {
    let yol = concat!(env!("CARGO_MANIFEST_DIR"), "/../test-numaralari.json");
    let metin = std::fs::read_to_string(yol).unwrap();
    let veri: serde_json::Value = serde_json::from_str(&metin).unwrap();
    let gecerli = veri["gecerli"].as_array().unwrap();
    let gecersiz = veri["gecersiz"].as_array().unwrap();
    assert!(!gecerli.is_empty() && !gecersiz.is_empty());

    for x in gecerli {
        let tc = x["tc"].as_str().unwrap();
        assert!(dogrula(tc), "{tc}");
        assert_eq!(neden(tc), None);
    }
    for x in gecersiz {
        let tc = x["tc"].as_str().unwrap();
        assert!(!dogrula(tc), "{tc}");
        assert_eq!(neden(tc).unwrap().kod(), x["kod"].as_str().unwrap(), "{tc}");
    }
    assert_eq!(neden("10000000146\n"), Some(Hata::Rakam));
}

#[test]
fn sadece_dogru_son_iki_hane() {
    for n in 1000..10000 {
        let (a, b, c, d) = (n / 1000, n / 100 % 10, n / 10 % 10, n % 10);
        let ilk = format!("{a}{c}{b}{c}{b}{c}{b}{d}{b}");
        let (tek, cift) = (a + 4 * b, 3 * c + d);
        let on = (7 * tek + 9 * cift) % 10;
        let dogru = format!("{ilk}{on}{}", (tek + cift + on) % 10);
        let kabul: Vec<String> = (0..100)
            .map(|s| format!("{ilk}{s:02}"))
            .filter(|tc| dogrula(tc))
            .collect();
        assert_eq!(kabul, [dogru]);
    }
}
