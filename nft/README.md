# Kulüp Rozeti NFT

Step 3 teslimindeki `KulupRozeti` kontratının görseli ve metadata dosyaları.

- `kulup-rozeti.png`: YTU Blockchain simli logosu (896×896, şeffaf arka plan)
- `metadata/0.json`: 🌱 Çaylak
- `metadata/1.json`: 🔨 Builder
- `metadata/2.json`: ⚡ Hacker

Dosya adları kontrattaki seviye numarasıyla (enum değeri) aynı. `tokenURI` şu adresi döndürür:
`https://raw.githubusercontent.com/YTU-BLOCKCHAIN/developer-roadmap/main/nft/metadata/<seviye>.json`

Bu klasörün yeri ve dosya adları kontrata gömülü. Taşırsan ya da adlarını değiştirirsen deploy edilmiş rozetlerin görselleri kırılır.
