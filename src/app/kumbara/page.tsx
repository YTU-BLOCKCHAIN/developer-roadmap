"use client";

/*
  TESLİM (Notion 4.8) — Kumbara sayfası
  Step 3'te deploy ettiğin KulupKumbarasi'na bağlan. Kontrat adresi ve ABI:
  @/lib/kontratlar (KUMBARA_ADRESI, kumbaraAbi).

  Kullanacakların: useConnection, useReadContract, useWriteContract,
  useWaitForTransactionReceipt, useWatchContractEvent, parseEther,
  ve Bölüm 4–5'te yazdığın ethFormatla, kisaAdres, islemDurumu, etherscanLinki.

  Bu dosyadaki TodoKart'ı sil ve sayfayı yaz.
*/
import { TodoKart } from "@/components/TodoKart";

export default function KumbaraSayfasi() {
  return (
    <div className="flex flex-col gap-6">
      <h1 className="text-2xl font-bold">Kulüp Kumbarası</h1>
      <TodoKart
        baslik="Kumbara sayfası"
        maddeler={[
          "Toplam bağış (ETH) ve bağışçı sayısı",
          "Bağlı cüzdanın şimdiye kadar yaptığı bağış",
          "Bağış formu: miktar kutusu + Bağış Yap butonu (en az MIN_BAGIS)",
          "İşlem durumu satırı (islemDurumu) ve Etherscan linki",
          "İşlem onaylanınca sayıların kendiliğinden güncellenmesi",
          "Son bağışların canlı listesi (BagisYapildi event'i)",
          "Bağlı cüzdan owner ise: Parayı Çek butonu",
        ]}
      />
    </div>
  );
}
