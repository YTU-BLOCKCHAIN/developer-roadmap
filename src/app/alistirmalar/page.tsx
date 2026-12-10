import { Sayac } from "@/alistirmalar/bolum-1/Sayac";
import { EtkinlikKarti } from "@/alistirmalar/bolum-1/EtkinlikKarti";
import { ornekEtkinlikler } from "@/alistirmalar/bolum-1/etkinlikler";

/* Bölüm 1 bileşenlerini tarayıcıda görmek için: pnpm dev → localhost:3000/alistirmalar */
export default function Alistirmalar() {
  return (
    <div className="flex flex-col gap-8">
      <h1 className="text-2xl font-bold">Bölüm 1 · React alıştırmaları</h1>
      <section className="flex flex-col gap-3">
        <h2 className="font-semibold">Sayaç</h2>
        <Sayac />
      </section>
      <section className="flex flex-col gap-3">
        <h2 className="font-semibold">Etkinlik Kartı</h2>
        <EtkinlikKarti etkinlik={ornekEtkinlikler[0]} bugun={new Date("2026-12-15")} />
      </section>
    </div>
  );
}
