import Foundation
import TcDogrula
import XCTest

final class TcKimlikTests: XCTestCase {
    struct Numara: Decodable {
        let tc: String
        let kod: String?
    }

    struct Veri: Decodable {
        let gecerli: [Numara]
        let gecersiz: [Numara]
    }

    func testOrtakNumaralar() throws {
        var kok = URL(fileURLWithPath: #filePath)
        for _ in 0..<4 { kok.deleteLastPathComponent() }
        let ham = try Data(contentsOf: kok.appendingPathComponent("test-numaralari.json"))
        let veri = try JSONDecoder().decode(Veri.self, from: ham)
        XCTAssertFalse(veri.gecerli.isEmpty || veri.gecersiz.isEmpty)

        for x in veri.gecerli {
            XCTAssertTrue(TcKimlik.dogrula(x.tc), x.tc)
            XCTAssertNil(TcKimlik.neden(x.tc), x.tc)
        }
        for x in veri.gecersiz {
            XCTAssertFalse(TcKimlik.dogrula(x.tc), x.tc)
            XCTAssertEqual(TcKimlik.neden(x.tc)?.kod, x.kod, x.tc)
        }
        XCTAssertEqual(TcKimlik.neden("10000000146\n"), .rakam)
    }

    func testSadeceDogruSonIkiHane() {
        for n in 1000..<10000 {
            let a = n / 1000
            let b = n / 100 % 10
            let c = n / 10 % 10
            let d = n % 10
            let ilk = "\(a)\(c)\(b)\(c)\(b)\(c)\(b)\(d)\(b)"
            let tek = a + 4 * b
            let cift = 3 * c + d
            let on = (7 * tek + 9 * cift) % 10
            let son = (tek + cift + on) % 10
            let kabul = (0..<100).map { "\(ilk)\($0 / 10)\($0 % 10)" }.filter(TcKimlik.dogrula)
            XCTAssertEqual(kabul, ["\(ilk)\(on)\(son)"])
        }
    }
}
