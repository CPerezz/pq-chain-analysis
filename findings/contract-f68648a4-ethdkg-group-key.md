---
id: contract-f68648a4-ethdkg-group-key
format: 2
title: AliceNet DKG sets a BN254 group key a quantum computer could recover
status: confirmed
severity: LOW
justification: "No deployed accusation contract can slash via a forged snapshot; no Deposit/BridgePool releases value either."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf68648a429eee50b8bab2c509d3d97d5e19d4f38"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf68648a429eee50b8bab2c509d3d97d5e19d4f38#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: liveness
action: "Upgrade through the factory to a post-quantum attestation before deploying an accusation, Deposit or BridgePool contract."
evidence_level: source
checks:
- id: impl
  call: "0xf68648a429eee50b8bab2c509d3d97d5e19d4f38"
  fn: "getImplementationAddress()(address)"
  is: "0x09acd097400653bfcda265753953ca04ab92c0a6"
  says: the AliceNet ETHDKG proxy runs the verified ETHDKG
  for: [what, notes]
- id: mpk
  call: "0xf68648a429eee50b8bab2c509d3d97d5e19d4f38"
  fn: "isMasterPublicKeySet()(bool)"
  is: true
  says: a master public key is set
  for: [what]
- id: submit-mpk
  source: "0x09acd097400653bfcda265753953ca04ab92c0a6"
  file: ETHDKG.sol
  line: 178
  has: "function submitMasterPublicKey(uint256[4] memory masterPublicKey_) public {"
  says: validators install the group master public key
  for: [what, evidence-1]
- id: snapshots-consumer
  call: "0x4c6ecbc98e16a641ef6ac6e6f3e932bb359f19a1"
  fn: "getMetamorphicContractAddress(bytes32,address)(address)"
  args: ["0x455448444b470000000000000000000000000000000000000000000000000000", "0x758a3b3d8958d3794f2def31e943cdc449bb2fb9"]
  is: "0xf68648a429eee50b8bab2c509d3d97d5e19d4f38"
  says: "the AliceNet Snapshots proxy of this same factory resolves this address as its own ETHDKG, the only place its master key is checked"
  for: [what, justification]
- id: factory-owner
  call: "0x758a3b3d8958d3794f2def31e943cdc449bb2fb9"
  fn: "owner()(address)"
  is: "0x7e3c0653c0581695e08f0860a943f22e64a8f7c2"
  says: "the AliceNet factory that can upgrade this proxy is owned by a single plain address"
  for: [action, notes]
- id: deposit-lookup
  call: "0x758a3b3d8958d3794f2def31e943cdc449bb2fb9"
  fn: "lookup(bytes32)(address)"
  args: ["0x4465706f73697400000000000000000000000000000000000000000000000000"]
  is: "0x5b43c6f9781c1af4e1e0af31f7c7c7dd7c8917e0"
  says: "a Deposit contract address is reserved in the factory's registry"
  for: [what, notes]
- id: deposit-code
  code: "0x5b43c6f9781c1af4e1e0af31f7c7c7dd7c8917e0"
  is: empty
  says: "but no Deposit contract is actually deployed there"
  for: [what, justification]
- id: bridgepool-lookup
  call: "0x758a3b3d8958d3794f2def31e943cdc449bb2fb9"
  fn: "lookup(bytes32)(address)"
  args: ["0x427269646765506f6f6c00000000000000000000000000000000000000000000"]
  is: "0x4bfc790c7811def615f7c99e265f13b293625f03"
  says: "a BridgePool contract address is likewise reserved"
  for: [what, notes]
- id: bridgepool-code
  code: "0x4bfc790c7811def615f7c99e265f13b293625f03"
  is: empty
  says: "but holds no code either"
  for: [what, justification]
- id: accusation1-lookup
  call: "0x758a3b3d8958d3794f2def31e943cdc449bb2fb9"
  fn: "lookup(bytes32)(address)"
  args: ["0x92a73f2b6573522d63c8fc84b5d8e5d615fbb685c1b3d7fad2155fe227daf848"]
  is: "0x56a29953eddadf6bb48ff3bf65e31f83908325c2"
  says: "an InvalidTxConsumptionAccusation address is likewise reserved"
  for: [what, notes]
- id: accusation1-code
  code: "0x56a29953eddadf6bb48ff3bf65e31f83908325c2"
  is: empty
  says: "but no InvalidTxConsumptionAccusation contract is deployed there"
  for: [what, justification]
- id: accusation2-lookup
  call: "0x758a3b3d8958d3794f2def31e943cdc449bb2fb9"
  fn: "lookup(bytes32)(address)"
  args: ["0xcfdffd500b4a956e03976b2afd69712237ffa06e35093df1e05e533688959fdc"]
  is: "0x8b25798b8643d2fc02fa6955fd836f56a25851f6"
  says: "a MultipleProposalAccusation address is likewise reserved"
  for: [what, notes]
- id: accusation2-code
  code: "0x8b25798b8643d2fc02fa6955fd836f56a25851f6"
  is: empty
  says: "but no MultipleProposalAccusation contract is deployed there either"
  for: [what, justification]
- id: slash-gate
  call: "0x158dd26378f52448419b16a46ba60add84d660f5"
  fn: "majorSlash(address,address)()"
  args: ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002"]
  from: "0x0000000000000000000000000000000000000000"
  reverts_with: "0x8a52a0620000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f68648a429eee50b8bab2c509d3d97d5e19d4f38"
  says: "ValidatorPool's majorSlash, which would redistribute a validator's stake, is gated to this ETHDKG address, not any accusation contract"
  for: [what, justification]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Master key set (isMasterPublicKeySet true); Snapshots 0x4c6ecbc9 resolves this ETHDKG as its key source; reserved Deposit, BridgePool and accusation addresses hold no code"
  claims: "bda97d845bd6ca00a256a165906fd7f396b92de95cc2bf227fee6133dffa44f7"
related: []
---

## What happens

AliceNet's ETHDKG runs a distributed key generation among its validators and stores the group's BN254 master public
key, which AliceNet's snapshots are then signed with. A quantum computer recovers the group secret from that public
key and signs any snapshot.

## Evidence

- The [ETHDKG proxy](https://etherscan.io/address/0xf68648a429eee50b8bab2c509d3d97d5e19d4f38) runs the verified [ETHDKG](https://etherscan.io/address/0x09acd097400653bfcda265753953ca04ab92c0a6#code), whose submitMasterPublicKey installs the group key; a key is set at the block.

## Reviewer notes

### Mechanism

ETHDKG delegates its phases and accusations to logic proxies (the census rows 0xa923...b6ff and 0x0410...2101) and
checks shares with BN254 pairings and DLEQ proofs; the master key verifies AliceNet snapshots (BN256 BLS) at this
same factory's Snapshots proxy (0x4c6ecbc9), the only consumer of this key. That Snapshots proxy's own factory
(0x758a3b3d) reserves addresses for a Deposit, a BridgePool, an InvalidTxConsumptionAccusation and a
MultipleProposalAccusation contract, but none of the four is deployed (each holds no code): nothing on chain reads
a snapshot signed with this key to release or move value, and ValidatorPool's majorSlash (the one function that
would slash a validator's stake) is gated to this very ETHDKG address alone, not to either accusation contract.
14 delegatecalls in 2022; none since block 16,143,795.

### Checks

- Block 26,588,000: the source lines and calls above; the scaffold's header facts.
- The Snapshots proxy's own public getMetamorphicContractAddress(salt, factory) resolves this exact address as its
  ETHDKG, confirming it is the key's one consumer. The factory's lookup(bytes32) resolves Deposit, BridgePool and
  both accusation addresses; all four hold no code at this block. majorSlash was eth_call-simulated from an
  arbitrary sender to capture the address it reverts with.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: checked for #666 by CPerezz:01a257f1; rated LOW (step: the impact a CRQC holder would have, AGENTS.md
  "Severity" step 1). Settled the open question: this key's only consumer is the Snapshots proxy of the same
  factory, whose factory registers no deployed Deposit, BridgePool or either accusation contract, and whose
  ValidatorPool.majorSlash is gated to this ETHDKG address alone; nothing can be taken or locked through a forged
  snapshot signed with this key today.
