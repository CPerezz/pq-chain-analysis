---
id: diamond-0ec977d1-key-reward
format: 2
title: Sarcophagus pays half an archaeologist's bond to whoever proves its key leaked
status: confirmed
severity: MEDIUM
justification: A quantum computer can derive an archaeologist's key from its public key; the owner can replace the facet.
category: quantum-exposure
pattern: PQ-36
study:
as_of: 2026-12-08
block: 26588900
contract:
  address: "0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab"
  name: "Diamond"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'yes'
  admin: "0xae9b102741a1b60c221e39cd9526ab38c9865ab3"
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Replace the accusal facet with a leak proof a quantum computer cannot make, before anyone creates a new sarcophagus.
evidence_level: source
checks:
- id: accuse-facet
  call: '0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xebad22f8'
  is: '0x0Bbd247cfd96379295d612932284E29f9e85ae6B'
  says: the diamond routes accuse to the ThirdPartyFacet
  for:
  - what
  - evidence-1
- id: accuse-window
  source: '0x0bbd247cfd96379295d612932284e29f9e85ae6b'
  file: contracts/facets/ThirdPartyFacet.sol
  line: 201
  has: 'if (block.timestamp > sarcophagus.resurrectionTime) {'
  says: an accusal is accepted only before the resurrection time
  for:
  - what
  - notes
- id: accusal-recover
  source: '0x0bbd247cfd96379295d612932284e29f9e85ae6b'
  file: contracts/libraries/LibUtils.sol
  line: 91
  has: 'address signingAddress = ecrecover(messageHash, signature.v, signature.r, signature.s);'
  says: the accusal is a signature by the leaked key, recovered with ECDSA
  for:
  - what
  - evidence-1
  - notes
- id: accusal-pubkey
  source: '0x0bbd247cfd96379295d612932284e29f9e85ae6b'
  file: contracts/libraries/LibUtils.sol
  line: 95
  has: 'uint256(keccak256(truncatedPublicKey)) &'
  says: the signer must be the address of the public key the caller names
  for:
  - what
  - evidence-1
  - notes
- id: accusal-pays
  source: '0x0bbd247cfd96379295d612932284e29f9e85ae6b'
  file: contracts/facets/ThirdPartyFacet.sol
  line: 349
  has: 's.sarcoToken.transfer(paymentAddress, halfTotalCursedBond);'
  says: half the slashed bonds go to the payment address named in the signed message
  for:
  - what
  - evidence-2
  - justification
- id: pubkey-stored
  source: '0xcfcdeb381a5e66bcd0c9c7b6dc516495c6a1da9f'
  file: contracts/facets/EmbalmerFacet.sol
  line: 287
  has: 's.publicKeyToArchaeologistAddress['
  says: creating a sarcophagus stores each archaeologist's public key on chain
  for:
  - what
  - justification
- id: sarco-held
  call: '0x7697b462a7c4ff5f8b55bdbc2f4076c2af9cf51a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab'
  is: '34804969512580037311752'
  says: the diamond holds 34,805 SARCO of bonds and fees
  for:
  - what
  - whose
- id: cut-facet
  call: '0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1f931c1c'
  is: '0x429dbdE7913c0Ed51E4B21163760B92eE66Ff5f5'
  says: diamondCut is installed, so the owner can replace facets
  for:
  - upgradeable
  - justification
  - action
- id: owner-live
  nonce: '0xae9b102741a1b60c221e39cd9526ab38c9865ab3'
  min: 81
  says: the owner is an account that has sent 81 transactions
  for:
  - justification
  - action
- id: protocol-fees
  call: '0x0ec977d1863eb919a2ecd65d17cc3f2cfdace3ab'
  fn: getTotalProtocolFees()(uint256)
  is: '160567535323373728516'
  says: 160.57 SARCO of the balance are protocol fees
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257ad, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: accuse (ThirdPartyFacet.sol:186) checks an ecrecover signature by the named public key over sarcoId and paymentAddress, then sends half the cursed bond to paymentAddress (line 349)"
  claims: "166a3b8f2bdcbf910de53413b3f5132340fdd4466f70ffc655b32e20a5d75862"
related: []
---

## What happens

Sarcophagus keeps each archaeologist's public key on chain. Before a sarcophagus's resurrection time, anyone who signs with an archaeologist's key gets half of that archaeologist's slashed bond. A quantum computer can derive the key from the public key and collect.

## Evidence

- [accuse](https://etherscan.io/address/0x0bbd247cfd96379295d612932284e29f9e85ae6b#code) accepts a signature by the key behind a public key the caller names, recovered with ECDSA.
- It then [pays half the slashed bonds](https://etherscan.io/address/0x0bbd247cfd96379295d612932284e29f9e85ae6b#code) to the payment address in that signed message.

## Reviewer notes

### Mechanism

The diamond routes accuse (0xebad22f8) to ThirdPartyFacet 0x0bbd…ae6b. accuse (line 186) requires the current time to be before the sarcophagus's resurrection time (line 201). For each public key it checks a signature over the sarcoId and payment address with LibUtils.verifyAccusalSignature: ecrecover (line 91) must return the address of the named public key (line 95). It slashes the accused archaeologists' cursed bonds and sends half to the payment address (line 349). createSarcophagus stores each archaeologist's public key (EmbalmerFacet line 287), so the public point is on chain from the moment the sarcophagus exists. The design pays whoever learns a leaked key; a quantum computer learns every key from its public point, accuses before the resurrection time, takes half the bonds and marks the sarcophagus compromised. The same key also decrypts the archaeologist's share of the sealed secret early, which is a separate question.

### Checks

- Header facts at block 26,588,900; the diamond's facets read with facetAddresses().
- Ruled out: an open accusal today. The 31 sarcophagi created by createSarcophagus (XATU transactions, blocks 17,594,882 to 20,471,334) all have resurrection times before the block or are buried (getSarcophagus at the block), so accuse reverts for each. The path is dormant, not closed: createSarcophagus is still in the diamond, and a new sarcophagus opens it again.
- Ruled out: PQ-4 and PQ-1. The key does not authorise its holder's act; showing it is what is paid, to whoever shows it.
- Activity: the last successful call was at block 20,755,192 (XATU); none since.
- Whose (CPerezz:01a257ad, at block 26,588,900): over the 45 archaeologists of getArchaeologistProfileAddresses(),
  getFreeBond sums to 26,059 SARCO, getCursedBond to 1,824 and getRewards (fees paid by embalmers, not yet claimed)
  to 4,938; getTotalProtocolFees is 161. That is 32,981 of the 34,805 held, mostly the archaeologists' own bonds,
  with the team's fees and embalmers' payments: `whose: mixed`. The other 1,824 is not attributed by these getters.
- SARCO has no on-chain price in tools/tokens.json, so value.usd is 0.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588900.
- 2026-12-09: CPerezz:01a257ad (task #674) answered the open question by reading the archaeologists' bonds,
  rewards and the protocol fees; confirmed (rating unchanged, MEDIUM: the fix is a facet replacement by the owner).
