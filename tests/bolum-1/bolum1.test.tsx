/* Bu dosyayı DEĞİŞTİRME. Bölüm 1 bileşenlerini kontrol ediyor. */
import { describe, expect, it } from "vitest";
import { render, screen, within } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { Sayac } from "@/alistirmalar/bolum-1/Sayac";
import { EtkinlikKarti } from "@/alistirmalar/bolum-1/EtkinlikKarti";
import { EtkinlikListesi } from "@/alistirmalar/bolum-1/EtkinlikListesi";
import { ornekEtkinlikler } from "@/alistirmalar/bolum-1/etkinlikler";

const BUGUN = new Date("2026-12-15T12:00:00");

describe("Sayac", () => {
  it("0'dan başlar", () => {
    render(<Sayac />);
    expect(screen.getByTestId("sayac-degeri")).toHaveTextContent("0");
  });

  it("Artır ve Azalt çalışır", async () => {
    const user = userEvent.setup();
    render(<Sayac />);
    await user.click(screen.getByRole("button", { name: "Artır" }));
    await user.click(screen.getByRole("button", { name: "Artır" }));
    await user.click(screen.getByRole("button", { name: "Azalt" }));
    expect(screen.getByTestId("sayac-degeri")).toHaveTextContent("1");
  });

  it("0 iken Azalt devre dışı", async () => {
    const user = userEvent.setup();
    render(<Sayac />);
    expect(screen.getByRole("button", { name: "Azalt" })).toBeDisabled();
    await user.click(screen.getByRole("button", { name: "Artır" }));
    expect(screen.getByRole("button", { name: "Azalt" })).toBeEnabled();
  });

  it("Sıfırla sayıyı 0 yapar", async () => {
    const user = userEvent.setup();
    render(<Sayac baslangic={5} />);
    expect(screen.getByTestId("sayac-degeri")).toHaveTextContent("5");
    await user.click(screen.getByRole("button", { name: "Sıfırla" }));
    expect(screen.getByTestId("sayac-degeri")).toHaveTextContent("0");
  });
});

describe("EtkinlikKarti", () => {
  const gelecek = ornekEtkinlikler[0]; // 12 Ocak 2027
  const gecmis = ornekEtkinlikler[2]; // 5 Kasım 2026

  it("başlık, tarih, konum ve türü gösterir", () => {
    render(<EtkinlikKarti etkinlik={gelecek} bugun={BUGUN} />);
    expect(screen.getByRole("heading", { name: gelecek.baslik })).toBeInTheDocument();
    expect(screen.getByText("12 Ocak 2027")).toBeInTheDocument();
    expect(screen.getByText("YTÜ Davutpaşa")).toBeInTheDocument();
    expect(screen.getByText("Workshop")).toBeInTheDocument();
  });

  it("gelecekteki etkinlik için Yaklaşıyor", () => {
    render(<EtkinlikKarti etkinlik={gelecek} bugun={BUGUN} />);
    expect(screen.getByText("Yaklaşıyor")).toBeInTheDocument();
    expect(screen.queryByText("Tamamlandı")).not.toBeInTheDocument();
  });

  it("geçmiş etkinlik için Tamamlandı", () => {
    render(<EtkinlikKarti etkinlik={gecmis} bugun={BUGUN} />);
    expect(screen.getByText("Tamamlandı")).toBeInTheDocument();
    expect(screen.queryByText("Yaklaşıyor")).not.toBeInTheDocument();
  });
});

describe("EtkinlikListesi", () => {
  const basliklar = () => screen.queryAllByRole("heading").map((h) => h.textContent);

  it("hepsini tarihe göre sıralı gösterir", () => {
    render(<EtkinlikListesi etkinlikler={ornekEtkinlikler} bugun={BUGUN} />);
    expect(screen.getByText("4 etkinlik")).toBeInTheDocument();
    expect(basliklar()).toEqual([
      "Web3 Kariyer Sohbetleri",
      "Foundry ile Test Yazmak",
      "Solidity'ye Giriş Workshop'u",
      "Kulüp İçi Mini Hackathon",
    ]);
  });

  it("arama büyük/küçük harfe duyarsız", async () => {
    const user = userEvent.setup();
    render(<EtkinlikListesi etkinlikler={ornekEtkinlikler} bugun={BUGUN} />);
    await user.type(screen.getByPlaceholderText("Etkinlik ara"), "FOUNDRY");
    expect(basliklar()).toEqual(["Foundry ile Test Yazmak"]);
    expect(screen.getByText("1 etkinlik")).toBeInTheDocument();
  });

  it("Türkçe karakterlerle arama", async () => {
    const user = userEvent.setup();
    render(<EtkinlikListesi etkinlikler={ornekEtkinlikler} bugun={BUGUN} />);
    await user.type(screen.getByPlaceholderText("Etkinlik ara"), "kulüp içi");
    expect(basliklar()).toEqual(["Kulüp İçi Mini Hackathon"]);
  });

  it("tür filtresi ve aria-pressed", async () => {
    const user = userEvent.setup();
    render(<EtkinlikListesi etkinlikler={ornekEtkinlikler} bugun={BUGUN} />);
    expect(screen.getByRole("button", { name: "Tümü" })).toHaveAttribute("aria-pressed", "true");
    await user.click(screen.getByRole("button", { name: "Workshop" }));
    expect(screen.getByRole("button", { name: "Workshop" })).toHaveAttribute("aria-pressed", "true");
    expect(screen.getByRole("button", { name: "Tümü" })).toHaveAttribute("aria-pressed", "false");
    expect(basliklar()).toEqual(["Foundry ile Test Yazmak", "Solidity'ye Giriş Workshop'u"]);
  });

  it("arama ve tür birlikte çalışır, sonuç yoksa mesaj", async () => {
    const user = userEvent.setup();
    render(<EtkinlikListesi etkinlikler={ornekEtkinlikler} bugun={BUGUN} />);
    await user.click(screen.getByRole("button", { name: "Meetup" }));
    await user.type(screen.getByPlaceholderText("Etkinlik ara"), "foundry");
    expect(basliklar()).toEqual([]);
    expect(screen.getByText("Etkinlik bulunamadı")).toBeInTheDocument();
    expect(screen.getByText("0 etkinlik")).toBeInTheDocument();
  });

  it("her etkinlik bir kart (article)", () => {
    const { container } = render(<EtkinlikListesi etkinlikler={ornekEtkinlikler} bugun={BUGUN} />);
    const kartlar = container.querySelectorAll("article");
    expect(kartlar).toHaveLength(4);
    expect(within(kartlar[0] as HTMLElement).getByText("Tamamlandı")).toBeInTheDocument();
  });
});
