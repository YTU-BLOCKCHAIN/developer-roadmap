// Step 3'teki KulupKumbarasi'nın event'leri (sadece bu pakette kullandıklarımız)
export const kumbaraAbi = [
  {
    type: "event",
    name: "BagisYapildi",
    inputs: [
      { name: "bagisci", type: "address", indexed: true },
      { name: "miktar", type: "uint256", indexed: false },
    ],
  },
] as const;
