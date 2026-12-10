import Link from "next/link";
import { CuzdanButonu } from "@/components/CuzdanButonu";

export function Navbar() {
  return (
    <header className="border-b border-border">
      <nav className="mx-auto flex w-full max-w-4xl items-center justify-between gap-4 px-4 py-3">
        <div className="flex items-center gap-5">
          <Link href="/" className="font-semibold">
            🗳️ Kulüp Oylaması
          </Link>
          <Link href="/oylama" className="text-sm text-muted-foreground hover:text-foreground">
            Önergeler
          </Link>
        </div>
        <CuzdanButonu />
      </nav>
    </header>
  );
}
