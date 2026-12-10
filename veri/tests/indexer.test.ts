import { describe, expect, it, vi } from "vitest";
import { parseEther, type Address } from "viem";
import {
  bagisciSiralamasi,
  blokAraliklari,
  gunlukToplamlar,
  tumBagislariCek,
  type BagisOlayi,
  type OlayIstemcisi,
} from "../src/indexer";

const ALI = "0x70997970C51812dc3A010C7d01b50e0d17dc79C8" as Address;
const AYSE = "0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC" as Address;
const KUMBARA = "0x5FbDB2315678afecb367f032d93F642f64180aa3" as Address;

const olay = (bagisci: Address, eth: string, blok: bigint, sira = 0): BagisOlayi => ({
  bagisci,
  miktar: parseEther(eth),
  blokNumarasi: blok,
  sira,
});

describe("blokAraliklari", () => {
  it("aralığı parçalara böler, iki uç da dahil", () => {
    expect(blokAraliklari(0n, 25n, 10n)).toEqual([
      { fromBlock: 0n, toBlock: 9n },
      { fromBlock: 10n, toBlock: 19n },
      { fromBlock: 20n, toBlock: 25n },
    ]);
  });
  it("tam bölünen aralıkta fazladan parça yok", () => {
    expect(blokAraliklari(100n, 119n, 10n)).toEqual([
      { fromBlock: 100n, toBlock: 109n },
      { fromBlock: 110n, toBlock: 119n },
    ]);
  });
  it("tek blok", () => {
    expect(blokAraliklari(5n, 5n, 10n)).toEqual([{ fromBlock: 5n, toBlock: 5n }]);
  });
  it("baslangic > bitis ise boş", () => {
    expect(blokAraliklari(10n, 5n, 10n)).toEqual([]);
  });
  it("adim 0 ya da negatifse hata", () => {
    expect(() => blokAraliklari(0n, 10n, 0n)).toThrow();
    expect(() => blokAraliklari(0n, 10n, -1n)).toThrow();
  });
});

describe("bagisciSiralamasi", () => {
  it("toplama göre büyükten küçüğe", () => {
    const s = bagisciSiralamasi([olay(ALI, "0.1", 1n), olay(AYSE, "0.5", 2n), olay(ALI, "0.2", 3n)]);
    expect(s).toEqual([
      { adres: AYSE, toplam: parseEther("0.5"), adet: 1 },
      { adres: ALI, toplam: parseEther("0.3"), adet: 2 },
    ]);
  });
  it("büyük/küçük harf farklı aynı adres tek kişi sayılır", () => {
    const s = bagisciSiralamasi([olay(ALI.toLowerCase() as Address, "0.1", 1n), olay(ALI, "0.1", 2n)]);
    expect(s).toHaveLength(1);
    expect(s[0]).toEqual({ adres: ALI, toplam: parseEther("0.2"), adet: 2 });
  });
  it("eşit toplamda çok bağış yapan önce, sonra adres sırası", () => {
    const BOB = "0x90F79bf6EB2c4f870365E785982E1f101E93b906" as Address;
    const s = bagisciSiralamasi([olay(BOB, "0.2", 1n), olay(AYSE, "0.1", 2n), olay(AYSE, "0.1", 3n), olay(ALI, "0.2", 4n)]);
    expect(s.map((x) => x.adres)).toEqual([AYSE, ALI, BOB]);
  });
  it("boş liste", () => {
    expect(bagisciSiralamasi([])).toEqual([]);
  });
});

describe("gunlukToplamlar", () => {
  // 2026-12-10 12:00:00 UTC
  const OGLE = 1796904000;
  it("aynı güne düşenleri toplar, günler eskiden yeniye", () => {
    const zaman = { "1": OGLE + 86400, "2": OGLE, "3": OGLE + 60 };
    const g = gunlukToplamlar([olay(ALI, "1", 1n), olay(ALI, "0.5", 2n), olay(AYSE, "0.25", 3n)], zaman);
    expect(g).toEqual([
      { gun: "2026-12-10", toplam: parseEther("0.75") },
      { gun: "2026-12-11", toplam: parseEther("1") },
    ]);
  });
  it("Türkiye saatine göre gün: UTC 22:30 ertesi güne düşer", () => {
    const g = gunlukToplamlar([olay(ALI, "1", 1n)], { "1": OGLE + 10.5 * 3600 });
    expect(g).toEqual([{ gun: "2026-12-11", toplam: parseEther("1") }]);
  });
  it("UTC 20:59 hâlâ aynı gün", () => {
    const g = gunlukToplamlar([olay(ALI, "1", 1n)], { "1": OGLE + 8 * 3600 + 59 * 60 });
    expect(g[0].gun).toBe("2026-12-10");
  });
  it("zamanı olmayan blok hata verir", () => {
    expect(() => gunlukToplamlar([olay(ALI, "1", 7n)], {})).toThrow();
  });
});

describe("tumBagislariCek", () => {
  const log = (bagisci: Address | undefined, eth: string | undefined, blok: bigint | null, logIndex = 0) => ({
    args: { bagisci, miktar: eth === undefined ? undefined : parseEther(eth) },
    blockNumber: blok,
    logIndex,
  });

  it("aralıkları sırayla ister ve sonuçları birleştirir", async () => {
    const getContractEvents = vi.fn(async ({ fromBlock }: { fromBlock: bigint; toBlock: bigint }) =>
      fromBlock === 0n ? [log(ALI, "0.1", 5n)] : fromBlock === 10n ? [] : [log(AYSE, "0.2", 22n)],
    );
    const istemci = { getContractEvents } as unknown as OlayIstemcisi;
    const sonuc = await tumBagislariCek(istemci, KUMBARA, 0n, 25n, 10n);
    expect(getContractEvents).toHaveBeenCalledTimes(3);
    expect(getContractEvents.mock.calls.map((c) => [c[0].fromBlock, c[0].toBlock])).toEqual([
      [0n, 9n],
      [10n, 19n],
      [20n, 25n],
    ]);
    expect(getContractEvents.mock.calls[0][0]).toMatchObject({ address: KUMBARA, eventName: "BagisYapildi" });
    expect(sonuc).toEqual([
      { bagisci: ALI, miktar: parseEther("0.1"), blokNumarasi: 5n, sira: 0 },
      { bagisci: AYSE, miktar: parseEther("0.2"), blokNumarasi: 22n, sira: 0 },
    ]);
  });

  it("eksik ve bekleyen logları atlar", async () => {
    const istemci = {
      getContractEvents: async () => [log(undefined, "1", 1n), log(ALI, undefined, 1n), log(ALI, "1", null), log(ALI, "0.3", 2n)],
    } as unknown as OlayIstemcisi;
    const sonuc = await tumBagislariCek(istemci, KUMBARA, 0n, 5n);
    expect(sonuc).toHaveLength(1);
    expect(sonuc[0].miktar).toBe(parseEther("0.3"));
  });

  it("blok ve logIndex'e göre sıralar", async () => {
    const istemci = {
      getContractEvents: async () => [log(ALI, "3", 9n, 0), log(ALI, "2", 4n, 7), log(AYSE, "1", 4n, 2)],
    } as unknown as OlayIstemcisi;
    const sonuc = await tumBagislariCek(istemci, KUMBARA, 0n, 10n);
    expect(sonuc.map((o) => [o.blokNumarasi, o.sira])).toEqual([
      [4n, 2],
      [4n, 7],
      [9n, 0],
    ]);
  });
});
