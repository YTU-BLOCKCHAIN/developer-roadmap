# Step 4 — dApp: Kulüp Paneli (Next.js + wagmi/viem)

Bu branch Step 4'ün alıştırmalarını ve teslimin iskeletini içerir. Anlatım, videolar ve görevler Notion'daki **Developer Roadmap → Step 4** sayfalarında.

> ⚠️ Upstream'e çözüm PR'ı açma. Kendi fork'unun `step-4` branch'inde çalış; upstream'e sadece ilerleme panosu olarak **Draft PR** (`Step 4 — kullaniciadin`) açıyorsun. Hiçbir zaman merge edilmez.

## Kurulum (Notion 4.0)

```bash
cd ~/dev/developer-roadmap
git fetch upstream
git switch -c step-4 upstream/step-4
git push -u origin step-4
pnpm install
cp .env.example .env.local     # Step 3 kontrat adreslerini yaz
pnpm dev                       # http://localhost:3000
pnpm test                      # alıştırma testleri (başta kırmızı)
```

## Klasörler

| Yer | Ne var | Notion |
|---|---|---|
| `src/alistirmalar/bolum-1/` | Sayaç, Etkinlik Kartı, Etkinlik Listesi (React) | 4.1 |
| `src/app/etkinlikler/` | Çok sayfalı kulüp sitesi | 4.2 |
| `src/components/CuzdanButonu.tsx` | Cüzdan bağlama butonu | 4.3 |
| `src/alistirmalar/bolum-4/format.ts` | Okuma yardımcıları | 4.4 |
| `src/alistirmalar/bolum-5/islem.ts` | Yazma yardımcıları, Türkçe hata mesajları | 4.5 |
| `src/app/kumbara/`, `src/app/rozet/` | **Teslim:** Kulüp Paneli | 4.8 |
| `src/lib/kontratlar.ts` | Step 3 kontratlarının ABI'leri ve adresleri | 4.4 |
| `src/lib/wagmi.ts`, `src/app/providers.tsx` | wagmi ayarları (hazır) | 4.3 |
| `tests/` | Testler. **Dokunma.** | — |

## Komutlar

| Komut | Ne yapar |
|---|---|
| `pnpm dev` | Geliştirme sunucusu |
| `pnpm test` | Bütün alıştırma testleri |
| `pnpm test tests/bolum-1` | Sadece bir bölüm |
| `pnpm lint` | Kod stili kontrolü |
| `pnpm typecheck` | TypeScript tip kontrolü |
| `pnpm build` | Canlıya çıkacak hali derler |

## Kurallar

- `tests/` klasörüne dokunma.
- `.env.local` commit'lenmez. İçinde sadece herkese açık bilgiler (kontrat adresleri) olur; **private key asla**.
- Fonksiyon ve bileşen adlarını, parametrelerini değiştirme; testler onlara bağlı.
- AI'ı öğretmen olarak kullan. Review'da kodundaki herhangi bir satır sorulabilir.

## GitHub Actions

Her push'ta Draft PR'ında altı satır: **Lint**, **Tip kontrolü**, **Build**, **Bölüm 1 · React**, **Bölüm 4 · Okuma**, **Bölüm 5 · Yazma**.
