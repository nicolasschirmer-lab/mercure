import {test,expect} from '@playwright/test';
test.beforeEach(async ({page})=>{await page.goto('/');});
test('refuse une demande dépassant le plafond',async ({page})=>{await expect(page.getByRole('status')).toHaveText('Dépense refusée : plafond dépassé');});
test('autorise une demande inférieure au disponible',async ({page})=>{await page.getByLabel('Demande (€)').fill('20');await expect(page.getByRole('status')).toHaveText('Dépense autorisable (simulation)');});
test('autorise exactement le plafond',async ({page})=>{await page.getByLabel('Demande (€)').fill('30');await expect(page.getByRole('status')).toHaveText('Dépense autorisable (simulation)');});
test('rejette un montant invalide',async ({page})=>{await page.getByLabel('Demande (€)').fill('-1');await expect(page.getByRole('status')).toHaveText('Montant invalide');});
