using System.Text.Json;
using TcDogrula;

static void Esit(object? beklenen, object? gelen, string ad)
{
    if (!Equals(beklenen, gelen)) throw new Exception($"{ad}: beklenen {beklenen}, gelen {gelen}");
}

using var veri = JsonDocument.Parse(File.ReadAllText(args[0]));
var gecerli = veri.RootElement.GetProperty("gecerli").EnumerateArray().ToList();
var gecersiz = veri.RootElement.GetProperty("gecersiz").EnumerateArray().ToList();
Esit(true, gecerli.Count > 0 && gecersiz.Count > 0, "veri");

foreach (var x in gecerli)
{
    string tc = x.GetProperty("tc").GetString()!;
    Esit(true, TcKimlik.Dogrula(tc), tc);
    Esit(null, TcKimlik.Neden(tc), tc);
}
foreach (var x in gecersiz)
{
    string tc = x.GetProperty("tc").GetString()!;
    Esit(false, TcKimlik.Dogrula(tc), tc);
    Esit(x.GetProperty("kod").GetString(), TcKimlik.Neden(tc)?.Kod, tc);
}
Esit("TIP", TcKimlik.Neden(null)?.Kod, "null");
Esit("RAKAM", TcKimlik.Neden("10000000146\n")?.Kod, "satır sonu");
Esit("RAKAM", TcKimlik.Neden("١٠٠٠٠٠٠٠١٤٦")?.Kod, "Arap rakamları");

for (int n = 1000; n < 10000; n++)
{
    int a = n / 1000, b = n / 100 % 10, c = n / 10 % 10, d = n % 10;
    string ilk = $"{a}{c}{b}{c}{b}{c}{b}{d}{b}";
    int tek = a + 4 * b, cift = 3 * c + d;
    int on = (7 * tek + 9 * cift) % 10;
    var kabul = Enumerable.Range(0, 100).Select(s => $"{ilk}{s:D2}").Where(TcKimlik.Dogrula);
    Esit($"{ilk}{on}{(tek + cift + on) % 10}", string.Join(",", kabul), ilk);
}
Console.WriteLine($".NET {Environment.Version}: bütün testler geçti");
