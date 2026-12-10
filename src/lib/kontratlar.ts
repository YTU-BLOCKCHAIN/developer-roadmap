import type { Address } from "viem";

/*
  Step 3'te Sepolia'ya deploy ettiğin kontratlar (Notion 4.4).
  Adresleri koda yazmıyoruz; .env.local dosyasından okuyoruz:
    NEXT_PUBLIC_KUMBARA_ADRESI=0x...
    NEXT_PUBLIC_ROZET_ADRESI=0x...
  NEXT_PUBLIC_ ile başlayan değişkenler tarayıcıya gönderilir. Burada sadece
  herkese açık kontrat adresleri var; ASLA private key koyma.

  ABI: Kontratın dışarıdan çağrılabilen fonksiyonlarının listesi. Step 2'de
  LINK token için parseAbi ile yazdığın şeyin aynısı. "as const" sayesinde
  TypeScript fonksiyon adlarını ve parametre tiplerini biliyor.
*/

export const KUMBARA_ADRESI = process.env.NEXT_PUBLIC_KUMBARA_ADRESI as Address | undefined;
export const ROZET_ADRESI = process.env.NEXT_PUBLIC_ROZET_ADRESI as Address | undefined;

export const kumbaraAbi = [
  { type: "function", name: "owner", stateMutability: "view", inputs: [], outputs: [{ type: "address" }] },
  { type: "function", name: "MIN_BAGIS", stateMutability: "view", inputs: [], outputs: [{ type: "uint256" }] },
  { type: "function", name: "toplamBagis", stateMutability: "view", inputs: [], outputs: [{ type: "uint256" }] },
  { type: "function", name: "bagisciSayisi", stateMutability: "view", inputs: [], outputs: [{ type: "uint256" }] },
  { type: "function", name: "bagislar", stateMutability: "view", inputs: [{ name: "kisi", type: "address" }], outputs: [{ type: "uint256" }] },
  { type: "function", name: "bagisYap", stateMutability: "payable", inputs: [], outputs: [] },
  { type: "function", name: "cek", stateMutability: "nonpayable", inputs: [], outputs: [] },
  {
    type: "event",
    name: "BagisYapildi",
    inputs: [
      { name: "bagisci", type: "address", indexed: true },
      { name: "miktar", type: "uint256", indexed: false },
    ],
  },
  {
    type: "event",
    name: "ParaCekildi",
    inputs: [
      { name: "owner", type: "address", indexed: true },
      { name: "miktar", type: "uint256", indexed: false },
    ],
  },
  { type: "error", name: "SadeceOwner", inputs: [] },
  { type: "error", name: "BagisCokDusuk", inputs: [{ name: "gelen", type: "uint256" }, { name: "minimum", type: "uint256" }] },
  { type: "error", name: "CekilecekParaYok", inputs: [] },
  { type: "error", name: "TransferBasarisiz", inputs: [] },
] as const;

export const rozetAbi = [
  { type: "function", name: "owner", stateMutability: "view", inputs: [], outputs: [{ type: "address" }] },
  { type: "function", name: "toplamRozet", stateMutability: "view", inputs: [], outputs: [{ type: "uint256" }] },
  { type: "function", name: "ownerOf", stateMutability: "view", inputs: [{ name: "tokenId", type: "uint256" }], outputs: [{ type: "address" }] },
  { type: "function", name: "tokenURI", stateMutability: "view", inputs: [{ name: "tokenId", type: "uint256" }], outputs: [{ type: "string" }] },
  { type: "function", name: "rozetSeviyesi", stateMutability: "view", inputs: [{ name: "tokenId", type: "uint256" }], outputs: [{ type: "uint8" }] },
  { type: "function", name: "balanceOf", stateMutability: "view", inputs: [{ name: "owner", type: "address" }], outputs: [{ type: "uint256" }] },
  {
    type: "function",
    name: "rozetVer",
    stateMutability: "nonpayable",
    inputs: [
      { name: "alici", type: "address" },
      { name: "seviye", type: "uint8" },
    ],
    outputs: [{ name: "tokenId", type: "uint256" }],
  },
  {
    type: "event",
    name: "RozetVerildi",
    inputs: [
      { name: "alici", type: "address", indexed: true },
      { name: "tokenId", type: "uint256", indexed: true },
      { name: "seviye", type: "uint8", indexed: false },
    ],
  },
  { type: "error", name: "TransferEdilemez", inputs: [] },
  { type: "error", name: "ZatenVar", inputs: [{ name: "alici", type: "address" }, { name: "seviye", type: "uint8" }] },
  { type: "error", name: "OwnableUnauthorizedAccount", inputs: [{ name: "account", type: "address" }] },
] as const;
