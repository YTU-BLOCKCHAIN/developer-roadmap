/*
  BÖLÜM 5 (Notion 4.5) — Yazma yardımcıları
  Kontrata yazarken (bağış, para çekme, rozet verme) kullanıcıya ne olduğunu
  anlatan fonksiyonlar. Ham hata mesajı ("execution reverted: 0x5b4f...")
  kullanıcıya hiçbir şey anlatmaz; bunları Türkçe ve anlaşılır hale getiriyoruz.

  Test:  pnpm test tests/bolum-5
*/
import type { Hash } from "viem";

/**
 * Bir işlem hatasını kullanıcıya gösterilecek Türkçe mesaja çevirir.
 *
 * viem hataları iç içe gelir: ContractFunctionExecutionError'ın içinde (cause)
 * ContractFunctionRevertedError olur, onun data.errorName alanında kontrattaki
 * hatanın adı yazar. İç içe hataları gezmek için viem'deki BaseError'ın
 * walk() fonksiyonunu kullan:
 *     if (hata instanceof BaseError) {
 *       const ic = hata.walk((e) => e instanceof ContractFunctionRevertedError);
 *       ...
 *     }
 *
 * Beklenen mesajlar (birebir aynı yazılmalı):
 *   Kullanıcı cüzdanda reddetti (UserRejectedRequestError) → "İşlemi cüzdanında reddettin."
 *   Yetersiz bakiye (InsufficientFundsError)               → "Cüzdanında yeterli Sepolia ETH yok."
 *   Kontrat hataları (errorName):
 *     SadeceOwner, OwnableUnauthorizedAccount → "Bu işlemi sadece kontratın sahibi yapabilir."
 *     BagisCokDusuk(gelen, minimum)           → "Bağış çok düşük. En az <minimum> ETH göndermelisin."
 *                                                (<minimum>: ethFormatla(minimum) ile, ör. "0.001")
 *     CekilecekParaYok                        → "Kumbarada çekilecek para yok."
 *     ZatenVar                                → "Bu kişinin bu seviyede zaten bir rozeti var."
 *     TransferEdilemez                        → "Rozetler transfer edilemez."
 *   Diğer her şey                             → "Beklenmeyen bir hata oldu."
 */
export function hataMesaji(hata: unknown): string {
  throw new Error("TODO");
}

export type IslemDurumuGirdisi = {
  imzaBekleniyor: boolean; // useWriteContract → isPending
  onayBekleniyor: boolean; // useWaitForTransactionReceipt → isLoading
  basarili: boolean; // useWaitForTransactionReceipt → isSuccess
  hata: unknown; // ikisinden gelen error (yoksa null/undefined)
};

export type IslemDurumu = { tur: "bekliyor" | "basarili" | "hata"; mesaj: string } | null;

/**
 * Formun altında gösterilecek durum satırı.
 * Öncelik sırası: hata > basarili > onayBekleniyor > imzaBekleniyor > hiçbiri
 *   hata varsa              → { tur: "hata", mesaj: hataMesaji(hata) }
 *   basarili                → { tur: "basarili", mesaj: "İşlem onaylandı ✅" }
 *   onayBekleniyor          → { tur: "bekliyor", mesaj: "İşlem ağa gönderildi, onaylanması bekleniyor…" }
 *   imzaBekleniyor          → { tur: "bekliyor", mesaj: "Cüzdanında onay bekleniyor…" }
 *   hiçbiri                 → null
 */
export function islemDurumu(girdi: IslemDurumuGirdisi): IslemDurumu {
  throw new Error("TODO");
}

/**
 * Sepolia Etherscan linki üretir.
 *   etherscanLinki("0xabc...")            → "https://sepolia.etherscan.io/tx/0xabc..."
 *   etherscanLinki("0xabc...", "address") → "https://sepolia.etherscan.io/address/0xabc..."
 */
export function etherscanLinki(deger: Hash | `0x${string}`, tur: "tx" | "address" = "tx"): string {
  throw new Error("TODO");
}
