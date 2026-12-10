"use client";

import { Button } from "@/components/ui/button";

/*
  BÖLÜM 3 (Notion 4.3) — Cüzdan butonu
  Bu bileşeni SEN yazıyorsun. İstenenler:
    - Cüzdan bağlı değilse: "Cüzdanı Bağla" butonu → MetaMask'i açar.
      İpucu: const { connect, connectors } = useConnect();
             connect({ connector: connectors[0] })
    - Bağlıysa: kısaltılmış adres (0x1234…abcd) ve "Çıkış" butonu.
      İpucu: const { address, isConnected } = useConnection();
             const { disconnect } = useDisconnect();
    - Bağlı ama ağ Sepolia değilse: "Sepolia'ya geç" butonu.
      İpucu: useChainId(), useSwitchChain(), sepolia.id
    - Adresi kısaltmak için Bölüm 4'te yazacağın kisaAdres() fonksiyonunu kullan.

  Dikkat: Sayfa ilk önce sunucuda çizilir, sunucuda cüzdan yoktur. Bağlantı
  durumu tarayıcıda belli olur. "Hydration" uyarısı alırsan Notion 4.7'ye bak.
*/
export function CuzdanButonu() {
  // TODO: Bu satırı sil ve bileşeni yaz.
  return (
    <Button variant="outline" disabled>
      TODO: Cüzdan butonu
    </Button>
  );
}
