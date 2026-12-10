---
id: beaconlightclient-f3a2baa8-proof-verifier
format: 2
title: Gnosis light client trusts BN254 proofs classical computing forges
status: confirmed
severity: MEDIUM
justification: "A forged proof makes a false Gnosis state root readable; the check is compiled in, so only a new client fixes it."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b"
  name: "BeaconLightClient"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xbd9f6e267906ab82f19646542e0080e569d34a1d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Deploy a light client with a post-quantum proof check and move the adapter and the bridge that reads it to it."
evidence_level: source
checks:
- id: gate
  source: "0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b"
  file: BeaconLightClient.sol
  line: 65
  has: "if (msg.sender != adapterAddress && msg.sender != owner()) {"
  says: only the adapter or the owner may submit an update
  for: [what, evidence-1, notes]
- id: verify
  source: "0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b"
  file: BeaconLightClient.sol
  line: 70
  has: "!verifyUpdate("
  says: an update needs a Groth16 proof to verify
  for: [what, evidence-1]
- id: store
  source: "0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b"
  file: BeaconLightClient.sol
  line: 90
  has: "executionStateRoots[currentIndex] = update.finalizedExecutionStateRoot;"
  says: a verified update stores a new execution state root
  for: [what, evidence-1]
- id: pairing
  source: "0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b"
  file: Verifier.sol
  line: 153
  has: "let success := staticcall(sub(gas(), 2000), 8, _pPairing, 768, _pPairing, 0x20)"
  says: the proof check ends in the BN254 pairing precompile
  for: [what, evidence-1]
- id: owner
  call: "0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b"
  fn: "owner()(address)"
  is: "0xbd9f6e267906ab82f19646542e0080e569d34a1d"
  says: the owner, which also deployed it
  for: [notes]
- id: no-impl-slot
  storage: "0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so no upgrade can change the proof check
  for: [justification, action, notes]
- id: no-admin-slot
  storage: "0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [notes]
- id: no-beacon
  storage: "0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [notes]
- id: no-eip1822
  storage: "0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [notes]
- id: no-zos-impl
  storage: "0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [notes]
- id: no-zos-admin
  storage: "0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [notes]
- id: adapter-pointer
  call: "0xa49edfc120d48403d499de8f510ebc2ed635b56d"
  fn: "DENDRETH_ADDRESS()(address)"
  is: "0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b"
  says: the adapter set on this client points back at it, immutably
  for: [what, evidence-2, notes]
- id: source-chain
  call: "0xa49edfc120d48403d499de8f510ebc2ed635b56d"
  fn: "SOURCE_CHAIN_ID()(uint256)"
  is: 100
  says: the adapter proves and stores Gnosis (chain 100) blocks
  for: [what, evidence-2]
- id: adapter-reads
  source: "0xa49edfc120d48403d499de8f510ebc2ed635b56d"
  file: contracts/adapters/DendrETH/DendrETHAdapter.sol
  line: 134
  has: "if (finalizedBlockHeader == lightClient.finalizedHeaders(i)) {"
  says: the adapter checks its block and receipt proofs against this client's finalized headers
  for: [what, evidence-2, justification]
- id: updated
  call: "0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b"
  fn: "currentIndex()(uint256)"
  is: 0
  says: "no update was ever stored: only the constructor's root"
  for: [what, evidence-2, notes]
- id: adapter-set
  tx: "0xba39a8a4b1819375aff5c448125510dd3a246e98e3c6f41de812c61ddb289c86"
  to: "0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b"
  ok: true
  says: the owner set the adapter once, in block 21,572,095 (2025-01-07)
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: lightClientUpdate stores a state root only after a Groth16 check over BN254 (pairing 0x08) and admits only the owner or the adapter, which points back at this client for Gnosis"
  claims: "0adb70f5d70493b070eb3035002611c25781bfc24d7c395ff70db394779193bc"
related: []
---

## What happens

This light client would keep 32 slots of Gnosis beacon headers and execution state roots for the DendrETH bridge,
but no update was ever stored. An update needs a Groth16 proof over BN254, whose trapdoor lets classical computing
forge one, and the check cannot be changed.

## Evidence

- In the [verified source](https://etherscan.io/address/0xf3a2baa8148b56fac34fc2f4e61b6149ec3e9b4b#code), lightClientUpdate (adapter or owner only) verifies a Groth16 proof ending in the BN254 pairing precompile and stores the execution state root.
- Its [adapter](https://etherscan.io/address/0xa49edfc120d48403d499de8f510ebc2ed635b56d#code) proves Gnosis blocks against this client's headers, though no update was ever stored here, and its pointer to the client is immutable.

## Reviewer notes

### Mechanism

lightClientUpdate (BeaconLightClient.sol 63-93) admits only adapterAddress or owner(), runs verifyUpdate (the inherited
LightClientUpdateVerifier, a snarkJS Groth16 verifier over BN254 with a constant verifying key, ending in pairing
precompile 0x08) and stores the attested header, its slot, the finalized header and the execution state root. The
contract is not a proxy and the verifier is compiled in: the owner can only change adapterAddress
(changeAdapterAddress), so the proof check cannot be replaced. The DendrETHAdapter set on it (0xa49edfc1) has it as an
immutable DENDRETH_ADDRESS: it reads finalizedHeaders(i) and currentIndex() here, proves Gnosis block headers and
receipts (SSZ proofs) and stores block hashes and message hashes under chain 100 for the bridge that reads them. A
forged proof therefore forges a Gnosis block header, then a block hash, then a bridged message. Rated MEDIUM: no
upgrade can fix it, so the fix is a new light client that the adapter and the bridge move to (the #666 ruling on
0x44f8457c, the #870 ruling on the Telepathy clients).

### Checks

- eth_getCode at block 26,588,000: 3,710 bytes
- EIP-1967 implementation and admin, beacon, EIP-1822 and both ZeppelinOS slots empty at block 26,588,000
- Sourcify/Blockscout for 0xf3a2baa8: verified, name BeaconLightClient (source tree contracts/bridge/src/truth/eth)
- Sourcify/Blockscout for 0xa49edfc1: verified, name DendrETHAdapter
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified sources. owner(), currentIndex() and the adapter's three getters at block
  26,588,000.
- Two transactions ever touched this client: its creation and changeAdapterAddress in block 21,572,095 (2025-01-07);
  the adapter has submitted no update to it (currentIndex is 0), so it serves nothing yet.
- The source names no team; the adapter's source imports an Electron library and names a SOURCE_YAHO
  (0xbae4ebbf42815bb9bc3720267ea4496277d60db8, on chain 100), left unset as the project.

### History

- 2026-12-09: filed from issue #415 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: answered the open question for #918: the only reader is the DendrETHAdapter 0xa49edfc1, whose
  immutable DENDRETH_ADDRESS is this client, and it serves Gnosis (chain 100); no update was ever stored in it;
  rated MEDIUM (no upgrade path, only a new deployment the adapter and bridge move to) and the title moved to the
  classical wording its category uses.
