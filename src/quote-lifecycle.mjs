// Pure policy only: trusted persistence must supply the facts atomically.
export function canTransitionQuote(from, to, facts = {}) {
  if (!facts || typeof facts !== 'object') return false;
  if (from === 'DRAFT') return to === 'OFFERED' && facts.termsValid === true;
  if (from !== 'OFFERED') return false;
  if (to === 'ACCEPTED') return facts.actorAuthorized === true &&
    facts.currentVersion === true && facts.unexpired === true &&
    facts.termsMatch === true;
  if (to === 'REJECTED') return facts.actorAuthorized === true && facts.currentVersion === true;
  if (to === 'EXPIRED') return facts.expired === true;
  if (to === 'SUPERSEDED') return facts.replacementAuthorized === true;
  return false;
}
