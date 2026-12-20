export type HataKodu = 'TIP' | 'RAKAM' | 'UZUNLUK' | 'ILK_HANE' | 'HANE_10' | 'HANE_11';

/** Numara TC Kimlik kuralına uyuyorsa true, uymuyorsa false döndürür. */
export function dogrula(tc: unknown): boolean;

/** Numara geçerliyse null, değilse { kod, mesaj } döndürür. */
export function neden(tc: unknown): { kod: HataKodu; mesaj: string } | null;
