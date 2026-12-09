---
id: tacitblocks-00000000-sp1-proof
format: 2
title: 'Tacit blocks land on quantum-forgeable SP1 proofs and pay out its TAC'
status: candidate
severity: HIGH
justification: 'A forged block proof pays out all its TAC; the verifier is immutable, so only holders leaving protect it.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x00000000000a9147ffd8d41d152d730ca5f84e6c"
  name: "TacitBlocks"
  project: tacit
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00000000000a9147ffd8d41d152d730ca5f84e6c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Deploy a successor whose block proofs a post-quantum verifier checks, and ask holders to exit their notes to it.'
evidence_level: source
checks:
- id: verify
  source: '0x00000000000a9147ffd8d41d152d730ca5f84e6c'
  file: TacitBlocks.sol
  line: 587
  has: 'VERIFIER.verifyProof(BLOCK_VKEY, publicValues, proof);'
  says: land accepts a block only with an SP1 proof of the block program
  for:
  - what
  - evidence-1
  - justification
- id: exits
  source: '0x00000000000a9147ffd8d41d152d730ca5f84e6c'
  file: TacitBlocks.sol
  line: 643
  has: 'owed[address(uint160(to))] += out * UNIT;'
  says: a landed block's exits credit TAC to their addresses
  for:
  - what
  - evidence-1
- id: withdraw
  source: '0x00000000000a9147ffd8d41d152d730ca5f84e6c'
  file: TacitBlocks.sol
  line: 705
  has: '_call(abi.encodeWithSelector(0xa9059cbb, to, amount));'
  says: withdraw transfers the credited TAC
  for:
  - what
  - notes
- id: immutable
  source: '0x00000000000a9147ffd8d41d152d730ca5f84e6c'
  file: TacitBlocks.sol
  line: 163
  has: 'ISP1BlockVerifier public immutable VERIFIER;'
  says: the verifier's address is fixed at deployment
  for:
  - justification
  - action
  - notes
- id: verifier
  call: '0x00000000000a9147ffd8d41d152d730ca5f84e6c'
  fn: VERIFIER()(address)
  is: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  says: the verifier is SP1's v6.1.0 Groth16 verifier, called directly
  for:
  - what
  - evidence-2
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: '30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47'
  says: the verifier's code embeds BN254's base field modulus
  for:
  - what
  - evidence-2
- id: no-proxy
  storage: '0x00000000000a9147ffd8d41d152d730ca5f84e6c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: no EIP-1967 implementation slot; the contract is not a proxy
  for:
  - justification
- id: held
  call: '0xa1313eb9f3a445606d9583bcac3ebeb56a858279'
  fn: balanceOf(address)(uint256)
  args: ['0x00000000000a9147ffd8d41d152d730ca5f84e6c']
  is: 660604594256650000000000
  says: the contract holds 660,604.59 TAC
  for:
  - evidence-3
  - notes
- id: in-chain
  call: '0x00000000000a9147ffd8d41d152d730ca5f84e6c'
  fn: inChain()(uint256)
  is: 66060459425665
  says: all of it is the notes' worth, in units of 10^-8 TAC
  for:
  - whose
  - evidence-3
- id: team
  source: '0x00000000000a9147ffd8d41d152d730ca5f84e6c'
  file: TacitBlocks.sol
  line: 54
  has: 'Lands Tacit blocks on Ethereum and holds the TAC their notes are worth.'
  says: the source names Tacit
  for:
  - notes
- id: anyone-lands
  source: '0x00000000000a9147ffd8d41d152d730ca5f84e6c'
  file: TacitBlocks.sol
  line: 581
  has: 'anyone may then land a block that reaches it'
  says: once a queued entry waits past FORCE_DELAY + WINDOW, anyone may land a block
  for:
  - justification
  - notes
- id: public-state
  source: '0x00000000000a9147ffd8d41d152d730ca5f84e6c'
  file: TacitBlocks.sol
  line: 88
  has: 'Anyone can rebuild the chain''s state from these lists alone.'
  says: the chain's state is public, so anyone can prove the next block
  for:
  - justification
  - notes
- id: force
  source: '0x00000000000a9147ffd8d41d152d730ca5f84e6c'
  file: TacitBlocks.sol
  line: 532
  has: 'function force(bytes calldata payload) external nonReentrant {'
  says: a holder posts its own spend to the queue
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-checked after the #364 second-reading follow-ups: every check re-read passes; the exit claim is now a question, and the added authority facts are each backed by a call or source check."
  claims: "aa68650f9d1c369db55fbe02d2f350309d9029d23a5808ae6e32e00a5e53c4c1"
- who: "skylenet:T-01a25ad7-b947-72e8-b301-3725f781c131, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable SP1 verification gates land's exit credits and withdraw pays them; pinned holdings match inChain, and the verifier's VERSION() returns v6.1.0."
  claims: "75d87c479b7290906f43927448f89c38bd66ae41625b0490b35cb0d3cfdf12ca"
related: []
---

## What happens

This contract lands the blocks of Tacit's private chain and holds the TAC its notes are worth. It accepts a block that SP1's Groth16 verifier, fixed in its code, accepts, and pays the exits the block names. Groth16 runs on BN254, so a quantum computer can forge a block that pays out all the TAC.

## Evidence

- [land](https://etherscan.io/address/0x00000000000a9147ffd8d41d152d730ca5f84e6c#code) verifies the block proof with the immutable verifier, then credits each exit, which withdraw pays in TAC.
- The verifier is SP1's [v6.1.0 Groth16 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code), called directly; its code embeds BN254's field modulus.
- The [contract](https://etherscan.io/address/0x00000000000a9147ffd8d41d152d730ca5f84e6c) holds 660,604 TAC, all of it the notes' worth.

## Reviewer notes

### Mechanism

land (TacitBlocks.sol 579-676) calls VERIFIER.verifyProof(BLOCK_VKEY, publicValues, proof) (587), checks the block follows the state, time and queue the contract keeps, then credits each exit to owed (643); withdraw (701-707) transfers the owed TAC. VERIFIER is an immutable (163) and VERIFIER() returns 0xb69f2584, the v6.1.0 verifier; the deploy comment (320) says it is never an upgradeable gateway, so the gateway owner cannot freeze its route. The contract is no proxy and all configuration is immutable. A forged proof for a block whose exits name the attacker drains the TAC. The fix is a successor that holders move their notes to: pooled funds whose fix needs many independent parties, HIGH. The current turn's leader lands first; after WINDOW without a block, anyone may land. A holder can post its spend with force (532), and once that entry has waited FORCE_DELAY + WINDOW anyone may land a block reaching it (580-581); the lists to rebuild the state are published (88). That does not show that every holder can prove a whole block itself, with the witness data for its exit. HIGH is provisional: if holders cannot all move, CRITICAL applies.

### Checks

- eth_getCode at block 26,588,000: 17,572 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x00000000000a9147ffd8d41d152d730ca5f84e6c: verified, name TacitBlocks
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- VERIFIER() is 0xb69f2584 (v6.1.0), which embeds BN254's modulus; implementation slot empty.
- TAC held 660,604.59, equal to inChain(); TAC is unpriced, so value.usd is 0.
- Found from XATU traces: 2,508 transactions in which it calls 0xb69f2584, blocks 25,940,000 to 26,588,000.
- Not this card: the KZG blob openings, under their own pattern (tacitblocks-00000000-blob-kzg-opening, open).
- Exit: force (line 532) queues a holder's spend; line 581 lets anyone land a block reaching an overdue entry; line 88 says the state is public.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #350; proposed HIGH.
- 2026-12-09: established that a holder can exit by forcing its spend and landing the block itself (lead's question on #364); HIGH stands.
- 2026-12-09: second reading on #364: the exit claim made a question; HIGH kept provisionally.

### Questions
- Can every holder prove a block that reaches its forced spend, and keep the witness data its exit needs? If not, CRITICAL applies.
