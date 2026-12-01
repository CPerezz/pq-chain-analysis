# Sent back by the final reader

Second refuter round: a partner signature does not credit the partner; the partner's stored weight raises the staker's reward rate, and the stake records no partner, so a partner moving to real code costs stakers that bonus. A stake without the signature gets a lower rate, so it is not PQ-19: file it as PQ-17 under rotate-signer-before-migrating, since the live owner can register a new partner key through 0xe0fdb1c0 (the action says so). The staked asset is the ERC-20 AVINOC (18 decimals), not an NFT. Resubmit until ACCEPTED.

# The refuter's objections

- what-1/what-2/title/justification: a partner signature does not credit the partner. Its stored weight (1e18) raises the staker's reward rate (0x1355, 0x21dc-0x2225), and no partner is stored in the stake. A migrated partner costs stakers that bonus
- pattern: not PQ-19. The unsigned stake gets a lower rate; this is PQ-17 with a live owner who can register a new partner key (0xe0fdb1c0), and the action should say so
- what-1: the staked asset is the ERC-20 AVINOC token (decimals 18), not 'this NFT'

# Parts the refuter says do not hold

- what-1: a stake needs no signature (empty array jumps to 0x1397), but a valid partner signature (signed over the staker's address, 0x1176) adds the partner's stored weight (map slot 15, field +1, 1e18 for the seen partner) to a sum (0x1355) that sets the staker's rate: years.field1 + sum*years.field2/1e18 (0x21dc-0x2225). No partner address goes into the stake record. The partner is not credited; the staker gets a better rate. The staked asset is the ERC-20 AVINOC (decimals 18), not 'this NFT'
- what-2: staking still works, but a partner moving to code stops stakers getting its bonus rate; that is lost to the stakers, not 'credit' to the partner
- title: not 'referral credit': the partner's weight raises the staker's rate
- justification: 'only credits a partner' is wrong, see what-1
- pattern: PQ-19 needs the same act by a direct call; a stake without a partner signature gets a lower rate, and the partner cannot give the bonus by a direct call. The partner key is stored and owner-replaceable (0xe0fdb1c0, live owner): PQ-17
- action: left empty; the owner can register a new partner key before the partner migrates
