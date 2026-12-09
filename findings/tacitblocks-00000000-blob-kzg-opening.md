---
id: tacitblocks-00000000-blob-kzg-opening
format: 2
title: "Tacit's blocks can land with blob data a quantum computer opened falsely"
status: confirmed
severity: MEDIUM
justification: False blob openings can withhold note data; removing this path requires holders to migrate to a successor.
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x00000000000a9147ffd8d41d152d730ca5f84e6c"
  name: "TacitBlocks"
  project:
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
  txs_90d: 4076
  last: 2026-12-08
impact: funds-locked
action: Remove the blob path, or require calldata lists, in a successor before relying on blobs; the contract cannot change.
evidence_level: source
checks:
- id: proof
  source: "0x00000000000a9147ffd8d41d152d730ca5f84e6c"
  file: TacitBlocks.sol
  line: 587
  has: "VERIFIER.verifyProof(BLOCK_VKEY, publicValues, proof);"
  says: land accepts a block only with an SP1 proof of the block program
  for: [what]
- id: calldata-path
  source: "0x00000000000a9147ffd8d41d152d730ca5f84e6c"
  file: TacitBlocks.sol
  line: 602
  has: "_checkOutputs(lists.leaves, lists.memos, w[4]);"
  says: a block may publish its notes, nullifiers and claims in calldata, checked against the proof
  for: [justification, notes, evidence-2]
- id: blob-path
  source: "0x00000000000a9147ffd8d41d152d730ca5f84e6c"
  file: TacitBlocks.sol
  line: 608
  has: "_checkBlobs(lists.blobs, w[15]);"
  says: or it may publish them in blobs, checked only through openings of the blobs
  for: [what, evidence-1]
- id: opening
  source: "0x00000000000a9147ffd8d41d152d730ca5f84e6c"
  file: TacitBlocks.sol
  line: 753
  has: "POINT_EVALUATION.staticcall(abi.encodePacked(vh, o[48:80], o[80:112], o[0:48], o[112:160]));"
  says: each blob is tied to the proof by a KZG opening at the point the program chose
  for: [what, evidence-1]
- id: opening-binds
  source: "0x00000000000a9147ffd8d41d152d730ca5f84e6c"
  file: TacitBlocks.sol
  line: 764
  has: "if (sha256(items) != want) revert BadList(8);"
  says: the openings must hash to the word the proof commits, so a false opening is all a withheld list needs
  for: [what, notes]
- id: rebuild
  source: "0x00000000000a9147ffd8d41d152d730ca5f84e6c"
  file: TacitBlocks.sol
  line: 88
  has: "Anyone can rebuild the chain's state from these lists alone"
  says: holders rebuild the note tree from the published lists, which a withheld list breaks
  for: [what, notes]
- id: exits
  source: "0x00000000000a9147ffd8d41d152d730ca5f84e6c"
  file: TacitBlocks.sol
  line: 643
  has: "owed[address(uint160(to))] += out * UNIT;"
  says: a landed block's exits credit TAC to their addresses
  for: [notes]
- id: immutable
  source: "0x00000000000a9147ffd8d41d152d730ca5f84e6c"
  file: TacitBlocks.sol
  line: 163
  has: "ISP1BlockVerifier public immutable VERIFIER;"
  says: the verifier and the rest of the configuration are immutable
  for: [action, notes]
- id: no-proxy
  storage: "0x00000000000a9147ffd8d41d152d730ca5f84e6c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: no EIP-1967 implementation slot; the contract is not a proxy
  for: [action]
- id: height
  call: "0x00000000000a9147ffd8d41d152d730ca5f84e6c"
  fn: height()(uint64)
  is: 2508
  says: 2,508 blocks have landed
  for: [evidence-2]
- id: land-tx
  tx: "0x943580c0fac9aa86ee71554b26c67f061b610876da0e9c8c20388c0a3e8cf017"
  to: "0x00000000000a9147ffd8d41d152d730ca5f84e6c"
  ok: true
  says: a block landed by an ordinary type-2 transaction, without blobs
  for: [evidence-2]
- id: held
  call: "0xa1313eb9f3a445606d9583bcac3ebeb56a858279"
  fn: balanceOf(address)(uint256)
  args: ["0x00000000000a9147ffd8d41d152d730ca5f84e6c"]
  is: 660604594256650000000000
  says: the contract holds 660,604.59 TAC for the chain's notes
  for: [whose, evidence-3, notes]
- id: in-chain
  call: "0x00000000000a9147ffd8d41d152d730ca5f84e6c"
  fn: inChain()(uint256)
  is: 66060459425665
  says: all of it is the notes' worth, in units of 10^-8 TAC
  for: [whose, evidence-3]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b01a-70da-93c6-bf0cbb4c2557, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: TacitBlocks.sol:599-608 and 744-765 bind blob lists through KZG openings; calldata cannot disable that path, and exits require proven state while missing lists prevent note reconstruction."
  claims: "8a077eca088e4cabdcffb345aa3f745a3672a9dbab40bba5255a4c70424fa2a3"
related: []
---

## What happens

Tacit lands proven blocks of a private chain and holds the TAC behind its notes. A block may publish its notes in
blobs, tied to the proof only by KZG openings. A quantum computer with the setup's trapdoor lands a block whose blobs
lack its notes, so holders cannot rebuild their notes to spend them.

## Evidence

- In the [verified source](https://etherscan.io/address/0x00000000000a9147ffd8d41d152d730ca5f84e6c#code), `land`
  checks a block's lists in blobs only through point-evaluation openings tied to the proof.
- Lists may also travel in calldata, as they do in this [landed block](https://etherscan.io/tx/0x943580c0fac9aa86ee71554b26c67f061b610876da0e9c8c20388c0a3e8cf017),
  sent without blobs.
- The [contract](https://etherscan.io/address/0x00000000000a9147ffd8d41d152d730ca5f84e6c) holds 660,604 TAC for the
  chain's notes.

## Reviewer notes

### Mechanism

`land` (TacitBlocks.sol 579-676) verifies an SP1 proof of the block program (587), then checks the published lists:
in calldata against hashes the proof commits (`_checkOutputs`, 602, when word 15 is zero), or, when word 15 is set,
in the transaction's blobs through `_checkBlobs` (608, 744-765), which opens each blob with the point-evaluation
precompile (753) at the point the program chose and compares the openings' hash with word 15 (764). With the KZG
setup's trapdoor, a lander opens blobs that do not hold the notes, nullifiers and memos to the values the proof
expects. The proof still binds every state transition, so nothing is minted or taken, but the published data no
longer lets holders rebuild the note tree (88), and notes they cannot find stay unspendable: funds locked. The
current turn's leader lands first; after WINDOW (600 s) without a block, anyone may. All configuration is immutable
and the contract is no proxy; the fix is a successor that drops the blob path, which holders migrate to. The calldata
branch does not let holders prevent another lander from choosing blobs. The migration remedy is MEDIUM.

### Checks

- Block 26,588,000: height 2,508; the cited landing uses calldata without blobs; 660,604.59 TAC held,
  `inChain` equal to it; implementation slot empty. No universal claim about earlier landings is established.
- The SP1 verifier (0xb69f…f4e2) is a pairing-based proof under its own pattern; not this card.
- Header facts from the scaffold; activity counts calls in XATU's traces of the 90 days to the block.

### History

- 2026-12-09: filed from issue #310 (KZG openings outside OP Stack, Arbitrum and Kailua) by parithosh:01a257ba-645f.
- 2026-12-09: LOW to MEDIUM by the lead's ruling on #452: steps 2 and 3 require migration to a successor; calldata cannot exclude malicious blob landings.
