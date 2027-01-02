export const MAX_AMOUNT = 10n ** 38n - 1n;
export type Money = Readonly<{currency:string; micros:bigint}>;
export function money(currency:string,micros:bigint):Money {
 if(!/^[A-Z]{3}$/.test(currency)||currency.length!==3||typeof micros!=="bigint"||micros<0n||micros>MAX_AMOUNT) throw new RangeError("Invalid money");
 return {currency,micros};
}
export function usageCost(quantity:bigint, tariff:Money):Money {
 if(typeof quantity!=="bigint"||quantity<=0n||quantity>MAX_AMOUNT) throw new RangeError("Invalid quantity");
 const price=money(tariff.currency,tariff.micros);
 return money(price.currency,quantity*price.micros);
}
export function canReserve(limit:Money, spent:Money, reserved:Money, requested:Money):boolean {
 const values=[limit,spent,reserved,requested].map(v=>money(v.currency,v.micros));
 if(values.some(v=>v.currency!==limit.currency)) throw new RangeError("Currency mismatch");
 return spent.micros+reserved.micros+requested.micros<=limit.micros;
}
