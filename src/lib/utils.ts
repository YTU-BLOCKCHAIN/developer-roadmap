import { clsx, type ClassValue } from "clsx";
import { twMerge } from "tailwind-merge";

/** shadcn'in sınıf birleştirme yardımcısı: cn("p-2", kosul && "bg-red-500") */
export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}
