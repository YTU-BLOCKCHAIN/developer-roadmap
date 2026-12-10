/*
  BÖLÜM 1 (Notion 4.1) — Alıştırma: Etkinlik Kartı
  Konu: props, bileşen içinde hesaplama, koşullu gösterim.

  İstenenler: Bir <article> içinde
    - başlık bir başlık etiketi (<h3>) olarak,
    - tarih tarihFormatla() ile ("12 Ocak 2027"),
    - konum,
    - etkinlik türü bir Badge olarak,
    - etkinlik tarihi bugun'den ÖNCEYSE "Tamamlandı", değilse "Yaklaşıyor" yazan bir Badge.
      (bugun prop'u verilmezse new Date() kullan. Tarihleri karşılaştırmak için
       new Date(etkinlik.tarih + "T00:00:00") < bugun)

  Card ve Badge bileşenleri: @/components/ui/card, @/components/ui/badge
  Test:  pnpm test tests/bolum-1
*/
import type { Etkinlik } from "./etkinlikler";

export function EtkinlikKarti({ etkinlik, bugun }: { etkinlik: Etkinlik; bugun?: Date }) {
  // TODO: Bu satırı sil ve bileşeni yaz.
  return (
    <article>
      TODO: EtkinlikKarti ({etkinlik.id}, {String(bugun ?? "")})
    </article>
  );
}
