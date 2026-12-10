/*
  BÖLÜM 4 (Notion 4.4) — Okuma yardımcıları
  Kontrattan okuduğun ham veriyi ekranda gösterilecek hale getiren fonksiyonlar.
  Hepsini Kumbara ve Rozet sayfalarında kullanacaksın.

  Her fonksiyondaki throw new Error("TODO") satırını sil ve kodunu yaz.
  Test:  pnpm test tests/bolum-4
*/

/**
 * Bir adresi kısaltır: "0x1234567890abcdef1234567890abcdef12345678" → "0x1234…5678"
 * (ilk 6 karakter + "…" + son 4 karakter)
 * Geçerli bir Ethereum adresi değilse Error("Geçersiz adres") fırlatır.
 * İpucu: viem'in isAddress fonksiyonu. Büyük/küçük harf karışık adresleri de
 * kabul etmek için: isAddress(adres, { strict: false })
 */
export function kisaAdres(adres: string): string {
  throw new Error("TODO");
}

/**
 * Wei cinsinden bigint'i okunur ETH metnine çevirir.
 * En fazla `ondalik` basamak gösterir, fazlasını KESER (yuvarlamaz),
 * sondaki sıfırları atar.
 *   1234567890000000000n → "1.2345"
 *   1000000000000000n    → "0.001"
 *   10n ** 18n           → "1"
 *   0n                   → "0"
 * İpucu: viem'in formatEther fonksiyonu bir string döndürür. Step 2'deki
 * bigint bölümünü hatırla: number'a çevirme, string üzerinde çalış.
 */
export function ethFormatla(wei: bigint, ondalik = 4): string {
  throw new Error("TODO");
}

export type SeviyeBilgisi = { ad: "Çaylak" | "Builder" | "Hacker"; emoji: "🌱" | "🔨" | "⚡" };

/**
 * Kontrattaki seviye numarasını (enum) ekranda gösterilecek bilgiye çevirir.
 *   0 → { ad: "Çaylak", emoji: "🌱" }, 1 → Builder 🔨, 2 → Hacker ⚡
 * Başka bir sayı gelirse Error("Geçersiz seviye") fırlatır.
 */
export function seviyeBilgisi(seviye: number): SeviyeBilgisi {
  throw new Error("TODO");
}

export type RozetMetadata = {
  name: string;
  description: string;
  image: string;
  attributes: { trait_type: string; value: string | number }[];
};

/**
 * tokenURI'den fetch ile çektiğin JSON'u kontrol eder.
 * name, description, image metin (string) olmalı; image "https://" ile başlamalı.
 * attributes yoksa boş dizi kabul et. Kurallara uymuyorsa Error("Geçersiz metadata").
 * Doğruysa RozetMetadata olarak döndür.
 *
 * Neden? Dışarıdan gelen veriye güvenmiyoruz: tokenURI'nin gösterdiği dosya
 * bozuk ya da beklenmedik olabilir. Kontrol etmeden ekrana basarsan sayfa çöker.
 */
export function metadataDogrula(veri: unknown): RozetMetadata {
  throw new Error("TODO");
}
