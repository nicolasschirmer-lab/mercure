import type {SponsorApproval,FinancialRequest} from "./financial-decision.ts";
export type ApprovalRecord = Readonly<SponsorApproval & {approvalId:string;sponsorId:string;approvedAt:number}>;
export type ApprovalConsumption = Readonly<{approvalId:string;request:FinancialRequest;reservationId:string;now:number}>;
/** Implementations must authenticate the sponsor outside this interface.
 * Production consumption must atomically validate scope, expiry, amount,
 * budget and single-use approval while creating a durable reservation.
 * No in-memory fallback or execution authorization is provided here. */
export interface ApprovalStore {
 readonly mode:"postgres"|"test-fixture";
 record(approval:ApprovalRecord):Promise<void>;
 find(requestId:string):Promise<ApprovalRecord|null>;
 consumeAndReserve(input:ApprovalConsumption):Promise<Readonly<{reservationId:string;approvalId:string}>>;
}
