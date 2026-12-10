---
id: lightclient-3f5ab4ac-light-client-proof
format: 2
title: Telepathy light client stores Gnosis roots on forgeable BN254 proofs
status: confirmed
severity: MEDIUM
justification: A forged proof lets the router run false messages; the router's timelock can upgrade away from this client.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x3f5ab4ac5b4bf6c390cfa857de5e524d48da9c3b"
  name: "LightClient"
  project: succinct
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3f5ab4ac5b4bf6c390cfa857de5e524d48da9c3b#code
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
  txs_90d:
  last:
impact: funds-loss
action: Have the Telepathy router's timelock stop trusting this client, or upgrade the router to a post-quantum one.
evidence_level: source
checks:
- id: step-proof
  source: "0x3f5ab4ac5b4bf6c390cfa857de5e524d48da9c3b"
  file: src/lightclient/LightClient.sol
  line: 163
  has: "require(verifyProofStep(proof.a, proof.b, proof.c, inputs));"
  says: step() accepts an update only if its Groth16 proof verifies
  for: [what, evidence-1]
- id: store-root
  source: "0x3f5ab4ac5b4bf6c390cfa857de5e524d48da9c3b"
  file: src/lightclient/LightClient.sol
  line: 218
  has: "executionStateRoots[slot] = executionStateRoot;"
  says: a verified update stores the slot's execution state root
  for: [what, evidence-1]
- id: pairing
  source: "0x3f5ab4ac5b4bf6c390cfa857de5e524d48da9c3b"
  file: src/lightclient/StepVerifier.sol
  line: 129
  has: "staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)"
  says: the proof check ends in the BN254 pairing precompile 0x08
  for: [what, evidence-1]
- id: fixed-key
  source: "0x3f5ab4ac5b4bf6c390cfa857de5e524d48da9c3b"
  file: src/lightclient/StepVerifier.sol
  line: 216
  has: "function verifyingKeyStep() internal pure returns (VerifyingKeyStep memory vk) {"
  says: the verifying key is fixed in the code
  for: [justification, notes]
- id: no-proxy
  storage: "0x3f5ab4ac5b4bf6c390cfa857de5e524d48da9c3b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification, notes]
- id: router-uses
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "lightClients(uint32)(address)"
  args: [100]
  is: "0x3f5ab4ac5b4bf6c390cfa857de5e524d48da9c3b"
  says: the Telepathy router reads chain 100 (Gnosis) from this light client
  for: [what, evidence-2, justification]
- id: router-reads
  source: "0x137af7904f6c9f5667a31f50639eea4907f3923c"
  file: src/amb/TargetAMB.sol
  line: 73
  has: "lightClients[message.sourceChainId].executionStateRoots(slot);"
  says: executeMessage proves a message against the light client's execution state root
  for: [what, evidence-2]
- id: router-executes
  source: "0x137af7904f6c9f5667a31f50639eea4907f3923c"
  file: src/amb/TargetAMB.sol
  line: 93
  has: "_executeMessage(message, messageRoot, messageBytes);"
  says: a message proved that way is executed
  for: [what, evidence-2]
- id: router-impl
  storage: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x137af7904f6c9f5667a31f50639eea4907f3923c"
  says: the router is a proxy whose implementation holds the source above
  for: [notes]
- id: router-upgrade
  source: "0x137af7904f6c9f5667a31f50639eea4907f3923c"
  file: src/amb/TelepathyRouter.sol
  line: 60
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyTimelock {}"
  says: the router's timelock can upgrade it
  for: [justification, action]
- id: author
  source: "0x3f5ab4ac5b4bf6c390cfa857de5e524d48da9c3b"
  file: src/lightclient/LightClient.sol
  line: 32
  has: "/// @author Succinct Labs"
  says: the verified source names Succinct Labs as author
  for: [notes, project]
- id: rotate
  source: "0x3f5ab4ac5b4bf6c390cfa857de5e524d48da9c3b"
  file: src/lightclient/LightClient.sol
  line: 125
  has: "setSyncCommitteePoseidon(nextPeriod, update.syncCommitteePoseidon);"
  says: rotate() sets the next sync committee after its own proof
  for: [notes]
- id: router-headers
  source: "0x137af7904f6c9f5667a31f50639eea4907f3923c"
  file: src/amb/TargetAMB.sol
  line: 121
  has: "bytes32 headerRoot = lightClients[message.sourceChainId].headers(srcSlot);"
  says: executeMessageFromLog proves a message against the light client's header root
  for: [notes]
- id: timelock-role
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xf66846415d2bf9eabda9e84793ff9c0ea96d87f50fc41e66aa16469c6a442f05", "0xe9d09b2fc172a6c1803ebceed78dd2d0ef44ddc8"]
  is: true
  says: the timelock contract 0xe9d09b2f holds the router's TIMELOCK_ROLE
  for: [justification, action, notes]
- id: timelock-delay
  call: "0xe9d09b2fc172a6c1803ebceed78dd2d0ef44ddc8"
  fn: "getMinDelay()(uint256)"
  is: 604800
  says: the timelock waits at least seven days before it executes a change
  for: [notes]
- id: set-client
  source: "0x137af7904f6c9f5667a31f50639eea4907f3923c"
  file: src/amb/TelepathyAccess.sol
  line: 109
  has: "function setLightClientAndBroadcaster(uint32 chainId, address lightclient, address broadcaster)"
  says: the timelock can point chain 100 at another light client
  for: [action, notes]
- id: not-frozen
  call: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  fn: "frozen(uint32)(bool)"
  args: [100]
  is: false
  says: messages from chain 100 are not frozen at the block
  for: [what, notes]
- id: guardian-freeze
  source: "0x137af7904f6c9f5667a31f50639eea4907f3923c"
  file: src/amb/TelepathyAccess.sol
  line: 82
  has: "function freeze(uint32 chainId) external onlyGuardian {"
  says: the guardian can freeze chain 100, which stops the router reading this client
  for: [notes]
- id: executed
  logs: "0x41ea857c32c8cb42eefa00af67862ecff4eb795a"
  topic: "0x1f26985f3389d5ee1e49b37cdef193b3e98c927d7dd8b6a1f9cddd17a1fe8947"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000064"]
  from: 16838432
  to: 16840431
  count: 29
  says: the router executed 29 messages from chain 100 in these 2,000 blocks
  for: [notes]
- id: receiver
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xc4b779fe807c55ef2567554e3e5d838ee9687f97"]
  is: 0
  says: the receiver of 39 of the 41 messages holds no ETH at the block
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: step() requires a Groth16 proof (pairing 0x08) and stores roots; the Telepathy router reads chain 100 from this client, is not frozen, and executes messages proved against it"
  claims: "25f0891eb43c0d5e535764c47c15cc31a723b01db31bedc2112f14098ac23022"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: succinct` is now backed by the existing `author` source check (line 32: \"/// @author Succinct Labs\"), which re-runs ok at the block."
  claims: "2cb288620c301bc8e78a26dbc9c2268a69965118b81632efdeb076b1af29b91f"
related: [lightclient-927fd4f3-light-client-proof, lightclient-dec8643c-light-client-proof]
---

## What happens

This light client records Gnosis chain block roots once a Groth16 proof over BN254 verifies, and the Telepathy router
executes cross-chain messages proved against those roots. With the setup's trapdoor a quantum computer proves a false
root, and the router then runs messages nobody sent.

## Evidence

- In the [verified source](https://etherscan.io/address/0x3f5ab4ac5b4bf6c390cfa857de5e524d48da9c3b#code), step() requires the Groth16 proof (pairing precompile 0x08) and stores the execution state root.
- The [Telepathy router](https://etherscan.io/address/0x41ea857c32c8cb42eefa00af67862ecff4eb795a#readProxyContract) names this contract as its light client for chain 100 and executes messages proved against it.

## Reviewer notes

### Mechanism

step() (LightClient.sol 94-112) hashes the slots, roots and participation into one public input and requires
verifyProofStep (StepVerifier, a Groth16 verifier with a constant key, pairing at line 129); then setSlotRoots stores
the header root, execution state root and timestamp. rotate() sets the next sync committee on a second Groth16 proof.
The circuit checks the Gnosis sync committee's BLS signatures, so a quantum computer can also forge those inside an
honest proof; that is a separate issue. TelepathyRouter's executeMessage and executeMessageFromLog (TargetAMB.sol 51-147)
prove a message against executionStateRoots or headers of the chain's light client and execute it. The light client has
no owner and no upgrade path; the router is a UUPS proxy upgraded by its timelock, so the fix sits there. Rated MEDIUM:
a contract upgrade of the router, no protocol change.

### Checks

- eth_getCode at block 26,588,000: 18,730 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x3f5ab4ac5b4bf6c390cfa857de5e524d48da9c3b: verified, name LightClient
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified sources of this contract and of the router implementation 0x137af790.
- Router at block 26,588,000: lightClients(100) is this address; implementation slot is 0x137af790.
- The scaffold left upgradeable empty; the source has no upgrade or admin function and the EIP-1967 slot is empty.
- Author from the source header (LightClient.sol line 32): Succinct Labs.
- Blockscout lists 421 transactions; the last update was rotate at block 17,119,520 (2023-04-24).
- Router at block 26,588,000: TIMELOCK_ROLE held by the TimelockController 0xe9d09b2f (7-day minimum delay), which
  can upgrade the router or set another light client for chain 100; the guardian 0xd1999b56 can freeze the chain;
  chain 100 is not frozen and the router's version is 1.
- ExecutedMessage logs of the router for chain 100, from its deployment (block 16,830,432) to block 17,140,000 in
  2,000-block windows: 41 messages, 39 to 0xc4b779fe and one each to 0xf8f09298 and another address; both named
  receivers are small contracts holding no ETH at the block. Any contract that trusts chain-100 senders through this
  router is exposed; none holding value was found.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.
- 2026-12-09: second reading: step and rotate Groth16 checks, the router's read and execution paths, its timelock role and delay, the chain-100 freeze flag and the receivers of its past chain-100 messages; rated MEDIUM at step 3.
