---
id: contract-4c6ecbc9-bls-snapshot
format: 2
title: "AliceNet snapshots accept a BN254 group signature a quantum computer forges"
status: confirmed
severity: LOW
justification: "No deployed accusation contract can slash via a forged snapshot; no Deposit/BridgePool releases value either."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x4c6ecbc98e16a641ef6ac6e6f3e932bb359f19a1"
  name:
  project: alicenet
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4c6ecbc98e16a641ef6ac6e6f3e932bb359f19a1#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade through the factory to a post-quantum attestation before deploying the accusation or Deposit/BridgePool contracts reserved here."
evidence_level: source
checks:
- id: snapshot
  source: "0xaf603629dbd3b1e658ca5c9fefd7b5c5483dc8fb"
  file: "contracts/Snapshots.sol"
  line: 61
  has: "function snapshot("
  says: "validators submit snapshots here"
  for: [what, evidence-1]
- id: validators
  source: "0xaf603629dbd3b1e658ca5c9fefd7b5c5483dc8fb"
  file: "contracts/Snapshots.sol"
  line: 65
  has: "IValidatorPool(_validatorPoolAddress()).isValidator(msg.sender)"
  says: "only a validator may submit one"
  for: [what, notes]
- id: master-key
  source: "0xaf603629dbd3b1e658ca5c9fefd7b5c5483dc8fb"
  file: "contracts/Snapshots.sol"
  line: 397
  has: "getMasterPublicKeyHash()"
  says: "the signing key must be the master key the distributed key generation published"
  for: [what, evidence-1]
- id: verify
  source: "0xaf603629dbd3b1e658ca5c9fefd7b5c5483dc8fb"
  file: "contracts/Snapshots.sol"
  line: 407
  has: "CryptoLibrary.verifySignatureASM("
  says: "the group signature over the block claims must verify against that key"
  for: [what, evidence-1]
- id: pairing
  source: "0xaf603629dbd3b1e658ca5c9fefd7b5c5483dc8fb"
  file: "contracts/libraries/math/CryptoLibrary.sol"
  line: 412
  has: "let success := staticcall(gas(), 0x08, ptr, 384, ptr, 32)"
  says: "the signature check is a BN254 pairing, precompile 0x08"
  for: [what, evidence-1]
- id: store
  source: "0xaf603629dbd3b1e658ca5c9fefd7b5c5483dc8fb"
  file: "contracts/Snapshots.sol"
  line: 95
  has: "Snapshot(block.number, blockClaims)"
  says: "a verified snapshot is stored"
  for: [what, evidence-1]
- id: factory
  bytecode: "0x4c6ecbc98e16a641ef6ac6e6f3e932bb359f19a1"
  has: "758a3b3d8958d3794f2def31e943cdc449bb2fb9"
  says: "the proxy's code holds the AliceNet factory's address"
  for: [evidence-2, justification, action]
- id: upgrade-gate
  bytecode: "0x4c6ecbc98e16a641ef6ac6e6f3e932bb359f19a1"
  has: "ca11c0de"
  says: "and the upgrade call the proxy accepts only from that factory"
  for: [evidence-2, justification, action]
- id: team
  source: "0xaf603629dbd3b1e658ca5c9fefd7b5c5483dc8fb"
  file: "contracts/Snapshots.sol"
  line: 259
  has: "function getAliceNetHeightFromSnapshot("
  says: "the source names AliceNet"
  for: [notes, project]
- id: impl
  call: "0x4c6ecbc98e16a641ef6ac6e6f3e932bb359f19a1"
  fn: "getImplementationAddress()(address)"
  is: "0xaf603629dbd3b1e658ca5c9fefd7b5c5483dc8fb"
  says: "the proxy's implementation getter returns this implementation"
  for: [evidence-1, evidence-2]
- id: taken
  logs: "0x4c6ecbc98e16a641ef6ac6e6f3e932bb359f19a1"
  topic: "0x709e2f13a448a6bdef51a1fcadf45303dee0b6bff5bdf628829f401b019b7e9b"
  from: 16143700
  to: 16143800
  min: 1
  says: "snapshots were taken here"
  for: [notes]
- id: factory-owner
  call: "0x758a3b3d8958d3794f2def31e943cdc449bb2fb9"
  fn: "owner()(address)"
  is: "0x7e3c0653c0581695e08f0860a943f22e64a8f7c2"
  says: "the AliceNet factory that can upgrade this proxy is owned by a single plain address"
  for: [justification, action, notes]
- id: owner-code
  code: "0x7e3c0653c0581695e08f0860a943f22e64a8f7c2"
  is: empty
  says: "the factory owner is a plain ECDSA-keyed address, not a multisig"
  for: [notes]
- id: owner-nonce
  nonce: "0x7e3c0653c0581695e08f0860a943f22e64a8f7c2"
  min: 1
  is: 26
  says: "that key has signed on-chain and is itself exposed to a quantum computer"
  for: [notes]
- id: validatorpool-addr
  call: "0x4c6ecbc98e16a641ef6ac6e6f3e932bb359f19a1"
  fn: "getMetamorphicContractAddress(bytes32,address)(address)"
  args: ["0x56616c696461746f72506f6f6c00000000000000000000000000000000000000", "0x758a3b3d8958d3794f2def31e943cdc449bb2fb9"]
  is: "0x158dd26378f52448419b16a46ba60add84d660f5"
  says: "the deterministic validator pool address this deployment's immutable constructor resolved, from its own factory"
  for: [justification, action]
- id: validators-count
  call: "0x158dd26378f52448419b16a46ba60add84d660f5"
  fn: "getValidatorsCount()(uint256)"
  is: 4
  says: "four validators are still registered"
  for: [notes]
- id: consensus-running
  call: "0x158dd26378f52448419b16a46ba60add84d660f5"
  fn: "isConsensusRunning()(bool)"
  is: true
  says: "the contract's own flag still reports consensus running"
  for: [notes]
- id: epoch
  call: "0x4c6ecbc98e16a641ef6ac6e6f3e932bb359f19a1"
  fn: "getEpoch()(uint256)"
  is: 113
  says: "the last recorded epoch"
  for: [notes]
- id: last-height
  call: "0x4c6ecbc98e16a641ef6ac6e6f3e932bb359f19a1"
  fn: "getCommittedHeightFromLatestSnapshot()(uint256)"
  is: 16143795
  says: "the Ethereum block height of the last committed snapshot"
  for: [notes]
- id: slash-gate
  call: "0x158dd26378f52448419b16a46ba60add84d660f5"
  fn: "majorSlash(address,address)()"
  args: ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002"]
  from: "0x0000000000000000000000000000000000000000"
  reverts_with: "0x8a52a0620000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f68648a429eee50b8bab2c509d3d97d5e19d4f38"
  says: "slashing a validator's stake is gated to the ETHDKG contract alone, not to any accusation contract"
  for: [justification, action]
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
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: snapshot (Snapshots.sol:61-95) checks the group BLS signature by pairing 0x08 against ETHDKG's key (397-407); reserved consumers hold no code; majorSlash reverts OnlyETHDKG"
  claims: "0a1ce0bc90ffd38b1ebb6d2309651f149b659ae47995648b85626edf35d5136c"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: alicenet` is now backed by the existing `team` source check (line 259: \"function getAliceNetHeightFromSnapshot(\"), which re-runs ok at the block."
  claims: "6a996a91cdddbe8debb9e3118f6224e5fc6d6c5b079b36423bb0d3b4cf442d07"
related: [contract-37da4476-bls-snapshot, contract-59bfef35-bls-snapshot, contract-c3eb46d9-bls-snapshot, contract-20c633b5-bls-snapshot, contract-97d26142-bls-snapshot]
---

## What happens

This AliceNet contract records side-chain snapshots: a validator submits block claims with the validators' group BLS signature, checked by a BN254 pairing against the master key their key generation published. A quantum computer recovers the group secret from that key and signs any snapshot.

## Evidence

- In the [verified implementation](https://etherscan.io/address/0xaf603629dbd3b1e658ca5c9fefd7b5c5483dc8fb#code), snapshot checks the group signature against the master key's hash and stores the block claims.
- The [proxy's code](https://etherscan.io/address/0x4c6ecbc98e16a641ef6ac6e6f3e932bb359f19a1#code) delegates to that implementation and accepts an upgrade only from the AliceNet factory.

## Reviewer notes

### Mechanism

The proxy (unverified) delegates to 0xaf603629 and takes a new implementation only from the factory 0x758a3b3d named in its code. snapshot (61) lets a validator (65) submit block claims with a group signature; the signer's key must hash to ETHDKG's master public key (397), the signature must pass verifySignatureASM (407, pairing precompile 0x08) and the claims are stored (95). The master key is a BN254 G2 point on chain, so a quantum computer recovers the group secret and signs any claims. The factory reserves addresses for a Deposit, a BridgePool and two accusation contracts (InvalidTxConsumptionAccusation, MultipleProposalAccusation), but none is deployed: each holds no code. ValidatorPool's majorSlash/minorSlash, which redistribute a dishonest validator's stake, are gated to ETHDKG alone (confirmed live by the address a revert names), not to any accusation contract. So even a forged snapshot cannot be turned into a stake slash or a released deposit today.

### Checks

- eth_getCode at block 26,588,000: 455 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x4c6ecbc98e16a641ef6ac6e6f3e932bb359f19a1: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Proxy code at block 26,588,000 (disassembled): the factory address, the 0xca11c0de upgrade call, and the implementation getter; source lines from the verified implementation.
- The validator pool address is read with the implementation's own public getMetamorphicContractAddress(salt, factory) function (DeterministicAddress.sol), called on the proxy with this deployment's factory; queried for validator count and consensus state. The factory's lookup(bytes32) resolves Deposit, BridgePool and both accusation addresses the same way; all four hold no code at this block. majorSlash was eth_call-simulated from an arbitrary sender to capture the address it reverts with.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; re-rated MEDIUM -> LOW (step: the impact a CRQC holder would have, AGENTS.md "Severity" step 1). Settled both open questions: the factory's reserved Deposit, BridgePool and both accusation addresses all hold no code, and ValidatorPool's majorSlash/minorSlash (the only functions that redistribute a validator's stake) are gated to ETHDKG alone, not to any accusation contract; the factory's owner is a single plain address (0x7e3c0653, nonce 26).
