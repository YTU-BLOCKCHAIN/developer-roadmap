"use client";

/*
  TESLİM (Notion 4.8) — Rozetlerim sayfası
  Step 3'te deploy ettiğin KulupRozeti'ne bağlan. Kontrat adresi ve ABI:
  @/lib/kontratlar (ROZET_ADRESI, rozetAbi).

  Kullanacakların: useConnection, useReadContract, useReadContracts,
  useWriteContract, useWaitForTransactionReceipt, useQuery (@tanstack/react-query)
  ve Bölüm 4–5'te yazdığın seviyeBilgisi, metadataDogrula, islemDurumu.

  Bu dosyadaki TodoKart'ı sil ve sayfayı yaz.
*/
import { TodoKart } from "@/components/TodoKart";

export default function RozetSayfasi() {
  return (
    <div className="flex flex-col gap-6">
      <h1 className="text-2xl font-bold">Rozetlerim</h1>
      <TodoKart
        baslik="Rozetlerim sayfası"
        maddeler={[
          "Bağlı cüzdanın sahip olduğu rozetler (toplamRozet + ownerOf ile bul)",
          "Her rozet için: tokenURI → metadata (fetch + metadataDogrula) → görsel, ad, seviye",
          "Cüzdan bağlı değilse ya da hiç rozet yoksa anlaşılır bir mesaj",
          "Bağlı cüzdan owner ise: rozet verme formu (alıcı adresi + seviye seçimi)",
          "İşlem durumu satırı ve Etherscan linki; hatalar hataMesaji ile Türkçe",
        ]}
      />
    </div>
  );
}
