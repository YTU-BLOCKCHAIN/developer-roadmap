/*
  YOL C — Veri ve Altyapı (Notion 6.2) — Kumbara İndeksleyici
  ------------------------------------------------------------
  Step 4.8'de "binlerce rozet olsaydı event'lerden ya da bir indexer'dan okurduk"
  demiştik. Burada küçük bir indexer yazıyorsun: Step 3'teki Kumbara'nın bütün
  BagisYapildi event'lerini çekip özetleyen fonksiyonlar.

  Neden parça parça? RPC sağlayıcıları tek bir getLogs isteğinde taranacak blok
  sayısını sınırlar (ör. 10.000). Büyük aralıkları parçalara bölüp sırayla istemen gerekir.

  Testler:  pnpm test        Gerçek veriyle dene:  pnpm rapor  (.env.example'a bak)
  Fonksiyon adlarını, parametrelerini ve dönüş tiplerini değiştirme.
*/
import { type Address } from "viem";
import { kumbaraAbi } from "./abi";

export type BagisOlayi = { bagisci: Address; miktar: bigint; blokNumarasi: bigint; sira: number };
export type BlokAraligi = { fromBlock: bigint; toBlock: bigint };
export type BagisciOzeti = { adres: Address; toplam: bigint; adet: number };
export type GunlukToplam = { gun: string; toplam: bigint };

export interface OlayIstemcisi {
  getContractEvents(args: {
    address: Address;
    abi: typeof kumbaraAbi;
    eventName: "BagisYapildi";
    fromBlock: bigint;
    toBlock: bigint;
  }): Promise<readonly { args: { bagisci?: Address; miktar?: bigint }; blockNumber: bigint | null; logIndex: number | null }[]>;
}

/**
 * [baslangic, bitis] aralığını (ikisi de DAHİL) en fazla `adim` bloklık parçalara böler.
 *   blokAraliklari(0n, 25n, 10n) → [{0,9}, {10,19}, {20,25}]
 *   baslangic > bitis → []
 *   adim <= 0 → Error fırlat
 */
export function blokAraliklari(baslangic: bigint, bitis: bigint, adim: bigint): BlokAraligi[] {
  throw new Error("TODO");
}

/**
 * Bağışçıları toplam bağışa göre BÜYÜKTEN küçüğe sıralar.
 *   - Aynı adres farklı büyük/küçük harfle gelebilir: tek kişi say, adresi checksum'lı (getAddress) döndür.
 *   - Toplam eşitse daha çok bağış yapan önce; o da eşitse adrese göre alfabetik (küçük harfle karşılaştır).
 */
export function bagisciSiralamasi(olaylar: readonly BagisOlayi[]): BagisciOzeti[] {
  throw new Error("TODO");
}

/**
 * Bağışları TÜRKİYE SAATİNE (UTC+3) göre günlere ayırıp toplar. Günler eskiden yeniye.
 *   gun: "YYYY-MM-DD"
 *   blokZamani: blok numarası (string) → blok zamanı (unix SANİYE)
 *   Zamanı olmayan bir blok varsa Error fırlat.
 * Dikkat: UTC'de 22:30 olan bir bağış Türkiye'de ertesi gün 01:30'dur.
 */
export function gunlukToplamlar(olaylar: readonly BagisOlayi[], blokZamani: Record<string, number>): GunlukToplam[] {
  throw new Error("TODO");
}

/**
 * Kumbara'nın [baslangic, bitis] arasındaki bütün BagisYapildi event'lerini çeker.
 *   - blokAraliklari ile parçalara böl, her parça için istemci.getContractEvents'i SIRAYLA çağır.
 *   - args'ı eksik ya da blockNumber'ı null olan logları atla (bekleyen bloklar böyle gelir).
 *   - Sonucu blok numarasına, aynı blokta logIndex'e (sira) göre sırala.
 */
export async function tumBagislariCek(
  istemci: OlayIstemcisi,
  adres: Address,
  baslangic: bigint,
  bitis: bigint,
  adim: bigint = 10_000n,
): Promise<BagisOlayi[]> {
  throw new Error("TODO");
}
