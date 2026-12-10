/* Bu dosyayı DEĞİŞTİRME. Bölüm 5 yardımcılarını kontrol ediyor. */
import { describe, expect, it } from "vitest";
import {
  ContractFunctionExecutionError,
  ContractFunctionRevertedError,
  InsufficientFundsError,
  UserRejectedRequestError,
  encodeErrorResult,
  parseEther,
  type Abi,
} from "viem";
import { kumbaraAbi, rozetAbi } from "@/lib/kontratlar";
import { etherscanLinki, hataMesaji, islemDurumu } from "@/alistirmalar/bolum-5/islem";

const ADRES = "0x1234567890abcdef1234567890abcdef12345678" as const;

/** Kontrattan gelmiş gibi gerçek bir viem hatası üretir (iç içe). */
function kontratHatasi(abi: Abi, functionName: string, errorName: string, args: readonly unknown[] = []) {
  const data = encodeErrorResult({ abi, errorName, args } as never);
  const ic = new ContractFunctionRevertedError({ abi, data, functionName });
  const cagriArgs = functionName === "rozetVer" ? [ADRES, 1] : [];
  return new ContractFunctionExecutionError(ic, { abi, functionName, args: cagriArgs, contractAddress: ADRES });
}

describe("hataMesaji", () => {
  it("kullanıcı reddetti", () => {
    const hata = new ContractFunctionExecutionError(new UserRejectedRequestError(new Error("User rejected")), {
      abi: kumbaraAbi,
      functionName: "bagisYap",
      contractAddress: ADRES,
    });
    expect(hataMesaji(hata)).toBe("İşlemi cüzdanında reddettin.");
  });

  it("yetersiz bakiye", () => {
    const hata = new ContractFunctionExecutionError(new InsufficientFundsError(), {
      abi: kumbaraAbi,
      functionName: "bagisYap",
      contractAddress: ADRES,
    });
    expect(hataMesaji(hata)).toBe("Cüzdanında yeterli Sepolia ETH yok.");
  });

  it("Kumbara hataları", () => {
    expect(hataMesaji(kontratHatasi(kumbaraAbi, "cek", "SadeceOwner"))).toBe("Bu işlemi sadece kontratın sahibi yapabilir.");
    expect(hataMesaji(kontratHatasi(kumbaraAbi, "cek", "CekilecekParaYok"))).toBe("Kumbarada çekilecek para yok.");
    expect(
      hataMesaji(kontratHatasi(kumbaraAbi, "bagisYap", "BagisCokDusuk", [parseEther("0.0001"), parseEther("0.001")])),
    ).toBe("Bağış çok düşük. En az 0.001 ETH göndermelisin.");
  });

  it("Rozet hataları", () => {
    expect(hataMesaji(kontratHatasi(rozetAbi, "rozetVer", "ZatenVar", [ADRES, 1]))).toBe(
      "Bu kişinin bu seviyede zaten bir rozeti var.",
    );
    expect(hataMesaji(kontratHatasi(rozetAbi, "rozetVer", "OwnableUnauthorizedAccount", [ADRES]))).toBe(
      "Bu işlemi sadece kontratın sahibi yapabilir.",
    );
    expect(hataMesaji(kontratHatasi(rozetAbi, "rozetVer", "TransferEdilemez"))).toBe("Rozetler transfer edilemez.");
  });

  it("bilinmeyen hatalar", () => {
    expect(hataMesaji(new Error("bir şey oldu"))).toBe("Beklenmeyen bir hata oldu.");
    expect(hataMesaji("metin")).toBe("Beklenmeyen bir hata oldu.");
    expect(hataMesaji(undefined)).toBe("Beklenmeyen bir hata oldu.");
  });
});

describe("islemDurumu", () => {
  const bos = { imzaBekleniyor: false, onayBekleniyor: false, basarili: false, hata: null };

  it("hiçbir şey yokken null", () => {
    expect(islemDurumu(bos)).toBeNull();
  });

  it("aşamalar", () => {
    expect(islemDurumu({ ...bos, imzaBekleniyor: true })).toEqual({ tur: "bekliyor", mesaj: "Cüzdanında onay bekleniyor…" });
    expect(islemDurumu({ ...bos, onayBekleniyor: true })).toEqual({
      tur: "bekliyor",
      mesaj: "İşlem ağa gönderildi, onaylanması bekleniyor…",
    });
    expect(islemDurumu({ ...bos, basarili: true })).toEqual({ tur: "basarili", mesaj: "İşlem onaylandı ✅" });
  });

  it("öncelik: hata > başarılı > onay > imza", () => {
    const hata = kontratHatasi(kumbaraAbi, "cek", "SadeceOwner");
    expect(islemDurumu({ imzaBekleniyor: true, onayBekleniyor: true, basarili: true, hata })).toEqual({
      tur: "hata",
      mesaj: "Bu işlemi sadece kontratın sahibi yapabilir.",
    });
    expect(islemDurumu({ ...bos, imzaBekleniyor: true, onayBekleniyor: true, basarili: true })?.tur).toBe("basarili");
    expect(islemDurumu({ ...bos, imzaBekleniyor: true, onayBekleniyor: true })?.mesaj).toContain("ağa gönderildi");
  });
});

describe("etherscanLinki", () => {
  it("tx ve adres", () => {
    const tx = "0xaaaabbbbccccddddeeeeffff0000111122223333444455556666777788889999" as const;
    expect(etherscanLinki(tx)).toBe(`https://sepolia.etherscan.io/tx/${tx}`);
    expect(etherscanLinki(ADRES, "address")).toBe(`https://sepolia.etherscan.io/address/${ADRES}`);
  });
});
