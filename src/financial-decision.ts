import {money,canReserve,type Money} from "./cost.ts";
export type FinancialRequest = Readonly<{id:string;projectId:string;action:string;maximum:Money|null}>;
export type SponsorApproval = Readonly<{requestId:string;projectId:string;action:string;maximum:Money;expiresAt:number}>;
export type Decision = Readonly<{status:"DENIED"|"APPROVAL_REQUIRED"|"ELIGIBLE";reason:string}>;
/** Pure preflight only. Approval must come from a trusted sponsor-authenticated store.
 * ELIGIBLE is not a reservation or permission to execute. */
export function decideFinancialRequest(request:FinancialRequest, context:{
 now:number; limit:Money; spent:Money; reserved:Money;
 approval:SponsorApproval|null; verifiedFree:boolean;
}):Decision {
 const deny=(reason:string):Decision=>({status:"DENIED",reason});
 try {
 if(!request.id?.trim()||!request.projectId?.trim()||!request.action?.trim()||!Number.isSafeInteger(context.now)||context.now<0) return deny("INVALID_REQUEST");
 if(request.maximum===null)return deny("UNKNOWN_COST");
 const amount=money(request.maximum.currency,request.maximum.micros);
 if(!canReserve(context.limit,context.spent,context.reserved,amount))return deny("BUDGET_EXCEEDED");
 if(amount.micros===0n)return context.verifiedFree===true?{status:"ELIGIBLE",reason:"VERIFIED_FREE"}:deny("UNVERIFIED_FREE");
 const a=context.approval;
 if(!a)return {status:"APPROVAL_REQUIRED",reason:"SPONSOR_REQUIRED"};
 const cap=money(a.maximum.currency,a.maximum.micros);
 if(a.requestId!==request.id||a.projectId!==request.projectId||a.action!==request.action||!Number.isSafeInteger(a.expiresAt)||a.expiresAt<=context.now||cap.currency!==amount.currency||cap.micros<amount.micros)return deny("INVALID_APPROVAL");
 return {status:"ELIGIBLE",reason:"SPONSOR_APPROVAL_MATCH"};
 }catch{return deny("INVALID_CONTEXT");}
}
