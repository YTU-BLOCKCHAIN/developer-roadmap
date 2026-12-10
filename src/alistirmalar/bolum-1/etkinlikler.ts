/* Bölüm 1 alıştırmalarının ortak verisi. Bu dosyayı değiştirmene gerek yok. */

export type EtkinlikTuru = "Workshop" | "Hackathon" | "Meetup";

export type Etkinlik = {
  id: number;
  baslik: string;
  tarih: string; // "2027-01-12" biçiminde (YYYY-AA-GG)
  konum: string;
  tur: EtkinlikTuru;
};

export const ETKINLIK_TURLERI: EtkinlikTuru[] = ["Workshop", "Hackathon", "Meetup"];

export const ornekEtkinlikler: Etkinlik[] = [
  { id: 1, baslik: "Solidity'ye Giriş Workshop'u", tarih: "2027-01-12", konum: "YTÜ Davutpaşa", tur: "Workshop" },
  { id: 2, baslik: "Kulüp İçi Mini Hackathon", tarih: "2027-02-20", konum: "Online", tur: "Hackathon" },
  { id: 3, baslik: "Web3 Kariyer Sohbetleri", tarih: "2026-11-05", konum: "YTÜ Yıldız", tur: "Meetup" },
  { id: 4, baslik: "Foundry ile Test Yazmak", tarih: "2026-12-01", konum: "YTÜ Davutpaşa", tur: "Workshop" },
];

/** "2027-01-12" → "12 Ocak 2027" */
export function tarihFormatla(tarih: string): string {
  return new Date(tarih + "T00:00:00").toLocaleDateString("tr-TR", {
    day: "numeric",
    month: "long",
    year: "numeric",
  });
}
