/* Bu dosyayı DEĞİŞTİRME. Repo kökündeki AGENTS.md ve AI_GUNLUGU.md'yi kontrol ediyor. */
import { describe, expect, it } from "vitest";
import { existsSync, readFileSync } from "node:fs";
import { join } from "node:path";

const kok = join(__dirname, "..", "..");
const oku = (ad: string) => (existsSync(join(kok, ad)) ? readFileSync(join(kok, ad), "utf8") : "");
const yorumsuz = (metin: string) => metin.replace(/<!--[\s\S]*?-->/g, "");

describe("AGENTS.md (Notion 5.1)", () => {
  const metin = yorumsuz(oku("AGENTS.md"));

  it("dört başlık var", () => {
    for (const b of ["## Proje", "## Komutlar", "## Kurallar", "## Yapma"]) expect(metin).toContain(b);
  });

  it("TODO kalmamış, yeterince ayrıntılı", () => {
    expect(metin).not.toMatch(/TODO/i);
    expect(metin.trim().length).toBeGreaterThanOrEqual(600);
  });

  it("test komutları yazılmış", () => {
    expect(metin).toContain("forge test");
    expect(metin).toContain("pnpm");
  });
});

describe("AI_GUNLUGU.md (Notion 5.7)", () => {
  const metin = yorumsuz(oku("AI_GUNLUGU.md"));

  it("dört başlık var, TODO kalmamış", () => {
    for (const b of ["## Kullandığım araçlar", "## En iyi prompt'larım", "## AI'ın yaptığı hatalar", "## Öğrendiklerim"]) {
      expect(metin).toContain(b);
    }
    expect(metin).not.toMatch(/TODO/i);
  });

  it("AI'ın yaptığı en az 3 hata yazılmış", () => {
    const bolum = metin.split("## AI'ın yaptığı hatalar")[1]?.split(/\n## /)[0] ?? "";
    const maddeler = bolum.split("\n").filter((s) => /^\s*[-*] \S/.test(s));
    expect(maddeler.length).toBeGreaterThanOrEqual(3);
  });
});
