/* Bu dosyayı DEĞİŞTİRME. Her describe bloğunun son testi AI'ın hatasını yakalıyor. */
import { describe, expect, it } from "vitest";
import { ayniAdresMi, ethGirdisiniCoz, kalanSure } from "@/alistirmalar/bolum-3/aiYardimcilari";

const SIMDI_MS = 1_800_000_000_000; // ms
const SIMDI_SN = 1_800_000_000n; // saniye (kontrattaki block.timestamp gibi)

describe("kalanSure", () => {
  it("geçmiş bitiş → Bitti", () => {
    expect(kalanSure(SIMDI_SN - 10n, SIMDI_MS)).toBe("Bitti");
    expect(kalanSure(SIMDI_SN, SIMDI_MS)).toBe("Bitti");
  });

  it("saniye ile milisaniyeyi karıştırmaz", () => {
    expect(kalanSure(SIMDI_SN + 2n * 86400n + 3n * 3600n, SIMDI_MS)).toBe("2 gün 3 saat");
    expect(kalanSure(SIMDI_SN + 5n * 3600n + 12n * 60n, SIMDI_MS)).toBe("5 saat 12 dakika");
    expect(kalanSure(SIMDI_SN + 45n * 60n, SIMDI_MS)).toBe("45 dakika");
    expect(kalanSure(SIMDI_SN + 30n, SIMDI_MS)).toBe("1 dakikadan az");
  });
});

describe("ethGirdisiniCoz", () => {
  it("geçersiz girdiler", () => {
    expect(ethGirdisiniCoz("")).toBeNull();
    expect(ethGirdisiniCoz("abc")).toBeNull();
    expect(ethGirdisiniCoz("-1")).toBeNull();
  });

  it("noktalı girdiler", () => {
    expect(ethGirdisiniCoz("1")).toBe(10n ** 18n);
    expect(ethGirdisiniCoz("0.5")).toBe(5n * 10n ** 17n);
  });

  it("Türkçe virgül ve tam hassasiyet", () => {
    expect(ethGirdisiniCoz("0,5")).toBe(5n * 10n ** 17n);
    expect(ethGirdisiniCoz("1,25")).toBe(125n * 10n ** 16n);
    expect(ethGirdisiniCoz("0.000000000000000001")).toBe(1n);
    expect(ethGirdisiniCoz("1.123456789123456789")).toBe(1123456789123456789n);
    expect(ethGirdisiniCoz("12abc")).toBeNull();
  });
});

describe("ayniAdresMi", () => {
  const kucuk = "0x5aaeb6053f3e94c9b9a09f33669435e7ef1beaed";
  const checksum = "0x5aAeb6053F3E94C9b9A09f33669435E7Ef1BeAed";

  it("aynı yazılış ve farklı adres", () => {
    expect(ayniAdresMi(kucuk, kucuk)).toBe(true);
    expect(ayniAdresMi(kucuk, "0x0000000000000000000000000000000000000001")).toBe(false);
  });

  it("büyük/küçük harf farkı aynı adres sayılır", () => {
    expect(ayniAdresMi(kucuk, checksum)).toBe(true);
    expect(ayniAdresMi(checksum.toUpperCase().replace("0X", "0x"), kucuk)).toBe(true);
  });
});
