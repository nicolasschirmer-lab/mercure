import {Component,computed,signal,provideZonelessChangeDetection} from '@angular/core';
import {bootstrapApplication} from '@angular/platform-browser';
import {money,canReserve} from '../../../src/cost';
@Component({selector:'app-root',standalone:true,template:`
<main><h1>MERCURE</h1><p>FinOps — simulation locale, sans dépense réelle</p>
<label>Budget (€)<input type="text" inputmode="decimal" [value]="budget()" (input)="budget.set($any($event.target).value)"></label>
<label>Consommé (€)<input type="text" inputmode="decimal" [value]="spent()" (input)="spent.set($any($event.target).value)"></label>
<label>Réservé (€)<input type="text" inputmode="decimal" [value]="reserved()" (input)="reserved.set($any($event.target).value)"></label>
<label>Demande (€)<input type="text" inputmode="decimal" [value]="request()" (input)="request.set($any($event.target).value)"></label>
<p role="status">{{result()}}</p></main>`,styles:[`main{max-width:38rem;margin:2rem auto;padding:1rem;font:1rem system-ui}label{display:block;margin:1rem 0}input{display:block;width:100%;box-sizing:border-box;padding:.6rem;font:inherit}p[role=status]{border:1px solid;padding:1rem;border-radius:.5rem}`]})
class App {
 budget=signal('100');spent=signal('40');reserved=signal('30');request=signal('35');
 result=computed(()=>{try{const parse=(s:string)=>{if(!/^\d{1,20}(?:[.,]\d{1,6})?$/.test(s)||s.trim()!==s)throw Error();const [a,b='']=s.replace(',','.').split('.');return money('EUR',BigInt(a)*1000000n+BigInt(b.padEnd(6,'0')));};return canReserve(parse(this.budget()),parse(this.spent()),parse(this.reserved()),parse(this.request()))?'Dépense autorisable (simulation)':'Dépense refusée : plafond dépassé';}catch{return 'Montant invalide';}});
}
bootstrapApplication(App,{providers:[provideZonelessChangeDetection()]});
