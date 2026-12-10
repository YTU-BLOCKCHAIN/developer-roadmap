import type { Metadata } from "next";
import "./globals.css";
import { Providers } from "./providers";
import { Navbar } from "@/components/Navbar";

export const metadata: Metadata = {
  title: "Kulüp Paneli · YTU Blockchain",
  description: "YTU Blockchain Developer Roadmap — Step 4 dApp",
};

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="tr" className="h-full antialiased">
      <body className="flex min-h-full flex-col font-sans">
        <Providers>
          <Navbar />
          <main className="mx-auto w-full max-w-4xl flex-1 px-4 py-8">{children}</main>
        </Providers>
      </body>
    </html>
  );
}
