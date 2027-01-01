import {test} from "node:test";
import assert from "node:assert/strict";
import {money,usageCost,canReserve,MAX_AMOUNT} from "../src/cost.ts";
test("exact unit cost",()=>assert.deepEqual(usageCost(3n,money("EUR",123456n)),money("EUR",370368n)));
test("reject invalid quantities and overflow",()=>{assert.throws(()=>usageCost(0n,money("EUR",1n)));assert.throws(()=>usageCost(2n,money("EUR",MAX_AMOUNT)));});
test("budget boundary",()=>{const m=(n:bigint)=>money("EUR",n);assert.equal(canReserve(m(100n),m(40n),m(30n),m(30n)),true);assert.equal(canReserve(m(100n),m(40n),m(30n),m(31n)),false);});
test("currency mismatch fails closed",()=>assert.throws(()=>canReserve(money("EUR",10n),money("USD",0n),money("EUR",0n),money("EUR",1n))));
test("reject malformed money",()=>{assert.throws(()=>money("eur",1n));assert.throws(()=>money("EUR",-1n));});
