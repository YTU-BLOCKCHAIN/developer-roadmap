"use client";

/*
  BÖLÜM 1 (Notion 4.1) — Alıştırma: Sayaç
  Konu: state (useState), event (onClick), koşullu özellik (disabled).

  İstenenler:
    - Sayının kendisi data-testid="sayac-degeri" olan bir elemanda gösterilsin. Başlangıç: 0
    - "Artır" butonu sayıyı 1 artırsın.
    - "Azalt" butonu sayıyı 1 azaltsın. Sayı 0 iken bu buton DEVRE DIŞI (disabled) olsun.
    - "Sıfırla" butonu sayıyı 0 yapsın.
    - baslangic prop'u verilirse sayaç o değerden başlasın.

  Butonlar için @/components/ui/button'daki Button bileşenini kullanabilirsin.
  Test:  pnpm test tests/bolum-1
*/
export function Sayac({ baslangic = 0 }: { baslangic?: number }) {
  // TODO: Bu satırı sil ve bileşeni yaz.
  return <p>TODO: Sayac (başlangıç {baslangic})</p>;
}
