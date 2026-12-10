import { readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";

// Notion 6.5 — HACKATHON.md kontrolü
const md = readFileSync(new URL("../../HACKATHON.md", import.meta.url), "utf8");
const bolum = (ad: string) => md.split(new RegExp(`^## ${ad}\\s*$`, "m"))[1]?.split(/^## /m)[0] ?? "";

describe("HACKATHON.md", () => {
  it("TODO kalmamış", () => {
    expect(md).not.toMatch(/TODO/);
  });
  it("yol seçilmiş (A, B ya da C)", () => {
    expect(md).toMatch(/Seçtiğim yol:\s*[ABC]\b/);
  });
  it("bütün başlıklar var ve dolu", () => {
    for (const ad of ["Proje", "Takım", "Linkler", "Teknik", "AI kullanımı", "Öğrendiklerim"]) {
      expect(md, `## ${ad} başlığı`).toMatch(new RegExp(`^## ${ad}\\s*$`, "m"));
      expect(bolum(ad).trim().length, `## ${ad} çok kısa`).toBeGreaterThan(40);
    }
  });
  it("linkler: GitHub, demo videosu, kontrat", () => {
    const l = bolum("Linkler");
    expect(l).toMatch(/https:\/\/github\.com\/\S+/);
    expect(l).toMatch(/https:\/\/(www\.)?(youtube\.com|youtu\.be|loom\.com)\/\S+/);
    expect(l).toMatch(/https:\/\/\S*(etherscan\.io|blockscout|explorer)\S*/);
  });
});
