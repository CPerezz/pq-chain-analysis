---
id: contract-97d26142-bls-snapshot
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
  address: "0x97d261427e3f06cdc3b93284757f84d37a04c73e"
  name:
  project: alicenet
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x97d261427e3f06cdc3b93284757f84d37a04c73e#code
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
  source: "0xba31ab04a7fe99641e1e7884c21ecbe2692a3cdc"
  file: "Snapshots.sol"
  line: 3198
  has: "function snapshot("
  says: "validators submit snapshots here"
  for: [what, evidence-1]
- id: validators
  source: "0xba31ab04a7fe99641e1e7884c21ecbe2692a3cdc"
  file: "Snapshots.sol"
  line: 3203
  has: "IValidatorPool(_validatorPoolAddress()).isValidator(msg.sender)"
  says: "only a validator may submit one"
  for: [what, notes]
- id: master-key
  source: "0xba31ab04a7fe99641e1e7884c21ecbe2692a3cdc"
  file: "Snapshots.sol"
  line: 3249
  has: "getMasterPublicKeyHash()"
  says: "the signing key must be the master key the distributed key generation published"
  for: [what, evidence-1]
- id: verify
  source: "0xba31ab04a7fe99641e1e7884c21ecbe2692a3cdc"
  file: "Snapshots.sol"
  line: 3254
  has: "CryptoLibrary.verifySignatureASM("
  says: "the group signature over the block claims must verify against that key"
  for: [what, evidence-1]
- id: pairing
  source: "0xba31ab04a7fe99641e1e7884c21ecbe2692a3cdc"
  file: "Snapshots.sol"
  line: 2437
  has: "let success := staticcall(gas(), 0x08, ptr, 384, ptr, 32)"
  says: "the signature check is a BN254 pairing, precompile 0x08"
  for: [what, evidence-1]
- id: store
  source: "0xba31ab04a7fe99641e1e7884c21ecbe2692a3cdc"
  file: "Snapshots.sol"
  line: 3283
  has: "Snapshot(block.number, blockClaims)"
  says: "a verified snapshot is stored"
  for: [what, evidence-1]
- id: factory
  bytecode: "0x97d261427e3f06cdc3b93284757f84d37a04c73e"
  has: "a85fcfba7234ad28148ebdee054165aef6974a65"
  says: "the proxy's code holds the AliceNet factory's address"
  for: [evidence-2, justification, action]
- id: upgrade-gate
  bytecode: "0x97d261427e3f06cdc3b93284757f84d37a04c73e"
  has: "ca11c0de"
  says: "and the upgrade call the proxy accepts only from that factory"
  for: [evidence-2, justification, action]
- id: team
  source: "0xba31ab04a7fe99641e1e7884c21ecbe2692a3cdc"
  file: "Snapshots.sol"
  line: 3397
  has: "function getAliceNetHeightFromSnapshot("
  says: "the source names AliceNet"
  for: [notes, project]
- id: impl
  call: "0x97d261427e3f06cdc3b93284757f84d37a04c73e"
  fn: "getImplementationAddress()(address)"
  is: "0xba31ab04a7fe99641e1e7884c21ecbe2692a3cdc"
  says: "the proxy's implementation getter returns this implementation"
  for: [evidence-1, evidence-2]
- id: factory-owner
  call: "0xa85fcfba7234ad28148ebdee054165aef6974a65"
  fn: "owner()(address)"
  is: "0xb9670e38d560c5662f0832cacaac3282ecffddb1"
  says: "the AliceNet factory that can upgrade this proxy is owned by a single plain address"
  for: [justification, action, notes]
- id: owner-code
  code: "0xb9670e38d560c5662f0832cacaac3282ecffddb1"
  is: empty
  says: "the factory owner is a plain ECDSA-keyed address, not a multisig"
  for: [notes]
- id: owner-nonce
  nonce: "0xb9670e38d560c5662f0832cacaac3282ecffddb1"
  min: 1
  is: 22
  says: "that key has signed on-chain and is itself exposed to a quantum computer"
  for: [notes]
- id: validatorpool-addr
  call: "0x97d261427e3f06cdc3b93284757f84d37a04c73e"
  fn: "getMetamorphicContractAddress(bytes32,address)(address)"
  args: ["0x56616c696461746f72506f6f6c00000000000000000000000000000000000000", "0xa85fcfba7234ad28148ebdee054165aef6974a65"]
  is: "0xb54b8b56cfa08fbbc3facd63bd74a1cd5bea515c"
  says: "the deterministic validator pool address this deployment's immutable constructor resolved, from its own factory"
  for: [justification, action]
- id: validators-count
  call: "0xb54b8b56cfa08fbbc3facd63bd74a1cd5bea515c"
  fn: "getValidatorsCount()(uint256)"
  is: 4
  says: "four validators are still registered"
  for: [notes]
- id: consensus-running
  call: "0xb54b8b56cfa08fbbc3facd63bd74a1cd5bea515c"
  fn: "isConsensusRunning()(bool)"
  is: true
  says: "the contract's own flag still reports consensus running"
  for: [notes]
- id: epoch
  call: "0x97d261427e3f06cdc3b93284757f84d37a04c73e"
  fn: "getEpoch()(uint256)"
  is: 98
  says: "the last recorded epoch, the oldest of the family"
  for: [notes]
- id: last-height
  call: "0x97d261427e3f06cdc3b93284757f84d37a04c73e"
  fn: "getCommittedHeightFromLatestSnapshot()(uint256)"
  is: 15359261
  says: "the Ethereum block height of the last committed snapshot"
  for: [notes]
- id: slash-gate
  call: "0xb54b8b56cfa08fbbc3facd63bd74a1cd5bea515c"
  fn: "majorSlash(address,address)()"
  args: ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000002"]
  from: "0x0000000000000000000000000000000000000000"
  reverts_with: "2016"
  says: "slashing a validator's stake is gated to the ETHDKG contract alone, not to any accusation contract"
  for: [justification, action]
- id: deposit-lookup
  call: "0xa85fcfba7234ad28148ebdee054165aef6974a65"
  fn: "lookup(bytes32)(address)"
  args: ["0x4465706f73697400000000000000000000000000000000000000000000000000"]
  is: "0x836c575265bf6808a09a0d20811f729a9e289afd"
  says: "a Deposit contract address is reserved in the factory's registry"
  for: [what, notes]
- id: deposit-code
  code: "0x836c575265bf6808a09a0d20811f729a9e289afd"
  is: empty
  says: "but no Deposit contract is actually deployed there"
  for: [what, justification]
- id: bridgepool-lookup
  call: "0xa85fcfba7234ad28148ebdee054165aef6974a65"
  fn: "lookup(bytes32)(address)"
  args: ["0x427269646765506f6f6c00000000000000000000000000000000000000000000"]
  is: "0xdd7b4f0f0c4812f7fb58fce872444337a1f9bcd0"
  says: "a BridgePool contract address is likewise reserved"
  for: [what, notes]
- id: bridgepool-code
  code: "0xdd7b4f0f0c4812f7fb58fce872444337a1f9bcd0"
  is: empty
  says: "but holds no code either"
  for: [what, justification]
- id: accusation1-lookup
  call: "0xa85fcfba7234ad28148ebdee054165aef6974a65"
  fn: "lookup(bytes32)(address)"
  args: ["0x92a73f2b6573522d63c8fc84b5d8e5d615fbb685c1b3d7fad2155fe227daf848"]
  is: "0x4140bc1525f9ba389f04174cea1d5dad700005b3"
  says: "an InvalidTxConsumptionAccusation address is likewise reserved"
  for: [what, notes]
- id: accusation1-code
  code: "0x4140bc1525f9ba389f04174cea1d5dad700005b3"
  is: empty
  says: "but no InvalidTxConsumptionAccusation contract is deployed there"
  for: [what, justification]
- id: accusation2-lookup
  call: "0xa85fcfba7234ad28148ebdee054165aef6974a65"
  fn: "lookup(bytes32)(address)"
  args: ["0xcfdffd500b4a956e03976b2afd69712237ffa06e35093df1e05e533688959fdc"]
  is: "0xbfaecdbf31c0e79d8c837a06e1ba9647f9433f95"
  says: "a MultipleProposalAccusation address is likewise reserved"
  for: [what, notes]
- id: accusation2-code
  code: "0xbfaecdbf31c0e79d8c837a06e1ba9647f9433f95"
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
  note: "tools/verify_card.py, another model, from --prepare: snapshot (Snapshots.sol 3198-3283) needs the master-key hash (3249) and a BN254 pairing on 0x08 (3254, 2437); node: 4 validators, epoch 98, ETHDKG 0x449f2944 holds a key hash"
  claims: "94aea7f98be538b03316b01483b949c62c139d31adfde4bde2fddef2578b57f8"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: alicenet` is now backed by the existing `team` source check (line 3397: \"function getAliceNetHeightFromSnapshot(\"), which re-runs ok at the block."
  claims: "bd55b8df4e426cef9461a1c2158170c885bafe291eb902912ae1cafa9b7a29e4"
related: [contract-37da4476-bls-snapshot, contract-59bfef35-bls-snapshot, contract-c3eb46d9-bls-snapshot, contract-20c633b5-bls-snapshot, contract-4c6ecbc9-bls-snapshot]
---

## What happens

This AliceNet contract records side-chain snapshots: a validator submits block claims with the validators' group BLS signature, checked by a BN254 pairing against the master key their key generation published. A quantum computer recovers the group secret from that key and signs any snapshot.

## Evidence

- In the [verified implementation](https://etherscan.io/address/0xba31ab04a7fe99641e1e7884c21ecbe2692a3cdc#code), snapshot checks the group signature against the master key's hash and stores the block claims.
- The [proxy's code](https://etherscan.io/address/0x97d261427e3f06cdc3b93284757f84d37a04c73e#code) delegates to that implementation and accepts an upgrade only from the AliceNet factory.

## Reviewer notes

### Mechanism

The proxy (unverified) delegates to 0xba31ab04 and takes a new implementation only from the factory 0xa85fcfba named in its code. snapshot (3198) lets a validator (3203) submit block claims with a group signature; the signer's key must hash to ETHDKG's master public key (3249), the signature must pass verifySignatureASM (3254, pairing precompile 0x08) and the claims are stored (3283). The master key is a BN254 G2 point on chain, so a quantum computer recovers the group secret and signs any claims. The factory reserves addresses for a Deposit, a BridgePool and two accusation contracts (InvalidTxConsumptionAccusation, MultipleProposalAccusation), but none is deployed: each holds no code. ValidatorPool's majorSlash/minorSlash, which redistribute a dishonest validator's stake, are gated to ETHDKG alone (confirmed live by a distinct revert reason once impersonated), not to any accusation contract. So even a forged snapshot cannot be turned into a stake slash or a released deposit today.

### Checks

- eth_getCode at block 26,588,000: 455 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x97d261427e3f06cdc3b93284757f84d37a04c73e: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Proxy code at block 26,588,000 (disassembled): the factory address, the 0xca11c0de upgrade call, and the implementation getter; source lines from the verified implementation.
- The validator pool address is read with the implementation's own public getMetamorphicContractAddress(salt, factory) function (DeterministicAddress.sol), called on the proxy with this deployment's factory; queried for validator count and consensus state. The factory's lookup(bytes32) resolves Deposit, BridgePool and both accusation addresses the same way; all four hold no code at this block. majorSlash was eth_call-simulated from an arbitrary sender (reverts "2016") and, to confirm the gate, from this deployment's own ETHDKG address (reverts "814" instead, past the gate).

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; re-rated MEDIUM -> LOW (step: impact a CRQC holder would have, AGENTS.md "Severity" step 1). Deposit, BridgePool and both accusation addresses hold no code; majorSlash/minorSlash (the only functions redistributing a validator's stake) are gated to ETHDKG alone, not any accusation contract; the factory's owner is a single plain address (0xb9670e38, nonce 22).
