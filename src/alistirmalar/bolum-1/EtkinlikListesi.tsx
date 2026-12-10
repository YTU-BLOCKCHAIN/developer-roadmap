"use client";

/*
  BÖLÜM 1 (Notion 4.1) — Mini proje: Etkinlik Listesi
  Konu: liste gösterme (map + key), state ile filtreleme, kontrollü input.

  İstenenler:
    - placeholder'ı "Etkinlik ara" olan bir arama kutusu. Yazılan metin başlıkta
      geçen etkinlikleri göstersin. Büyük/küçük harf fark etmesin
      (İpucu: metin.toLocaleLowerCase("tr-TR"). Türkçe kurallarında "I" küçülünce
      "ı" olur, "İ" küçülünce "i". Kendin dene: "SOLIDITY" nasıl küçülüyor?)
    - "Tümü", "Workshop", "Hackathon", "Meetup" butonları. Seçilen türdeki
      etkinlikler görünsün. Seçili butonda aria-pressed={true} olsun.
      Arama ve tür filtresi birlikte çalışmalı.
    - Etkinlikler tarihe göre ESKİDEN YENİYE sıralı, her biri bir EtkinlikKarti.
    - Listenin üstünde kaç etkinlik gösterildiği: "3 etkinlik"
    - Hiç sonuç yoksa: "Etkinlik bulunamadı"

  Test:  pnpm test tests/bolum-1
*/
import type { Etkinlik } from "./etkinlikler";

export function EtkinlikListesi({ etkinlikler, bugun }: { etkinlikler: Etkinlik[]; bugun?: Date }) {
  // TODO: Bu satırı sil ve bileşeni yaz.
  return (
    <section>
      TODO: EtkinlikListesi ({etkinlikler.length}, {String(bugun ?? "")})
    </section>
  );
}
