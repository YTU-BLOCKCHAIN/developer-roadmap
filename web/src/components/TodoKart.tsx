import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";

/** İskelet sayfalarda yapılacakları gösteren kart. Sayfayı yazınca bunu kaldır. */
export function TodoKart({ baslik, maddeler }: { baslik: string; maddeler: string[] }) {
  return (
    <Card className="border-dashed">
      <CardHeader>
        <CardTitle>🚧 {baslik}</CardTitle>
        <CardDescription>Bu sayfayı sen yazacaksın. Ayrıntılar Notion 4.8&apos;de.</CardDescription>
      </CardHeader>
      <CardContent>
        <ul className="list-disc space-y-1 pl-5 text-sm">
          {maddeler.map((m) => (
            <li key={m}>{m}</li>
          ))}
        </ul>
      </CardContent>
    </Card>
  );
}
