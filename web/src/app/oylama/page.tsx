"use client";

/*
  TESLİM (Notion 5.7) — Önergeler sayfası
  kontrat/'taki KulupOylamasi'na bağlan: @/lib/kontratlar (OYLAMA_ADRESI, oylamaAbi, DURUMLAR).

  Step 4'te yazdığın yardımcıları buraya getir (Notion 5.0):
    web/src/lib/format.ts  (kisaAdres, ethFormatla...)
    web/src/lib/islem.ts   (hataMesaji, islemDurumu, etherscanLinki) → Oylama hatalarını da ekle
  ve Bölüm 3'te düzelttiğin kalanSure'yi kullan.

  Bu sayfayı AI ile hızlıca yazabilirsin. Ama her satırını açıklayabilmelisin.
*/
import { TodoKart } from "@/components/TodoKart";

export default function OylamaSayfasi() {
  return (
    <div className="flex flex-col gap-6">
      <h1 className="text-2xl font-bold">Önergeler</h1>
      <TodoKart
        baslik="Önergeler sayfası"
        maddeler={[
          "Bağlı cüzdanın oy ağırlığı (0 ise 'Oy hakkın yok, rozetin yok' mesajı)",
          "Bütün önergeler: başlık, açan, kalan süre (kalanSure), evet/hayır oyları ve sonuç rozeti",
          "Her önergede Evet / Hayır butonları; oy verdiysen ya da süre bittiyse butonlar kapalı",
          "Builder ve üstü için önerge açma formu: başlık + süre (saat)",
          "Her yazma işleminde simülasyon, durum satırı ve Türkçe hata mesajı",
          "Yeni oylar ve önergeler sayfa açıkken kendiliğinden görünsün (event'ler)",
        ]}
      />
    </div>
  );
}
