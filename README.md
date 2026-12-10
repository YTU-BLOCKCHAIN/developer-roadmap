# Step 3 — İlk Akıllı Sözleşme (Solidity + Foundry)

Bu branch **sadece alıştırmaları** içerir. Anlatımlar, videolar ve görevlerin detayı Notion'daki **Developer Roadmap → Step 3** sayfalarında.

> ⚠️ Bu branch'e (upstream'e) **çözüm PR'ı açma.** Alıştırmaları kendi fork'unun `step-3` branch'inde çöz. Upstream'e sadece ilerleme panosu olarak **Draft PR** açıyorsun; o PR hiçbir zaman merge edilmez.

## Kurulum

Step 2'de `upstream` remote'unu zaten eklediysen:

```bash
cd ~/developer-roadmap
git fetch upstream
git switch -c step-3 upstream/step-3
git submodule update --init --recursive
git push -u origin step-3
forge build
forge test
```

İlk `forge test` çıktısında testlerin neredeyse hepsi **kırmızı**: doğrusu bu, çünkü kontratlar boş. Sen doldurdukça yeşile dönecekler.

## Klasörler

| Klasör | Ne var |
|---|---|
| `src/bolum1/ZiyaretciDefteri.sol` | Bölüm 1 — Solidity temelleri |
| `src/bolum2/KulupKumbarasi.sol` | Bölüm 2 — mapping, struct, payable, owner |
| `src/bolum3/AcikliKasa.sol` | Bölüm 3 — içinde 3 açık olan kasa, sen düzelteceksin |
| `test/bolum3/KumbaraTestlerim.t.sol` | Bölüm 3 — testleri **sen** yazıyorsun |
| `src/bolum4/KulupToken.sol` | Bölüm 4 — OpenZeppelin ile ERC-20 |
| `script/KumbaraDeploy.s.sol` | 3.5 — Sepolia'ya deploy |
| `src/teslim/KulupRozeti.sol` | Teslim — soulbound ERC-721 rozet |
| `script/RozetDeploy.s.sol` | Teslim — rozeti deploy edip kendine Builder rozeti ver |

## Sadece bir bölümü test etmek

```bash
forge test --match-path "test/bolum1/*" -vv
forge test --match-path "test/bolum2/*" -vv
forge test --match-path "test/bolum3/AcikliKasa.t.sol" -vv
forge test --match-path "test/bolum3/KumbaraTestlerim.t.sol" -vv
forge test --match-path "test/bolum4/*" -vv
forge test --match-path "test/teslim/*" -vv
```

`-vv` hata mesajlarını, `-vvvv` ise adım adım çağrı izini gösterir.

## Kurallar

- `test/` klasöründeki dosyaları **değiştirme** (tek istisna: `KumbaraTestlerim.t.sol`). Review'da bakıyoruz.
- **Private key'i asla** bir dosyaya ya da komuta yazma. Deploy için `cast wallet import` ile şifreli keystore kullan (Notion 3.5).
- `.env` commit'lenmez. Kontrol için: `git status`.
- AI'ı öğretmen olarak kullan, ödevini yapan olarak değil. Review'da kontratındaki herhangi bir satırı sorabiliriz.

## GitHub Actions

Her push'ta Draft PR'ında 6 satır görürsün: Bölüm 1, Bölüm 2, Bölüm 3 — Açıklı Kasa, Bölüm 3 — Kendi Testlerin, Bölüm 4, Teslim. Hepsi ✅ olunca PR'ı **Ready for review** yap.
