import Link from "next/link";
import { Button } from "@/components/ui/button";

export default function AnaSayfa() {
  return (
    <div className="flex flex-col gap-4">
      <h1 className="text-3xl font-bold">Kulüp Oylaması</h1>
      <p className="text-muted-foreground">
        YTU Blockchain Developer Roadmap · Step 5. Rozet sahiplerinin, rozet seviyesine göre ağırlıklı oy verdiği kulüp kararları.
      </p>
      <div>
        <Button asChild>
          <Link href="/oylama">Önergelere git</Link>
        </Button>
      </div>
    </div>
  );
}
