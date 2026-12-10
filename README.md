# Step 3 — İlk Akıllı Sözleşme (Solidity + Foundry)

Bu branch **sadece alıştırmaları** içerir. Anlatım, videolar ve görevler Notion'daki **Developer Roadmap → Step 3** sayfalarında.

> ⚠️ Upstream'e çözüm PR'ı açma. Alıştırmaları kendi fork'unun `step-3` branch'inde çöz. Upstream'e sadece ilerleme panosu olarak **Draft PR** (`Step 3 — kullaniciadin`) açıyorsun; hiçbir zaman merge edilmez.

## Kurulum (Notion 3.0)

```bash
cd ~/dev/developer-roadmap
git fetch upstream
git switch -c step-3 upstream/step-3
git submodule update --init --recursive
git push -u origin step-3
forge build
forge test
```

Testlerin çoğu kırmızı çıkar, doğrusu bu. Kasa testlerinden bazıları baştan yeşil; nedeni 3.3'te.

## Dosyalar

| Bölüm | Dosya | Test |
|---|---|---|
| 3.1 | `src/bolum-1/Sayac.sol`, `GasHesaplayici.sol`, `ZiyaretciDefteri.sol` | `test/bolum-1/Bolum1.t.sol` |
| 3.2 | `src/bolum-2/UyeKaydi.sol`, `KulupKumbarasi.sol` | `test/bolum-2/Bolum2.t.sol` |
| 3.3 | `src/bolum-3/Kasa.sol` | `test/bolum-3/Kasa.t.sol` |
| 3.3 | — | `test/bolum-3/KumbaraTestlerim.t.sol` (**bunu sen yazıyorsun**) |
| 3.4 | `src/bolum-4/KulupToken.sol` | `test/bolum-4/Bolum4.t.sol` |
| 3.5 | `script/KumbaraDeploy.s.sol` | — |
| 3.7 | `src/teslim/KulupRozeti.sol`, `script/RozetDeploy.s.sol` | `test/teslim/KulupRozeti.t.sol` |

## Çalışma döngüsü

1. Kontrat dosyasını aç, açıklamaları oku.
2. `revert("TODO");` satırını sil, kodunu yaz.
3. O bölümün testlerini çalıştır, ör. `forge test --match-path "test/bolum-1/*"`
4. Yeşile dönünce commit'le ve push'la.

Foundry bütün projeyi birlikte derler: bir dosyada derleme hatası varsa hiçbir test çalışmaz. Önce `forge build`. Fonksiyon adlarını, parametrelerini ve public değişkenleri **değiştirme**; testler onlara bağlı.

## Kurallar

- `test/` klasörüne dokunma (tek istisna: `test/bolum-3/KumbaraTestlerim.t.sol`).
- **Private key'i asla** bir dosyaya ya da komuta yazma. Deploy için `test-cuzdan` keystore'u (Notion 3.5).
- `.env` commit'lenmez; `git status` ile kontrol et.
- AI'ı öğretmen olarak kullan. Review'da kontratının her satırı sorulabilir.

## GitHub Actions

Her push'ta Draft PR'ında altı satır: **Bölüm 1**, **Bölüm 2**, **Bölüm 3 · Kasa**, **Bölüm 3 · Kendi testlerin**, **Bölüm 4**, **Teslim · Rozet**.
