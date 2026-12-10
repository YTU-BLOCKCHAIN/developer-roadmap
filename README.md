# Step 5 — AI Destekli Geliştirme: Kulüp Oylaması

Bu branch Step 5'in alıştırmalarını ve teslimin iskeletini içerir. Anlatım, videolar ve görevler Notion'daki **Developer Roadmap → Step 5** sayfalarında.

> ⚠️ Upstream'e çözüm PR'ı açma. Kendi fork'unun `step-5` branch'inde çalış; upstream'e sadece ilerleme panosu olarak **Draft PR** (`Step 5 — kullaniciadin`) açıyorsun. Hiçbir zaman merge edilmez.

Bu step'te kodu AI ile yazıyorsun, ama **sorumlusu sensin**. AI'ın yazdığını okuyup test etmeden commit'leme.

## Kurulum (Notion 5.0)

```bash
cd ~/dev/developer-roadmap
git fetch upstream
git switch -c step-5 upstream/step-5
git submodule update --init --recursive    # kontrat/lib (forge-std, OpenZeppelin)
git push -u origin step-5

cd kontrat && forge build && forge test    # başta çoğu kırmızı
cd ../web && pnpm install
cp .env.example .env.local                 # Oylama kontrat adresini yaz (5.7)
pnpm dev                                   # http://localhost:3000
```

## Klasörler

| Yer | Ne var | Notion |
|---|---|---|
| `AGENTS.md` | AI ajanına projeyi anlatan dosya. **Sen dolduracaksın.** | 5.1 |
| `kontrat/src/bolum-2/EtkinlikYoklamasi.sol` | Test-first: testi oku, AI'la kodu yazdır | 5.2 |
| `kontrat/test/bolum-2/YoklamaEkTestlerim.t.sol` | AI'la bulduğun 3 kenar durum testi | 5.2 |
| `kontrat/src/bolum-3/AIBagisHavuzu.sol` | "AI'ın yazdığı" kontrat — 3 hata var, bul ve düzelt | 5.3 |
| `web/src/alistirmalar/bolum-3/aiYardimcilari.ts` | "AI'ın yazdığı" TS yardımcıları — 3 hata var | 5.3 |
| `kontrat/src/teslim/KulupOylamasi.sol` | **Teslim:** rozet ağırlıklı oylama kontratı | 5.7 |
| `web/src/app/oylama/` | **Teslim:** oylama sayfası | 5.7 |
| `AI_GUNLUGU.md` | **Teslim:** AI'la nasıl çalıştığının günlüğü | 5.7 |
| `kontrat/test/`, `web/tests/` | Testler. **Dokunma** (tek istisna `YoklamaEkTestlerim.t.sol`). | — |

## Komutlar

| Komut | Nerede | Ne yapar |
|---|---|---|
| `forge test -vv` | `kontrat/` | Bütün kontrat testleri |
| `forge test --match-path 'test/bolum-2/*'` | `kontrat/` | Sadece bir bölüm |
| `slither . --filter-paths "lib/\|test/\|script/"` | `kontrat/` | Güvenlik taraması (5.4) |
| `pnpm test` | `web/` | Web testleri |
| `pnpm lint && pnpm typecheck && pnpm build` | `web/` | Web kontrolleri |

## Kurallar

- Test dosyalarını AI'a da değiştirtme. Testi geçmek için testi değiştirmek hiledir.
- **Private key ve seed phrase'i asla AI'a yapıştırma**, hiçbir dosyaya yazma. Deploy `cast wallet` keystore'u (`test-cuzdan`) ile.
- `.env` / `.env.local` commit'lenmez.
- Fonksiyon, hata ve bileşen adlarını değiştirme; testler onlara bağlı.
- Review'da kodundaki herhangi bir satır sorulabilir. "AI yazdı" cevap değil.

## GitHub Actions

Her push'ta Draft PR'ında yedi satır: **Kontrat · Bölüm 2 Yoklama**, **Kontrat · Bölüm 3 AI review**, **Teslim · Oylama kontratı**, **Güvenlik taraması**, **Web · Bölüm 3 AI review**, **Web · Lint + Tip + Build**, **Dosyalar · AGENTS.md + AI günlüğü**.
