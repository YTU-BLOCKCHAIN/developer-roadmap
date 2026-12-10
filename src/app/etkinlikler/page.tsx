import { EtkinlikListesi } from "@/alistirmalar/bolum-1/EtkinlikListesi";
import { ornekEtkinlikler } from "@/alistirmalar/bolum-1/etkinlikler";

/*
  BÖLÜM 2 (Notion 4.2) — Mini proje: çok sayfalı kulüp sitesi
  Bu sayfa Bölüm 1'deki EtkinlikListesi'ni kullanıyor. 4.2'de buna:
    - /hakkimizda sayfası,
    - /etkinlikler/[id] detay sayfası (dinamik route),
    - kendi stilin
  ekleyeceksin. Görevler Notion 4.2'de.
*/
export default function EtkinliklerSayfasi() {
  return (
    <div className="flex flex-col gap-6">
      <h1 className="text-2xl font-bold">Etkinlikler</h1>
      <EtkinlikListesi etkinlikler={ornekEtkinlikler} bugun={new Date("2026-12-15")} />
    </div>
  );
}
