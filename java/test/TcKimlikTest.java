import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import tcdogrula.TcKimlik;

public class TcKimlikTest {
    static void esit(Object beklenen, Object gelen, String ad) {
        if (!Objects.equals(beklenen, gelen)) {
            throw new AssertionError(ad + ": beklenen " + beklenen + ", gelen " + gelen);
        }
    }

    public static void main(String[] args) throws Exception {
        String json = Files.readString(Path.of(args[0]));

        int gecerli = 0;
        Matcher m = Pattern.compile("\"tc\": \"([^\"]*)\", \"fark\"").matcher(json);
        for (; m.find(); gecerli++) {
            esit(true, TcKimlik.dogrula(m.group(1)), m.group(1));
            esit(null, TcKimlik.neden(m.group(1)), m.group(1));
        }
        int gecersiz = 0;
        m = Pattern.compile("\"tc\": \"([^\"]*)\", \"kod\": \"([A-Z0-9_]+)\"").matcher(json);
        for (; m.find(); gecersiz++) {
            esit(false, TcKimlik.dogrula(m.group(1)), m.group(1));
            esit(m.group(2), TcKimlik.neden(m.group(1)).name(), m.group(1));
        }
        int hepsi = json.split("\"tc\":", -1).length - 1;
        esit(hepsi, gecerli + gecersiz, "okunan numara sayısı");
        esit(true, gecerli > 0 && gecersiz > 0, "veri");

        esit(TcKimlik.Hata.TIP, TcKimlik.neden(null), "null");
        esit(TcKimlik.Hata.RAKAM, TcKimlik.neden("10000000146\n"), "satır sonu");

        for (int n = 1000; n < 10000; n++) {
            int a = n / 1000, b = n / 100 % 10, c = n / 10 % 10, d = n % 10;
            String ilk = "" + a + c + b + c + b + c + b + d + b;
            int tek = a + 4 * b, cift = 3 * c + d;
            int on = (7 * tek + 9 * cift) % 10;
            List<String> kabul = new ArrayList<>();
            for (int s = 0; s < 100; s++) {
                String tc = ilk + s / 10 + s % 10;
                if (TcKimlik.dogrula(tc)) kabul.add(tc);
            }
            esit(List.of(ilk + on + (tek + cift + on) % 10), kabul, ilk);
        }
        System.out.println("Java " + System.getProperty("java.version") + ": bütün testler geçti");
    }
}
