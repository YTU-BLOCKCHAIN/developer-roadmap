import type { Address } from "viem";

/*
  Step 5 teslimindeki KulupOylamasi kontratı (Notion 5.7).
  Adres .env.local'dan:  NEXT_PUBLIC_OYLAMA_ADRESI=0x...
*/
export const OYLAMA_ADRESI = process.env.NEXT_PUBLIC_OYLAMA_ADRESI as Address | undefined;

export const oylamaAbi = [
  { type: "function", name: "onergeSayisi", stateMutability: "view", inputs: [], outputs: [{ type: "uint256" }] },
  {
    type: "function",
    name: "onergeler",
    stateMutability: "view",
    inputs: [{ name: "id", type: "uint256" }],
    outputs: [
      { name: "baslik", type: "string" },
      { name: "olusturan", type: "address" },
      { name: "bitis", type: "uint64" },
      { name: "evetOy", type: "uint256" },
      { name: "hayirOy", type: "uint256" },
    ],
  },
  { type: "function", name: "oyVerdiMi", stateMutability: "view", inputs: [{ name: "id", type: "uint256" }, { name: "kisi", type: "address" }], outputs: [{ type: "bool" }] },
  { type: "function", name: "oyAgirligi", stateMutability: "view", inputs: [{ name: "kisi", type: "address" }], outputs: [{ type: "uint256" }] },
  { type: "function", name: "sonuc", stateMutability: "view", inputs: [{ name: "id", type: "uint256" }], outputs: [{ type: "uint8" }] },
  { type: "function", name: "MIN_SURE", stateMutability: "view", inputs: [], outputs: [{ type: "uint64" }] },
  { type: "function", name: "MAKS_SURE", stateMutability: "view", inputs: [], outputs: [{ type: "uint64" }] },
  {
    type: "function",
    name: "onergeOlustur",
    stateMutability: "nonpayable",
    inputs: [
      { name: "baslik", type: "string" },
      { name: "sure", type: "uint64" },
    ],
    outputs: [{ name: "id", type: "uint256" }],
  },
  {
    type: "function",
    name: "oyVer",
    stateMutability: "nonpayable",
    inputs: [
      { name: "id", type: "uint256" },
      { name: "evet", type: "bool" },
    ],
    outputs: [],
  },
  {
    type: "event",
    name: "OyVerildi",
    inputs: [
      { name: "id", type: "uint256", indexed: true },
      { name: "secmen", type: "address", indexed: true },
      { name: "evet", type: "bool", indexed: false },
      { name: "agirlik", type: "uint256", indexed: false },
    ],
  },
  {
    type: "event",
    name: "OnergeOlusturuldu",
    inputs: [
      { name: "id", type: "uint256", indexed: true },
      { name: "olusturan", type: "address", indexed: true },
      { name: "baslik", type: "string", indexed: false },
      { name: "bitis", type: "uint64", indexed: false },
    ],
  },
  { type: "error", name: "YetkiYok", inputs: [] },
  { type: "error", name: "BosBaslik", inputs: [] },
  { type: "error", name: "GecersizSure", inputs: [] },
  { type: "error", name: "OnergeYok", inputs: [] },
  { type: "error", name: "OylamaBitti", inputs: [] },
  { type: "error", name: "OyHakkiYok", inputs: [] },
  { type: "error", name: "ZatenOyVerdin", inputs: [] },
] as const;

/** sonuc() dönüşü: kontrattaki enum Durum */
export const DURUMLAR = ["Devam", "Kabul", "Red"] as const;
