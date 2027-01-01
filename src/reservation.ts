import {money,canReserve,type Money} from "./cost.ts";
export type Reservation = Readonly<{id:string;amount:Money;state:"RESERVED"|"SETTLED"|"RELEASED";actual?:Money}>;
export class BudgetLedger {
 readonly limit:Money;
 #entries=new Map<string,Reservation>();
 constructor(limit:Money){this.limit=Object.freeze(money(limit.currency,limit.micros));}
 totals(){let spent=0n,reserved=0n;for(const r of this.#entries.values()){if(r.state==="RESERVED")reserved+=r.amount.micros;if(r.state==="SETTLED")spent+=r.actual!.micros;}return {spent,reserved};}
 reserve(id:string,amount:Money):Reservation{
 if(typeof id!=="string"||!id.trim())throw new Error("Missing reservation ID");
 const a=Object.freeze(money(amount.currency,amount.micros));const old=this.#entries.get(id);
 if(old){if(old.amount.currency!==a.currency||old.amount.micros!==a.micros)throw new Error("Idempotency conflict");return old;}
 const t=this.totals();if(!canReserve(this.limit,money(this.limit.currency,t.spent),money(this.limit.currency,t.reserved),a))throw new Error("Budget exceeded");
 const r=Object.freeze({id,amount:a,state:"RESERVED" as const});this.#entries.set(id,r);return r;
 }
 settle(id:string,actual:Money):Reservation{
 const r=this.#entries.get(id);if(!r)throw new Error("Unknown reservation");
 const a=Object.freeze(money(actual.currency,actual.micros));if(a.currency!==this.limit.currency)throw new Error("Currency mismatch");
 if(r.state==="SETTLED"){if(r.actual!.micros!==a.micros)throw new Error("Idempotency conflict");return r;}
 if(r.state!=="RESERVED")throw new Error("Invalid transition");
 const next=Object.freeze({...r,state:"SETTLED" as const,actual:a});this.#entries.set(id,next);return next;
 }
 release(id:string):Reservation{
 const r=this.#entries.get(id);if(!r)throw new Error("Unknown reservation");if(r.state==="RELEASED")return r;if(r.state!=="RESERVED")throw new Error("Invalid transition");
 const next=Object.freeze({...r,state:"RELEASED" as const});this.#entries.set(id,next);return next;
 }
}
