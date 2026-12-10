---
id: contract-5b5ec220-rotate-signer-before-migrating
format: 2
title: Passkey wallet's secondary ECDSA key stops counting if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the secondary key's account takes real code; the wallet can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  code: bytecode
  code_url: https://etherscan.io/address/0x5b5ec220037eaa52d026e731dd3a37b888eecc7e#code
  proxy_of: '0xeca8076dd2f67e408daf89196a322d9459f25dd4'
  copies: 3
  family: 83cdbd4ac0c11c397c537cff6d132eac
  upgradeable: 'yes'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the secondary signer with updateSecondarySigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: entrypoint
  call: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the wallet trusts ERC-4337 EntryPoint v0.6
  for:
  - what
- id: signer
  call: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  fn: secondarySigner()(address)
  is: '0x7dbee31f35260789c9c526598d1b9a8d3a1b403a'
  says: the stored secondary ECDSA key at the block
  for:
  - evidence-1
  - what
- id: passkey
  call: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  data: '0xcedf9e03'
  is: '0xc87b6ac83aa6c18e652c18b9ab87c24c8fa175fbd429b3c76acdfd739964f0afb22d207703161e67981179f9b59fcf1692f7c7cac30e9a617ab0a096eacdb56f'
  says: passkeyPublicKey() returns the wallet's P-256 public key
  for:
  - what
- id: p256
  bytecode: '0xeca8076dd2f67e408daf89196a322d9459f25dd4'
  has: 73c2b78104907f722dabac4c69f826a522b2754de45afa
  says: the passkey path staticcalls the P-256 verifier 0xc2b78104, not ecrecover
  for:
  - what
- id: ecdsa-path
  bytecode: '0xeca8076dd2f67e408daf89196a322d9459f25dd4'
  has: 6003805460ff191660011790555f5460101c
  says: the 65-byte branch sets the secondary-signer flag in slot 3 and loads the stored secondary signer from slot
    0
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xeca8076dd2f67e408daf89196a322d9459f25dd4'
  has: 60015afa
  says: the code staticcalls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: rotate-self
  call: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  data: '0x94bac241000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  is: 0x
  says: updateSecondarySigner succeeds when the wallet calls itself
  for:
  - action
  - evidence-3
  - justification
  - what
- id: rotate-other
  call: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  data: '0x94bac241000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7dbee31f35260789c9c526598d1b9a8d3a1b403a'
  reverts_with: only passkey owner
  says: any other caller, the secondary key's own address included, is refused
  for:
  - action
  - evidence-3
  - what
- id: rotate-via-op
  call: '0x5b5ec220037eaa52d026e731dd3a37b888eecc7e'
  data: '0xb61d27f60000000000000000000000005b5ec220037eaa52d026e731dd3a37b888eecc7e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000002494bac241000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: 0x
  says: an operation run by the EntryPoint can make the wallet call updateSecondarySigner on itself
  for:
  - action
  - justification
  - what
- id: registry-ok
  call: '0x96b47fb025fe2cdc18a64e18248d7d01113c04bc'
  data: '0x6e573eee0000000000000000000000005b5ec220037eaa52d026e731dd3a37b888eecc7e0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000002494bac241000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the registry allows the wallet's call to updateSecondarySigner on itself, also in secondary-signer mode
  for:
  - action
- id: signer-nonce
  nonce: '0x7dbee31f35260789c9c526598d1b9a8d3a1b403a'
  is: 0
  says: the secondary key has never sent a transaction
  for:
  - notes
- id: signer-code
  code: '0x7dbee31f35260789c9c526598d1b9a8d3a1b403a'
  is: empty
  says: the secondary key's account has no code at the block
  for:
  - notes
- id: op-tx
  tx: '0xff0e9c6103c27fa1dffd3a77ea9ae53993d329f3246cc27a8da1a89b8878a384'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: the handleOps transaction carrying the wallet's operation succeeded
  for:
  - evidence-2
- id: op-log
  logs: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0x6b77fbfe053969125f589a84e8419edb80c68d08f3325ef7e0b7d46ed9e6b3e8'
  - '0x0000000000000000000000005b5ec220037eaa52d026e731dd3a37b888eecc7e'
  from: 24332485
  to: 24332485
  count: 1
  has: '00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: the EntryPoint reports this wallet's operation, nonce 0, as successful
  for:
  - evidence-2
- id: op-sig
  call: '0x0000000000000000000000000000000000000001'
  data: '0x03a48d4391fd41260c7fb89a83d90c1a7a0fe81e382b8f29aa8cac4574d48c95000000000000000000000000000000000000000000000000000000000000001b77c01f100fefaa29aed2cf6bca92e6c241d83f859e87389596b027149218ca0b519a5cda3d6f1386b53cf5e500dbfcda6fe19b79e45019e6e1287f0b63a056bd'
  is: '0x0000000000000000000000007dbee31f35260789c9c526598d1b9a8d3a1b403a'
  says: the operation's 65-byte signature, over the eth-signed userOpHash 0x6b77fbfe..., recovers the stored secondary
    key
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5b5ec220, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x5b5ec220 is an unverified ERC-4337 passkey wallet that also accepts
    a 65-byte ECDSA signature from a stored secondary signer 0x7dbee31f (no code, never sent a transaction), checked
    with ecrecover only and no ERC-1271; that key stops counting if its account takes real code, while the passkey
    (a P-256 verifier with code) keeps working. updateSecondarySigner can be called by the wallet itself through
    an EntryPoint operation, so either key can rotate it first: PQ-17 migration notice, INFORMATIONAL. Who holds
    the secondary key stays an open question, so it stays a candidate. The refuter agreed with no objections. No
    corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at the block: 65-byte path ecrecovers against stored secondarySigner 0x7dbee31f, passkey path uses P-256, and updateSecondarySigner works only via the wallet itself."
  claims: "fe6e8269e52a83e1c3e742c00e16f2330508bbec689110986ff0876455529653"
related: []
---

## What happens

This ERC-4337 wallet accepts operations signed by its passkey or by one stored secondary ECDSA key. If that key's account takes real code, its signatures stop counting here; the passkey still signs. The wallet replaces the key by calling updateSecondarySigner on itself.

## Evidence

- The [wallet code](https://etherscan.io/address/0xeca8076dd2f67e408daf89196a322d9459f25dd4#code) recovers a 65-byte signature with ecrecover and compares it with the stored secondary signer.
- An [operation](https://etherscan.io/tx/0xff0e9c6103c27fa1dffd3a77ea9ae53993d329f3246cc27a8da1a89b8878a384) of this wallet signed with the secondary key succeeded on 28 January 2026.
- updateSecondarySigner on the [wallet](https://etherscan.io/address/0x5b5ec220037eaa52d026e731dd3a37b888eecc7e#code) reverts with 'only passkey owner' unless the wallet calls itself.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified code at 0xeca8076d (read from the bytecode with a decompiler and the disassembly). validateUserOp (0x3a871cdd), callable only by EntryPoint v0.6, branches on the signature length. A 65-byte signature sets a flag in slot 3 to 1, loads secondarySigner from slot 0 (bits 16-175), recovers the eth-signed userOpHash with ecrecover (precompile 0x01, all gas forwarded) and compares; any other signature clears the flag and is checked as a WebAuthn passkey: SHA-256 and a staticcall to the P-256 verifier 0xc2b78104. execute and executeBatch, callable only by EntryPoint, ask the registry 0x96b47fb0 whether a target is whitelisted when the flag is set; at the block the registry answers true for a call by the wallet to itself. updateSecondarySigner (0x94bac241) requires msg.sender to be the wallet and writes the new key. So a passkey-signed operation, or one signed by the secondary key itself, can replace the key. The operation in the cited transaction (userOpHash 0x6b77fbfe…) carries a 65-byte signature that recovers 0x7dbee31f, the stored key, and its UserOperationEvent reports success.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: a fixed gas amount: every call in the code, the ecrecover staticcall included, forwards GAS (60015afa).
- Ruled out: an ERC-1271 path for a secondary key with code: the recovered address is only compared with the stored key.
- Ruled out: a lock of funds: the passkey path does not use ecrecover and keeps working, so the wallet's money stays reachable.
- Ruled out: a key already unusable: the secondary key 0x7dbee31f has no code and has never sent a transaction at the block.
- Ruled out: a fault that breaks by itself: no replay is listed for this code, and the account was not called in the 90 days to the block.

### Questions

- Who holds the secondary key 0x7dbee31f35260789c9c526598d1b9a8d3a1b403a: the wallet's user, or the service whose factory (0xd4cb158f…) deployed the wallet and set it at creation?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
