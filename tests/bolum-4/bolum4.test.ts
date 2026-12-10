/* Bu dosyayı DEĞİŞTİRME. Bölüm 4 yardımcılarını kontrol ediyor. */
import { describe, expect, it } from "vitest";
import { parseEther } from "viem";
import { ethFormatla, kisaAdres, metadataDogrula, seviyeBilgisi } from "@/alistirmalar/bolum-4/format";
import builder from "../../tests/fixtures/builder.json";

describe("kisaAdres", () => {
  it("adresi kısaltır", () => {
    expect(kisaAdres("0x1234567890abcdef1234567890abcdef12345678")).toBe("0x1234…5678");
    expect(kisaAdres("0xAbCdEf0000000000000000000000000000009876")).toBe("0xAbCd…9876");
  });

  it("geçersiz adreste hata", () => {
    expect(() => kisaAdres("merhaba")).toThrow("Geçersiz adres");
    expect(() => kisaAdres("0x1234")).toThrow("Geçersiz adres");
  });
});

describe("ethFormatla", () => {
  it("tam sayılar", () => {
    expect(ethFormatla(0n)).toBe("0");
    expect(ethFormatla(10n ** 18n)).toBe("1");
    expect(ethFormatla(parseEther("12"))).toBe("12");
  });

  it("ondalıklı, sondaki sıfırlar yok", () => {
    expect(ethFormatla(parseEther("0.001"))).toBe("0.001");
    expect(ethFormatla(parseEther("1.5"))).toBe("1.5");
  });

  it("fazla basamağı keser, yuvarlamaz", () => {
    expect(ethFormatla(1234567890000000000n)).toBe("1.2345");
    expect(ethFormatla(parseEther("0.99999"))).toBe("0.9999");
    expect(ethFormatla(1n)).toBe("0");
  });

  it("ondalik parametresi", () => {
    expect(ethFormatla(1234567890000000000n, 2)).toBe("1.23");
    expect(ethFormatla(1234567890000000000n, 0)).toBe("1");
    expect(ethFormatla(1n, 18)).toBe("0.000000000000000001");
  });

  it("çok büyük sayılarda hassasiyet kaybı yok (bigint)", () => {
    expect(ethFormatla(123456789012345678901234567890n)).toBe("123456789012.3456");
  });
});

describe("seviyeBilgisi", () => {
  it("üç seviye", () => {
    expect(seviyeBilgisi(0)).toEqual({ ad: "Çaylak", emoji: "🌱" });
    expect(seviyeBilgisi(1)).toEqual({ ad: "Builder", emoji: "🔨" });
    expect(seviyeBilgisi(2)).toEqual({ ad: "Hacker", emoji: "⚡" });
  });

  it("geçersiz seviyede hata", () => {
    expect(() => seviyeBilgisi(3)).toThrow("Geçersiz seviye");
    expect(() => seviyeBilgisi(-1)).toThrow("Geçersiz seviye");
    expect(() => seviyeBilgisi(1.5)).toThrow("Geçersiz seviye");
  });
});

describe("metadataDogrula", () => {
  it("kulübün gerçek Builder metadata'sını kabul eder", () => {
    const m = metadataDogrula(builder);
    expect(m.name).toContain("Builder");
    expect(m.image).toBe("https://raw.githubusercontent.com/YTU-BLOCKCHAIN/developer-roadmap/main/nft/kulup-rozeti.png");
    expect(m.attributes.length).toBeGreaterThan(0);
  });

  it("attributes yoksa boş dizi", () => {
    const m = metadataDogrula({ name: "a", description: "b", image: "https://x.y/z.png" });
    expect(m.attributes).toEqual([]);
  });

  it("bozuk veriyi reddeder", () => {
    expect(() => metadataDogrula(null)).toThrow("Geçersiz metadata");
    expect(() => metadataDogrula("rozet")).toThrow("Geçersiz metadata");
    expect(() => metadataDogrula({ name: "a", description: "b" })).toThrow("Geçersiz metadata");
    expect(() => metadataDogrula({ name: 1, description: "b", image: "https://x" })).toThrow("Geçersiz metadata");
    expect(() => metadataDogrula({ name: "a", description: "b", image: "javascript:alert(1)" })).toThrow("Geçersiz metadata");
    expect(() => metadataDogrula({ name: "a", description: "b", image: "https://x", attributes: "yok" })).toThrow("Geçersiz metadata");
  });
});
