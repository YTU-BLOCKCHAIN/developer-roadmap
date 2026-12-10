// Sepolia'daki Kumbara'nın bütün bağışlarını çekip konsola rapor basar.
//   cp .env.example .env   (adresleri yaz)
//   pnpm rapor
import { createPublicClient, formatEther, http, isAddress } from "viem";
import { sepolia } from "viem/chains";
import { bagisciSiralamasi, gunlukToplamlar, tumBagislariCek } from "./indexer";

process.loadEnvFile?.(".env");
const adres = process.env.KUMBARA_ADRESI ?? "";
if (!isAddress(adres)) throw new Error(".env dosyasına geçerli bir KUMBARA_ADRESI yaz.");

const istemci = createPublicClient({
  chain: sepolia,
  transport: http(process.env.SEPOLIA_RPC_URL || "https://ethereum-sepolia-rpc.publicnode.com"),
});

const bitis = await istemci.getBlockNumber();
const baslangic = BigInt(process.env.BASLANGIC_BLOGU || "0");
console.log(`Bloklar ${baslangic} → ${bitis} taranıyor...`);

const olaylar = await tumBagislariCek(istemci, adres, baslangic, bitis);
console.log(`${olaylar.length} bağış bulundu.\n`);

console.log("🏆 Bağışçı sıralaması");
for (const [i, s] of bagisciSiralamasi(olaylar).entries()) {
  console.log(`${i + 1}. ${s.adres}  ${formatEther(s.toplam)} ETH  (${s.adet} bağış)`);
}

const bloklar = [...new Set(olaylar.map((o) => o.blokNumarasi))];
const zamanlar: Record<string, number> = {};
for (const b of bloklar) {
  const blok = await istemci.getBlock({ blockNumber: b });
  zamanlar[b.toString()] = Number(blok.timestamp);
}
console.log("\n📅 Günlük toplam (Türkiye saati)");
for (const g of gunlukToplamlar(olaylar, zamanlar)) console.log(`${g.gun}  ${formatEther(g.toplam)} ETH`);
