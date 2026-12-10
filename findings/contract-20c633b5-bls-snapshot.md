---
id: contract-20c633b5-bls-snapshot
format: 2
title: "AliceNet snapshots accept a BN254 group signature a quantum computer forges"
status: confirmed
severity: LOW
justification: "No validator is registered, and only the factory can register one, so nobody can reach snapshot."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x20c633b58c5a3e7b547a2aee5516659296fcc06e"
  name:
  project: alicenet
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x20c633b58c5a3e7b547a2aee5516659296fcc06e#code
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
action: "Upgrade through the factory to a post-quantum attestation before registering any validator."
evidence_level: source
checks:
- id: snapshot
  source: "0x545fcec79711fbd035e7364960d30dfe73faf9d4"
  file: "contracts/Snapshots.sol"
  line: 59
  has: "function snapshot("
  says: "validators submit snapshots here"
  for: [what, evidence-1]
- id: validators
  source: "0x545fcec79711fbd035e7364960d30dfe73faf9d4"
  file: "contracts/Snapshots.sol"
  line: 63
  has: "IValidatorPool(_validatorPoolAddress()).isValidator(msg.sender)"
  says: "only a validator may submit one"
  for: [what, notes]
- id: master-key
  source: "0x545fcec79711fbd035e7364960d30dfe73faf9d4"
  file: "contracts/Snapshots.sol"
  line: 389
  has: "getMasterPublicKeyHash()"
  says: "the signing key must be the master key the distributed key generation published"
  for: [what, evidence-1]
- id: verify
  source: "0x545fcec79711fbd035e7364960d30dfe73faf9d4"
  file: "contracts/Snapshots.sol"
  line: 399
  has: "CryptoLibrary.verifySignatureASM("
  says: "the group signature over the block claims must verify against that key"
  for: [what, evidence-1]
- id: pairing
  source: "0x545fcec79711fbd035e7364960d30dfe73faf9d4"
  file: "contracts/libraries/math/CryptoLibrary.sol"
  line: 414
  has: "let success := staticcall(gas(), 0x08, ptr, 384, ptr, 32)"
  says: "the signature check is a BN254 pairing, precompile 0x08"
  for: [what, evidence-1]
- id: store
  source: "0x545fcec79711fbd035e7364960d30dfe73faf9d4"
  file: "contracts/Snapshots.sol"
  line: 93
  has: "Snapshot(block.number, blockClaims)"
  says: "a verified snapshot is stored"
  for: [what, evidence-1]
- id: factory
  bytecode: "0x20c633b58c5a3e7b547a2aee5516659296fcc06e"
  has: "9726a29be759d43d41fb80c6da94d56e9100e694"
  says: "the proxy's code holds the AliceNet factory's address"
  for: [evidence-2, justification, action]
- id: upgrade-gate
  bytecode: "0x20c633b58c5a3e7b547a2aee5516659296fcc06e"
  has: "ca11c0de"
  says: "and the upgrade call the proxy accepts only from that factory"
  for: [evidence-2, justification, action]
- id: team
  source: "0x545fcec79711fbd035e7364960d30dfe73faf9d4"
  file: "contracts/Snapshots.sol"
  line: 254
  has: "function getAliceNetHeightFromSnapshot("
  says: "the source names AliceNet"
  for: [notes]
- id: impl
  call: "0x20c633b58c5a3e7b547a2aee5516659296fcc06e"
  data: "0x0cbcae703c"
  is: "0x545fcec79711fbd035e7364960d30dfe73faf9d4"
  says: "the proxy's implementation getter returns this implementation"
  for: [evidence-1, evidence-2]
- id: factory-owner
  call: "0x9726a29be759d43d41fb80c6da94d56e9100e694"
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
  says: "that key has signed on-chain and is itself exposed to a quantum computer"
  for: [notes]
- id: validatorpool-addr
  call: "0x20c633b58c5a3e7b547a2aee5516659296fcc06e"
  fn: "getMetamorphicContractAddress(bytes32,address)(address)"
  args: ["0x56616c696461746f72506f6f6c00000000000000000000000000000000000000", "0x9726a29be759d43d41fb80c6da94d56e9100e694"]
  is: "0x66cc91a27d5de28a8da9f9d70c888a6fcba597d1"
  says: "the deterministic validator pool address this deployment's immutable constructor resolved, from its own factory"
  for: [notes]
- id: ethdkg-addr
  call: "0x20c633b58c5a3e7b547a2aee5516659296fcc06e"
  fn: "getMetamorphicContractAddress(bytes32,address)(address)"
  args: ["0x455448444b470000000000000000000000000000000000000000000000000000", "0x9726a29be759d43d41fb80c6da94d56e9100e694"]
  is: "0xc5bf7250956dec7ef72f04f74471bb5b7ff23b0b"
  says: "the deterministic ETHDKG address of this deployment, from its own factory"
  for: [what, notes]
- id: ethdkg-empty
  code: "0xc5bf7250956dec7ef72f04f74471bb5b7ff23b0b"
  is: empty
  says: "no key generation contract exists there, so no master key is on chain"
  for: [what, notes]
- id: validators-count
  call: "0x66cc91a27d5de28a8da9f9d70c888a6fcba597d1"
  fn: "getValidatorsCount()(uint256)"
  is: 0
  says: "no validator is registered"
  for: [justification, notes]
- id: consensus-running
  call: "0x66cc91a27d5de28a8da9f9d70c888a6fcba597d1"
  fn: "isConsensusRunning()(bool)"
  is: false
  says: "consensus was never started"
  for: [notes]
- id: epoch
  call: "0x20c633b58c5a3e7b547a2aee5516659296fcc06e"
  fn: "getEpoch()(uint256)"
  is: 0
  says: "no snapshot has ever been taken: the epoch is still 0"
  for: [notes]
- id: isvalidator
  call: "0x66cc91a27d5de28a8da9f9d70c888a6fcba597d1"
  fn: "isValidator(address)(bool)"
  args: ["0x0000000000000000000000000000000000000001"]
  is: false
  says: "with no validator registered, nobody currently passes snapshot's own isValidator check"
  for: [what, justification]
- id: registervalidators-gate
  call: "0x66cc91a27d5de28a8da9f9d70c888a6fcba597d1"
  data: "0x65bd91af0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x0000000000000000000000000000000000000000"
  reverts_with: "0x0f634fbe00000000000000000000000000000000000000000000000000000000000000000000000000000000000000009726a29be759d43d41fb80c6da94d56e9100e694"
  says: "registering a validator is gated to the factory alone; nobody else can make snapshot reachable"
  for: [justification, action]
- id: ethdkg-lookup
  call: "0x9726a29be759d43d41fb80c6da94d56e9100e694"
  fn: "lookup(bytes32)(address)"
  args: ["0x455448444b470000000000000000000000000000000000000000000000000000"]
  is: "0x0000000000000000000000000000000000000000"
  says: "the factory's own registry has no ETHDKG contract at all for this deployment"
  for: [what, notes]
- id: deposit-lookup
  call: "0x9726a29be759d43d41fb80c6da94d56e9100e694"
  fn: "lookup(bytes32)(address)"
  args: ["0x4465706f73697400000000000000000000000000000000000000000000000000"]
  is: "0x0000000000000000000000000000000000000000"
  says: "nor a Deposit contract that could release funds against a snapshot"
  for: [what, notes]
- id: bridgepool-lookup
  call: "0x9726a29be759d43d41fb80c6da94d56e9100e694"
  fn: "lookup(bytes32)(address)"
  args: ["0x427269646765506f6f6c00000000000000000000000000000000000000000000"]
  is: "0x0000000000000000000000000000000000000000"
  says: "nor a BridgePool contract"
  for: [what, notes]
- id: accusation1-lookup
  call: "0x9726a29be759d43d41fb80c6da94d56e9100e694"
  fn: "lookup(bytes32)(address)"
  args: ["0x92a73f2b6573522d63c8fc84b5d8e5d615fbb685c1b3d7fad2155fe227daf848"]
  is: "0x0000000000000000000000000000000000000000"
  says: "nor an InvalidTxConsumptionAccusation contract that could turn a forged snapshot into a stake slash"
  for: [what, justification, notes]
- id: accusation2-lookup
  call: "0x9726a29be759d43d41fb80c6da94d56e9100e694"
  fn: "lookup(bytes32)(address)"
  args: ["0xcfdffd500b4a956e03976b2afd69712237ffa06e35093df1e05e533688959fdc"]
  is: "0x0000000000000000000000000000000000000000"
  says: "nor a MultipleProposalAccusation contract"
  for: [what, justification, notes]
- id: team-line
  source: "0x545fcec79711fbd035e7364960d30dfe73faf9d4"
  file: contracts/Snapshots.sol
  line: 254
  has: "function getAliceNetHeightFromSnapshot(uint256 epoch_) public view returns (uint256) {"
  says: the verified source names the AliceNet height its snapshots store
  for: [project]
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
  note: "tools/verify_card.py, another model, from --prepare: snapshot (Snapshots.sol 59-93) needs the master-key hash (389) and a BN254 pairing on 0x08 (399, CryptoLibrary 414); node: no ETHDKG, no validator, registration factory-only"
  claims: "553faa128f851900c48faf022fbc627b45d21407c1699abcaf32188417939015"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: snapshot verifies a BN254 group signature before recording; the verified source of its implementation names the AliceNet height it stores, backing the project"
  claims: "12f181d68c451e66cdb0cf1d606c1d13204034272f6a4c755b26de58779eab4a"
related: [contract-37da4476-bls-snapshot, contract-59bfef35-bls-snapshot, contract-c3eb46d9-bls-snapshot, contract-4c6ecbc9-bls-snapshot, contract-97d26142-bls-snapshot]
---

## What happens

This AliceNet contract records side-chain snapshots: a validator submits block claims with the group BLS signature, checked by a BN254 pairing against the master key of a key generation. None exists here yet; once one does, a quantum computer recovers the group secret and signs any snapshot.

## Evidence

- In the [verified implementation](https://etherscan.io/address/0x545fcec79711fbd035e7364960d30dfe73faf9d4#code), snapshot checks the group signature against the master key's hash and stores the block claims.
- The [proxy's code](https://etherscan.io/address/0x20c633b58c5a3e7b547a2aee5516659296fcc06e#code) delegates to that implementation and accepts an upgrade only from the AliceNet factory.

## Reviewer notes

### Mechanism

The proxy (unverified) delegates to 0x545fcec7 and takes a new implementation only from the factory 0x9726a29b named in its code. snapshot (59) lets a validator (63) submit block claims with a group signature; the signer's key must hash to ETHDKG's master public key (389), the signature must pass verifySignatureASM (399, pairing precompile 0x08) and the claims are stored (93). This deployment's ETHDKG address holds no code, so no master key is on chain yet; once a key generation publishes one, that BN254 G2 point lets a quantum computer recover the group secret and sign any claims. No validator is registered in the deployment's pool, isValidator rejects any address tried, and registerValidators, the only way to add one, is gated to the factory: nobody can call snapshot today. The factory's registry holds no Deposit, BridgePool or accusation contract either, so nothing reads a snapshot to release value or slash stake.

### Checks

- eth_getCode at block 26,588,000: 684 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x20c633b58c5a3e7b547a2aee5516659296fcc06e: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Proxy code at block 26,588,000 (disassembled): the factory address, the 0xca11c0de upgrade call, and the implementation getter; source lines from the verified implementation.
- The validator pool address is read with the implementation's own public getMetamorphicContractAddress(salt, factory) function (DeterministicAddress.sol), called on the proxy with this deployment's factory; queried for validator count, consensus state and isValidator. registerValidators was eth_call-simulated from an arbitrary sender to capture its revert. The factory's lookup(bytes32) was sanity-checked against the Snapshots and ValidatorPool salts before trusting it for ETHDKG, Deposit, BridgePool and both accusation contracts.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; re-rated MEDIUM -> LOW (step 1, the impact): nobody can reach
  snapshot (no validator, and only the factory can add one), and no contract here acts on a snapshot. The factory's
  owner is a single address (0x3e9e94ad, nonce 30).
- 2026-12-09: corrected for #681 by CPerezz:01a257f1 after the model check rejected "the master key their key
  generation published" as false: this deployment's ETHDKG address holds no code, so no master key is on chain yet.
