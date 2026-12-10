---
id: contract-c3eb46d9-bls-snapshot
format: 2
title: "AliceNet snapshots accept a BN254 group signature a quantum computer forges"
status: confirmed
severity: LOW
justification: "No Deposit, BridgePool or accusation contract was ever registered to act on a forged snapshot."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xc3eb46d99f4cbc6c4cf8b5a75daf279f0b6722d3"
  name:
  project: alicenet
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc3eb46d99f4cbc6c4cf8b5a75daf279f0b6722d3#code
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
action: "Upgrade through the factory to a post-quantum attestation before deploying an accusation, Deposit or BridgePool contract."
evidence_level: source
checks:
- id: snapshot
  source: "0x7347594a24092a05f7a289539b3f8fdce38e90b7"
  file: "contracts/Snapshots.sol"
  line: 59
  has: "function snapshot("
  says: "validators submit snapshots here"
  for: [what, evidence-1]
- id: validators
  source: "0x7347594a24092a05f7a289539b3f8fdce38e90b7"
  file: "contracts/Snapshots.sol"
  line: 63
  has: "IValidatorPool(_validatorPoolAddress()).isValidator(msg.sender)"
  says: "only a validator may submit one"
  for: [what, notes]
- id: master-key
  source: "0x7347594a24092a05f7a289539b3f8fdce38e90b7"
  file: "contracts/Snapshots.sol"
  line: 389
  has: "getMasterPublicKeyHash()"
  says: "the signing key must be the master key the distributed key generation published"
  for: [what, evidence-1]
- id: verify
  source: "0x7347594a24092a05f7a289539b3f8fdce38e90b7"
  file: "contracts/Snapshots.sol"
  line: 399
  has: "CryptoLibrary.verifySignatureASM("
  says: "the group signature over the block claims must verify against that key"
  for: [what, evidence-1]
- id: pairing
  source: "0x7347594a24092a05f7a289539b3f8fdce38e90b7"
  file: "contracts/libraries/math/CryptoLibrary.sol"
  line: 414
  has: "let success := staticcall(gas(), 0x08, ptr, 384, ptr, 32)"
  says: "the signature check is a BN254 pairing, precompile 0x08"
  for: [what, evidence-1]
- id: store
  source: "0x7347594a24092a05f7a289539b3f8fdce38e90b7"
  file: "contracts/Snapshots.sol"
  line: 93
  has: "Snapshot(block.number, blockClaims)"
  says: "a verified snapshot is stored"
  for: [what, evidence-1]
- id: factory
  bytecode: "0xc3eb46d99f4cbc6c4cf8b5a75daf279f0b6722d3"
  has: "daeeaeb740a2218c9a06c16c0fe2c7f19ac7b0ca"
  says: "the proxy's code holds the AliceNet factory's address"
  for: [evidence-2, justification, action]
- id: upgrade-gate
  bytecode: "0xc3eb46d99f4cbc6c4cf8b5a75daf279f0b6722d3"
  has: "ca11c0de"
  says: "and the upgrade call the proxy accepts only from that factory"
  for: [evidence-2, justification, action]
- id: team
  source: "0x7347594a24092a05f7a289539b3f8fdce38e90b7"
  file: "contracts/Snapshots.sol"
  line: 254
  has: "function getAliceNetHeightFromSnapshot("
  says: "the source names AliceNet"
  for: [notes, project]
- id: impl
  call: "0xc3eb46d99f4cbc6c4cf8b5a75daf279f0b6722d3"
  data: "0x0cbcae703c"
  is: "0x7347594a24092a05f7a289539b3f8fdce38e90b7"
  says: "the proxy's implementation getter returns this implementation"
  for: [evidence-1, evidence-2]
- id: taken
  logs: "0xc3eb46d99f4cbc6c4cf8b5a75daf279f0b6722d3"
  topic: "0x709e2f13a448a6bdef51a1fcadf45303dee0b6bff5bdf628829f401b019b7e9b"
  from: 16142100
  to: 16142200
  min: 1
  says: "snapshots were taken here"
  for: [notes]
- id: factory-owner
  call: "0xdaeeaeb740a2218c9a06c16c0fe2c7f19ac7b0ca"
  fn: "owner()(address)"
  is: "0x3e9e94ad2e5115d9237a13110d6868ab71451482"
  says: "the AliceNet factory that can upgrade this proxy is owned by a single plain address"
  for: [justification, action, notes]
- id: owner-code
  code: "0x3e9e94ad2e5115d9237a13110d6868ab71451482"
  is: empty
  says: "the factory owner is a plain ECDSA-keyed address, not a multisig"
  for: [notes]
- id: owner-nonce
  nonce: "0x3e9e94ad2e5115d9237a13110d6868ab71451482"
  min: 1
  is: 30
  says: "that key has signed on-chain and is itself exposed to a quantum computer; it also owns the factory of the family's never-launched deployment"
  for: [notes]
- id: validatorpool-addr
  call: "0xc3eb46d99f4cbc6c4cf8b5a75daf279f0b6722d3"
  fn: "getMetamorphicContractAddress(bytes32,address)(address)"
  args: ["0x56616c696461746f72506f6f6c00000000000000000000000000000000000000", "0xdaeeaeb740a2218c9a06c16c0fe2c7f19ac7b0ca"]
  is: "0xa4e6cc4702795d370c24f6df3613c198639b8333"
  says: "the deterministic validator pool address this deployment's immutable constructor resolved, from its own factory"
  for: [justification, action]
- id: validators-count
  call: "0xa4e6cc4702795d370c24f6df3613c198639b8333"
  fn: "getValidatorsCount()(uint256)"
  is: 4
  says: "four validators are still registered"
  for: [notes]
- id: consensus-running
  call: "0xa4e6cc4702795d370c24f6df3613c198639b8333"
  fn: "isConsensusRunning()(bool)"
  is: true
  says: "the contract's own flag still reports consensus running"
  for: [notes]
- id: epoch
  call: "0xc3eb46d99f4cbc6c4cf8b5a75daf279f0b6722d3"
  fn: "getEpoch()(uint256)"
  is: 112
  says: "the last recorded epoch"
  for: [notes]
- id: last-height
  call: "0xc3eb46d99f4cbc6c4cf8b5a75daf279f0b6722d3"
  fn: "getCommittedHeightFromLatestSnapshot()(uint256)"
  is: 16142150
  says: "the Ethereum block height of the last committed snapshot"
  for: [notes]
- id: deposit-lookup
  call: "0xdaeeaeb740a2218c9a06c16c0fe2c7f19ac7b0ca"
  fn: "lookup(bytes32)(address)"
  args: ["0x4465706f73697400000000000000000000000000000000000000000000000000"]
  is: "0x0000000000000000000000000000000000000000"
  says: "no Deposit contract was ever registered for this deployment"
  for: [what, justification, notes]
- id: bridgepool-lookup
  call: "0xdaeeaeb740a2218c9a06c16c0fe2c7f19ac7b0ca"
  fn: "lookup(bytes32)(address)"
  args: ["0x427269646765506f6f6c00000000000000000000000000000000000000000000"]
  is: "0x0000000000000000000000000000000000000000"
  says: "nor a BridgePool contract"
  for: [what, justification, notes]
- id: accusation1-lookup
  call: "0xdaeeaeb740a2218c9a06c16c0fe2c7f19ac7b0ca"
  fn: "lookup(bytes32)(address)"
  args: ["0x92a73f2b6573522d63c8fc84b5d8e5d615fbb685c1b3d7fad2155fe227daf848"]
  is: "0x0000000000000000000000000000000000000000"
  says: "nor an InvalidTxConsumptionAccusation contract that could turn a forged snapshot into a stake slash"
  for: [what, justification, notes]
- id: accusation2-lookup
  call: "0xdaeeaeb740a2218c9a06c16c0fe2c7f19ac7b0ca"
  fn: "lookup(bytes32)(address)"
  args: ["0xcfdffd500b4a956e03976b2afd69712237ffa06e35093df1e05e533688959fdc"]
  is: "0x0000000000000000000000000000000000000000"
  says: "nor a MultipleProposalAccusation contract"
  for: [what, justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: snapshot (Snapshots.sol:59-93) takes a validator's group BLS signature, checked by pairing 0x08 against ETHDKG's key hash (389-399); factory lookups show no consumer registered"
  claims: "cf9c7928be6dbe3751a49e86998112d658bbc323598934d77152349ce5994980"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: alicenet` is now backed by the existing `team` source check (line 254: \"function getAliceNetHeightFromSnapshot(\"), which re-runs ok at the block."
  claims: "0cfb8a3eb628dae072ce49da5d755eab96b3633008078bec7ea186c229bd7d6b"
related: [contract-37da4476-bls-snapshot, contract-59bfef35-bls-snapshot, contract-20c633b5-bls-snapshot, contract-4c6ecbc9-bls-snapshot, contract-97d26142-bls-snapshot]
---

## What happens

This AliceNet contract records side-chain snapshots: a validator submits block claims with the validators' group BLS signature, checked by a BN254 pairing against the master key their key generation published. A quantum computer recovers the group secret from that key and signs any snapshot.

## Evidence

- In the [verified implementation](https://etherscan.io/address/0x7347594a24092a05f7a289539b3f8fdce38e90b7#code), snapshot checks the group signature against the master key's hash and stores the block claims.
- The [proxy's code](https://etherscan.io/address/0xc3eb46d99f4cbc6c4cf8b5a75daf279f0b6722d3#code) delegates to that implementation and accepts an upgrade only from the AliceNet factory.

## Reviewer notes

### Mechanism

The proxy (unverified) delegates to 0x7347594a and takes a new implementation only from the factory 0xdaeeaeb7 named in its code. snapshot (59) lets a validator (63) submit block claims with a group signature; the signer's key must hash to ETHDKG's master public key (389), the signature must pass verifySignatureASM (399, pairing precompile 0x08) and the claims are stored (93). The master key is a BN254 G2 point on chain, so a quantum computer recovers the group secret and signs any claims. The factory never registered a Deposit, a BridgePool, an InvalidTxConsumptionAccusation or a MultipleProposalAccusation contract for this deployment at all: no consumer exists that could release value or slash a validator's stake from a snapshot, forged or not. The factory's owner, a plain address that has signed on chain, could still upgrade the implementation if this were ever revived; that same address also owns the factory of this family's never-launched deployment (contract-20c633b5-bls-snapshot).

### Checks

- eth_getCode at block 26,588,000: 684 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xc3eb46d99f4cbc6c4cf8b5a75daf279f0b6722d3: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Proxy code at block 26,588,000 (disassembled): the factory address, the 0xca11c0de upgrade call, and the implementation getter; source lines from the verified implementation.
- The validator pool address is read with the implementation's own public getMetamorphicContractAddress(salt, factory) function (DeterministicAddress.sol), called on the proxy with this deployment's factory; queried for validator count and consensus state. The factory's lookup(bytes32) for Deposit, BridgePool and both accusation salts all answer the zero address.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; re-rated MEDIUM -> LOW (step: the impact a CRQC holder would have, AGENTS.md "Severity" step 1). Settled both open questions: the factory never registered a Deposit, BridgePool or either accusation contract, so nothing can release value or slash a stake from a snapshot here; the factory's owner is a single plain address (0x3e9e94ad, nonce 30, the same key that owns contract-20c633b5-bls-snapshot's factory).
