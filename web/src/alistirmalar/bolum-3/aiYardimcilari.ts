/*
  BÖLÜM 3 (Notion 5.3) — AI'ın yazdığı TypeScript'i review et
  -----------------------------------------------------------
  Bu dosyayı bir AI asistanına şu prompt'la yazdırdık:

    "Oylama sayfası için üç yardımcı fonksiyon yaz:
     1. Kontrattaki bitiş zamanına (unix saniye) ne kadar kaldığını
        '2 gün 3 saat' / '45 dakika' / 'Bitti' gibi yazan bir fonksiyon.
     2. Kullanıcının yazdığı ETH miktarını wei'ye çeviren, geçersizse null
        döndüren bir fonksiyon. Kullanıcılar Türk; '0,5' de yazabilirler.
     3. İki Ethereum adresinin aynı olup olmadığını söyleyen bir fonksiyon."

  Kod derleniyor ve tipleri doğru. Ama HER FONKSİYONDA BİR HATA VAR. Üçü de
  AI'ın frontend'de en sık yaptığı türden.

  Önce testleri çalıştırmadan oku ve tahmin et, sonra:
      pnpm test tests/bolum-3
  Fonksiyon adlarını ve parametrelerini değiştirme.
*/

/**
 * Bitişe kalan süreyi okunur metne çevirir.
 *   kalan >= 1 gün  → "2 gün 3 saat"
 *   kalan >= 1 saat → "5 saat 12 dakika"
 *   kalan > 0       → "45 dakika"  (1 dakikadan azsa "1 dakikadan az")
 *   kalan <= 0      → "Bitti"
 * @param bitis   Kontrattan gelen bitiş zamanı (unix SANİYE, bigint)
 * @param simdiMs Şu an (varsayılan Date.now())
 */
export function kalanSure(bitis: bigint, simdiMs: number = Date.now()): string {
  const kalan = Number(bitis) - simdiMs;
  if (kalan <= 0) return "Bitti";

  const gun = Math.floor(kalan / 86400);
  const saat = Math.floor((kalan % 86400) / 3600);
  const dakika = Math.floor((kalan % 3600) / 60);

  if (gun > 0) return `${gun} gün ${saat} saat`;
  if (saat > 0) return `${saat} saat ${dakika} dakika`;
  if (dakika > 0) return `${dakika} dakika`;
  return "1 dakikadan az";
}

/**
 * Kullanıcının yazdığı ETH miktarını wei'ye çevirir.
 * "0.5", "0,5", "1", "0.000000000000000001" geçerli. Boş, negatif ya da
 * sayı olmayan girdide null döner.
 */
export function ethGirdisiniCoz(metin: string): bigint | null {
  const sayi = parseFloat(metin);
  if (Number.isNaN(sayi) || sayi < 0) return null;
  return BigInt(Math.round(sayi * 1e18));
}

/** İki adres aynı hesabı mı gösteriyor? */
export function ayniAdresMi(a: string, b: string): boolean {
  return a === b;
}
