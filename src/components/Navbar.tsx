import Link from "next/link";
import { CuzdanButonu } from "@/components/CuzdanButonu";

const linkler = [
  { href: "/", ad: "Ana Sayfa" },
  { href: "/etkinlikler", ad: "Etkinlikler" },
  { href: "/kumbara", ad: "Kumbara" },
  { href: "/rozet", ad: "Rozetlerim" },
];

export function Navbar() {
  return (
    <header className="border-b border-border">
      <nav className="mx-auto flex w-full max-w-4xl items-center justify-between gap-4 px-4 py-3">
        <div className="flex items-center gap-5">
          <Link href="/" className="font-semibold">
            ⛓️ Kulüp Paneli
          </Link>
          <ul className="hidden gap-4 text-sm text-muted-foreground sm:flex">
            {linkler.map((l) => (
              <li key={l.href}>
                <Link href={l.href} className="hover:text-foreground">
                  {l.ad}
                </Link>
              </li>
            ))}
          </ul>
        </div>
        <CuzdanButonu />
      </nav>
    </header>
  );
}
