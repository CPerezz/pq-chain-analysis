---
id: slabsecurity-4578694c-slab-passkey
format: 2
title: 'NFT vault second key a quantum attacker could forge with a passkey'
status: confirmed
severity: LOW
justification: 'The passkey only speeds up a withdrawal the holder wallet must send itself; forging it alone moves nothing.'
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4578694cbfd5b3fcf7a861e3f2fbcd5f1da4d9b7"
  name: "SlabSecurity"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4578694cbfd5b3fcf7a861e3f2fbcd5f1da4d9b7#code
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
action: 'Offer a post-quantum second key for protected slabs, and tell holders the passkey adds no quantum protection.'
evidence_level: onchain
checks:
- id: s-keys
  source: '0x4578694cbfd5b3fcf7a861e3f2fbcd5f1da4d9b7'
  file: 'src/SlabSecurity.sol'
  line: 28
  has: 'A slab has up to three keys: (1) the wallet holding the slab, always'
  says: 'the holder wallet is the first key, required to withdraw'
  for:
  - what
  - evidence-1
  - justification
- id: s-passkey
  source: '0x4578694cbfd5b3fcf7a861e3f2fbcd5f1da4d9b7'
  file: 'src/SlabSecurity.sol'
  line: 29
  has: '(2) an optional passkey (WebAuthn P-256, Face ID / Touch ID) the holder registers'
  says: 'the passkey is an optional second key'
  for:
  - what
  - evidence-1
  - justification
  - action
- id: s-two
  source: '0x4578694cbfd5b3fcf7a861e3f2fbcd5f1da4d9b7'
  file: 'src/SlabSecurity.sol'
  line: 38
  has: 'wallet + card) `instantWithdraw` burns it and releases the NFT to any recipient the second key signed'
  says: 'wallet plus passkey release the vaulted NFT at once'
  for:
  - what
  - evidence-1
- id: s-alone
  source: '0x4578694cbfd5b3fcf7a861e3f2fbcd5f1da4d9b7'
  file: 'src/SlabSecurity.sol'
  line: 39
  has: 'With the wallet alone `requestWithdraw` starts a timer'
  says: 'the wallet alone withdraws after a delay'
  for:
  - justification
- id: s-wallet
  source: '0x4578694cbfd5b3fcf7a861e3f2fbcd5f1da4d9b7'
  file: 'src/SlabSecurity.sol'
  lines:
  - 682
  - 683
  has: 'if (msg.sender != holder) revert NotSlabHolder(slabId);'
  says: 'the holder wallet must send the call'
  for:
  - justification
  - what
- id: s-verifier
  source: '0x4578694cbfd5b3fcf7a861e3f2fbcd5f1da4d9b7'
  file: 'src/PasskeyVerifier.sol'
  line: 11
  has: 'precompile at 0x100 when it answers'
  says: 'the passkey check is P-256 WebAuthn through the precompile'
  for:
  - evidence-1
  - notes
- id: s-slabs
  source: '0x5c536feb73f32aca4da8c2024bd9cdaa0c40f4a4'
  file: 'src/MintedSlabs.sol'
  line: 34
  has: 'A protected slab is withdrawn through SlabSecurity (secure mode): at once with the'
  says: 'MintedSlabs releases a protected slab through this contract'
  for:
  - evidence-2
  - what
- id: security
  call: '0x5c536feb73f32aca4da8c2024bd9cdaa0c40f4a4'
  fn: 'SECURITY()(address)'
  is: '0x4578694cbfd5b3fcf7a861e3f2fbcd5f1da4d9b7'
  says: 'MintedSlabs uses this contract as its secure mode'
  for:
  - evidence-2
- id: verifier
  call: '0x4578694cbfd5b3fcf7a861e3f2fbcd5f1da4d9b7'
  fn: 'PASSKEY_VERIFIER()(address)'
  is: '0x47c2fd4e8fa5eaebd023e2bb878d7994ccf5ef77'
  says: 'the passkey verifier this contract calls'
  for:
  - notes
- id: supply
  call: '0x5c536feb73f32aca4da8c2024bd9cdaa0c40f4a4'
  fn: 'totalSupply()(uint256)'
  is: '1'
  says: 'one slab exists'
  for:
  - evidence-3
- id: protected
  call: '0x4578694cbfd5b3fcf7a861e3f2fbcd5f1da4d9b7'
  fn: 'isProtected(uint256)(bool)'
  args:
  - 2
  is: True
  says: 'slab 2 is protected'
  for:
  - evidence-3
- id: setpasskey
  logs: '0x4578694cbfd5b3fcf7a861e3f2fbcd5f1da4d9b7'
  topic: '0xd5c8bb03eec56d2e17df2e8f8995655f44fe290234722fddbdf3a6de4c8974a7'
  from: 26578531
  to: 26578531
  count: 1
  says: 'a SettingsChanged event for slab 2 set a passkey'
  for:
  - evidence-3
- id: settx
  tx: '0xecb081c96ee62db11b8ffcebb1833df9cd399fbfadbe8659e3077482fb74a495'
  to: '0x4578694cbfd5b3fcf7a861e3f2fbcd5f1da4d9b7'
  ok: True
  says: 'the settings change that registered the passkey succeeded'
  for:
  - evidence-3
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: instantWithdraw and rescue require msg.sender to be the slab holder before the P-256 passkey or NFC second key (SlabSecurity); a forged passkey alone moves nothing: LOW"
  claims: "9e830e240d557b1b5c79ce4b1d9912db5b7cf241b7e081975f6d943dab5ba526"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: instantWithdraw and rescue require msg.sender to be the slab holder before the P-256 passkey or NFC second key (SlabSecurity); a forged passkey alone moves nothing: LOW"
  claims: "6f070b870fda964d931d026ff557718320b259c273585541f6396aded1508283"
related: []
---

## What happens

This contract guards NFTs vaulted as slabs. The holder's wallet must send every withdrawal; with a passkey (P-256) as second key it runs at once, with the wallet alone after a delay. A quantum attacker who derives the passkey's key still needs the holder's wallet to move anything.

## Evidence

- The [verified code](https://repo.sourcify.dev/1/0x4578694cbfd5b3fcf7a861e3f2fbcd5f1da4d9b7) requires the holder wallet and takes a P-256 WebAuthn passkey as the second key for an instant withdrawal.
- [MintedSlabs](https://etherscan.io/address/0x5c536feb73f32aca4da8c2024bd9cdaa0c40f4a4#code) uses this contract as its secure mode for protected slabs.
- The one slab is protected, and a [settings change](https://etherscan.io/tx/0xecb081c96ee62db11b8ffcebb1833df9cd399fbfadbe8659e3077482fb74a495) registered a passkey for it.

## Reviewer notes

### Mechanism

instantWithdraw and rescue check msg.sender is the slab holder (_wallet), then a second key: the registered passkey (WebAuthn P-256 through PasskeyVerifier 0x47c2fd4e8fa5eaebd023e2bb878d7994ccf5ef77, precompile 0x100 with OpenZeppelin's Solidity fallback) or the active NFC card (secp256k1). The signed variants accept the holder's ECDSA or ERC-1271 signature instead of the call. With the wallet alone, requestWithdraw waits effectiveDelay (48 hours by default). Settings that weaken protection apply at once with a second key, else after the delay. No owner, no upgrade.

### Checks

- eth_getCode at block 26,590,000: 22,134 bytes, verified on Sourcify as SlabSecurity; not a proxy.
- MintedSlabs 0x5c536feb73f32aca4da8c2024bd9cdaa0c40f4a4 (verified) holds one slab (id 2); SlabSecurity and MintedSlabs hold $0 in priced tokens; the vaulted NFT is not priced.
- Callers: MintedSlabs (constructor and one transfer check); the settings transaction called PasskeyVerifier twice.
- Not established: which team runs it (the source names MINTED; no team statement confirms the project slug); contract.project stays empty, and the card names no team.

### History

- 2026-12-09: filed for task #465: created at block 26,527,283, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: confirmed for #668 by a participant other than the finder (parithosh:01a257ba-645f); the team question is recorded as not established.
