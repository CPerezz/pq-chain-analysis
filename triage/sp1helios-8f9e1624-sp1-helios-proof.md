---
id: sp1helios-8f9e1624-sp1-helios-proof
format: 2
title: LUKSO light client on Ethereum trusts BN254 proofs classical computing forges
status: candidate
severity: MEDIUM
justification: "A forged proof stores a false LUKSO header; the verifier is fixed, so a fix is a new client and adapter."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  name: "SP1Helios"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xda7cbaf8ba296fed36344f3102b4394cc75d295c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action: "Deploy a LUKSO light client with a post-quantum proof check, and move the Hashi adapter and its readers to it."
evidence_level: source
checks:
- id: update-open
  source: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  file: src/SP1Helios.sol
  line: 95
  has: "function update(bytes calldata proof, bytes calldata publicValues) external {"
  says: anyone may submit an update; there is no caller check
  for: [what, evidence-1]
- id: verify
  source: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  file: src/SP1Helios.sol
  line: 103
  has: "ISP1Verifier(verifier).verifyProof(heliosProgramVkey, publicValues, proof);"
  says: an update needs an SP1 proof to pass the stored verifier
  for: [what, evidence-1]
- id: store
  source: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  file: src/SP1Helios.sol
  line: 109
  has: "headers[po.newHead] = po.newHeader;"
  says: a verified update stores a new header from the proof's public values
  for: [what, evidence-1]
- id: verifier
  call: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  fn: "verifier()(address)"
  is: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  says: the verifier is Succinct's SP1 Groth16 gateway, whose open route ends in a BN254 Groth16 check
  for: [what, evidence-1, justification]
- id: verifier-set-once
  source: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  file: src/SP1Helios.sol
  line: 88
  has: "verifier = params.verifier;"
  says: only the constructor writes the verifier
  for: [justification, notes]
- id: vkey-setter
  source: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  file: src/SP1Helios.sol
  line: 153
  has: "function updateHeliosProgramVkey(bytes32 newVkey) external onlyGuardian {"
  says: the guardian can replace the program key, not the verifier
  for: [justification, notes]
- id: guardian
  call: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  fn: "guardian()(address)"
  is: "0xda7cbaf8ba296fed36344f3102b4394cc75d295c"
  says: the guardian
  for: [notes, admin]
- id: guardian-eoa
  code: "0xda7cbaf8ba296fed36344f3102b4394cc75d295c"
  is: empty
  says: the guardian is an account without code
  for: [notes]
- id: source-chain
  call: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  fn: "SOURCE_CHAIN_ID()(uint256)"
  is: 42
  says: the client follows LUKSO (chain 42)
  for: [what, evidence-1]
- id: head
  call: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  fn: "head()(uint256)"
  is: 4937568
  says: the latest LUKSO slot the client holds
  for: [notes]
- id: adapter-pointer
  call: "0xc039e9a0668250c79692db06889ceaf380578c6e"
  fn: "SP1_HELIOS_ADDRESS()(address)"
  is: "0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be"
  says: Hashi's SP1 Helios adapter reads this client, fixed at deployment
  for: [what, evidence-2]
- id: adapter-reads
  source: "0xc039e9a0668250c79692db06889ceaf380578c6e"
  file: contracts/adapters/SP1Helios/SP1HeliosAdapter.sol
  line: 90
  has: "bytes32 header = ISP1LightClient(SP1_HELIOS_ADDRESS).headers(slot);"
  says: the adapter proves LUKSO block hashes and messages against this client's headers
  for: [what, evidence-2]
- id: adapter-stores
  source: "0xc039e9a0668250c79692db06889ceaf380578c6e"
  file: contracts/adapters/SP1Helios/SP1HeliosAdapter.sol
  line: 86
  has: "_storeHash(SOURCE_CHAIN_ID, messageId, messageHash);"
  says: the adapter stores LUKSO message hashes for Hashi's readers
  for: [what, evidence-2]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related:
- sp1verifiergateway-397a5f7f-sp1-gateway-route
- beaconlightclient-582c6c37-proof-verifier
---

## What happens

This contract keeps LUKSO block headers on Ethereum for Hashi's adapter, which proves LUKSO messages against them. Anyone may add a header with a proof Succinct's gateway checks with Groth16 over BN254. An attacker with classical computing and the setup's trapdoor forges one: a false header.

## Evidence

- [update](https://etherscan.io/address/0x8f9e162480ccc831ee2b038a14ef6b1b4f12d5be#code) stores a header once the proof passes the fixed verifier, Succinct's [Groth16 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code).
- [Hashi's adapter](https://etherscan.io/address/0xc039e9a0668250c79692db06889ceaf380578c6e#code) proves LUKSO block hashes and messages against this client's headers.

## Reviewer notes

### Mechanism

update (SP1Helios.sol 95-140) is open to any caller: it decodes the public values, calls verifyProof on the stored verifier with the program key (103), then writes the new head, header and execution state root (105-113). The verifier is the SP1 Groth16 gateway 0x397a…da9b, written only in the constructor (88); its open v6.1.0 route runs Groth16 over BN254, so with the setup trapdoor any program key and public values pass (see the gateway's card). The guardian, an account without code, can only replace the program key (153). SP1HeliosAdapter 0xc039…8c6e reads headers from this client, fixed at deployment, and stores LUKSO block hashes and Yaho message hashes for Hashi (40-50, 62-86). The program also checks LUKSO's sync committee BLS signatures, so a forged committee signature passes in an honest proof too; that is a separate pattern for a separate entry.

### Checks

- Block 26,588,000: code, the verifier, guardian, source chain and head through the client; the adapter's pointer and source chain; the guardian has no code.
- The head is LUKSO slot 4,937,568, about April 2025 by LUKSO's 12-second slots: nobody has added a header since then, but update stays open to anyone.
- Not read: which Hashi readers trust this adapter, and what they release.

### Questions

- Which contracts on Ethereum act on this adapter's LUKSO hashes (Hashi's readers, a LUKSO bridge), and what value do they release? That decides `impact` and `value.whose`.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-12: judged by parithosh:01a25a43-beea for #2048 (proposed MEDIUM: the verifier is fixed, so a fix is a new client and adapter, as for the DendrETH client's card).
