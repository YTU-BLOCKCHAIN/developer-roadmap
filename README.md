# Step 6 — Uzmanlaşma ve Hackathon

Bu branch Step 6'nın alıştırmalarını içerir. Anlatım, videolar ve görevler Notion'daki **Developer Roadmap → Step 6** sayfalarında.

> ⚠️ Upstream'e çözüm PR'ı açma. Kendi fork'unun `step-6` branch'inde çalış; upstream'e sadece ilerleme panosu olarak **Draft PR** (`Step 6 — kullaniciadin`) açıyorsun. Hiçbir zaman merge edilmez.

Bu step'te üç yoldan **birini** seçiyorsun, sonra bir hackathon projesi çıkarıyorsun. Hackathon projesinin kodu bu repoda değil, **takımının kendi reposunda** durur; buraya sadece `HACKATHON.md` ile linkini koyarsın.

## Kurulum (Notion 6.0)

```bash
cd ~/dev/developer-roadmap
git fetch upstream
git switch -c step-6 upstream/step-6
git submodule update --init --recursive
git push -u origin step-6
git show step-5:AGENTS.md > AGENTS.md      # Step 5'teki AGENTS.md'ni getir, bu branch'e göre güncelle
```

## Yollar (Notion 6.2)

| Yol | Ne | Dosyalar | Test |
|---|---|---|---|
| **A · DeFi** | Kulüp Staking: token kilitle, ödül biriktir | `kontrat/src/yol-a/KulupStaking.sol` | `cd kontrat && forge test --match-path 'test/yol-a/*'` |
| **B · Protokol ve güvenlik** | İmzalı Yoklama: EIP-712 imzayla kopyalanamayan yoklama | `kontrat/src/yol-b/ImzaliYoklama.sol`, `kontrat/imza-ornek.json` | `cd kontrat && forge test --match-path 'test/yol-b/*'` |
| **C · Veri ve altyapı** | Kumbara indeksleyici: event'leri parça parça çek, özetle | `veri/src/indexer.ts`, `veri/src/rapor.ts` | `cd veri && pnpm install && pnpm test tests/indexer` |

## Teslim (Notion 6.5)

`HACKATHON.md`'yi doldur. Kontrol: `cd veri && pnpm install && pnpm test tests/dosyalar`.

## Kurallar

- Test dosyalarına dokunma.
- **Private key ve seed phrase asla** AI'a, dosyaya, ekran görüntüsüne girmez. İmzalar ve deploy'lar `--account test-cuzdan` ile.
- `.env` dosyaları commit'lenmez.
- Review'da kodundaki her satır sorulabilir.

## GitHub Actions

Draft PR'ında beş satır: **Yol A · Staking**, **Yol B · İmzalı Yoklama**, **Yol C · İndeksleyici**, **Güvenlik taraması**, **Hackathon dosyası**. Senin seçtiğin yolun satırı, **Güvenlik taraması** ve **Hackathon dosyası** yeşil olmalı; diğer iki yol kırmızı kalabilir.
