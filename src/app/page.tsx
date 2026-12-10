import Link from "next/link";
import { Card, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";

const bolumler = [
  { href: "/alistirmalar", baslik: "Bölüm 1 · React", aciklama: "Sayaç ve etkinlik bileşenleri (Notion 4.1)" },
  { href: "/etkinlikler", baslik: "Bölüm 2 · Next.js", aciklama: "Çok sayfalı kulüp sitesi (Notion 4.2)" },
  { href: "/kumbara", baslik: "Teslim · Kumbara", aciklama: "Step 3'teki Kulüp Kumbarası'na bağlan (Notion 4.8)" },
  { href: "/rozet", baslik: "Teslim · Rozetlerim", aciklama: "Step 3'teki Kulüp Rozeti'ne bağlan (Notion 4.8)" },
];

export default function AnaSayfa() {
  return (
    <div className="flex flex-col gap-6">
      <div>
        <h1 className="text-3xl font-bold">Kulüp Paneli</h1>
        <p className="mt-2 text-muted-foreground">
          YTU Blockchain Developer Roadmap · Step 4. Step 3&apos;te yazdığın kontratlara bağlanan dApp.
        </p>
      </div>
      <div className="grid gap-4 sm:grid-cols-2">
        {bolumler.map((b) => (
          <Link key={b.href} href={b.href}>
            <Card className="h-full transition-colors hover:bg-muted">
              <CardHeader>
                <CardTitle>{b.baslik}</CardTitle>
                <CardDescription>{b.aciklama}</CardDescription>
              </CardHeader>
            </Card>
          </Link>
        ))}
      </div>
    </div>
  );
}
