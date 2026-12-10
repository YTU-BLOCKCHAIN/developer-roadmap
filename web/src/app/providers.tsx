"use client";

import { useState } from "react";
import { WagmiProvider } from "wagmi";
import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import { config } from "@/lib/wagmi";

/*
  Bütün sayfaları saran sağlayıcılar (Notion 4.3).
  - WagmiProvider: wagmi hook'larının (useConnection, useReadContract...) çalışması için.
  - QueryClientProvider: wagmi okuduğu veriyi TanStack Query ile önbelleğe alıyor.
*/
export function Providers({ children }: { children: React.ReactNode }) {
  const [queryClient] = useState(() => new QueryClient());

  return (
    <WagmiProvider config={config}>
      <QueryClientProvider client={queryClient}>{children}</QueryClientProvider>
    </WagmiProvider>
  );
}
