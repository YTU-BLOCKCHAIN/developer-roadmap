import { createConfig, http } from "wagmi";
import { sepolia } from "wagmi/chains";
import { injected } from "wagmi/connectors";

/*
  wagmi ayarları (Notion 4.3)
  - chains: Uygulamanın çalıştığı ağlar. Biz sadece Sepolia kullanıyoruz.
  - connectors: Cüzdana nasıl bağlanılacağı. injected() = tarayıcıya
    eklenti olarak kurulu cüzdan (MetaMask).
  - transports: Blockchain'den veri okumak için kullanılan RPC adresi.
    Step 2'de viem'de yazdığın createPublicClient({ transport: http(...) }) ile aynı şey.
*/
export const config = createConfig({
  chains: [sepolia],
  connectors: [injected()],
  transports: {
    [sepolia.id]: http(process.env.NEXT_PUBLIC_SEPOLIA_RPC_URL || "https://ethereum-sepolia-rpc.publicnode.com"),
  },
  ssr: true,
});

declare module "wagmi" {
  interface Register {
    config: typeof config;
  }
}
