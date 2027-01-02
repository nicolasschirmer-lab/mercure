import {test} from "node:test";
import assert from "node:assert/strict";
import {BudgetLedger} from "../src/reservation.ts";
import {money} from "../src/cost.ts";
const m=(n:bigint)=>money("EUR",n);
test("reservation and idempotence",()=>{const l=new BudgetLedger(m(100n));l.reserve("a",m(70n));l.reserve("a",m(70n));assert.deepEqual(l.totals(),{spent:0n,reserved:70n});assert.throws(()=>l.reserve("a",m(71n)));assert.throws(()=>l.reserve("b",m(31n)));});
test("release restores budget",()=>{const l=new BudgetLedger(m(100n));l.reserve("a",m(100n));l.release("a");l.release("a");l.reserve("b",m(100n));assert.equal(l.totals().reserved,100n);});
test("actual overspend recorded and blocks future reservations",()=>{const l=new BudgetLedger(m(100n));l.reserve("a",m(90n));l.settle("a",m(110n));l.settle("a",m(110n));assert.equal(l.totals().spent,110n);assert.throws(()=>l.reserve("b",m(1n)));assert.throws(()=>l.release("a"));});
