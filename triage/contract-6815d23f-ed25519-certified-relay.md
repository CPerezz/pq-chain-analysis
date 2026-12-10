---
id: contract-6815d23f-ed25519-certified-relay
format: 2
title: A cross-chain fact store trusts a committee of ECDSA keys
status: candidate
severity:
justification:
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x82144e003d7c24e733f5ed77ed7dc6e1d38351e1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last: 2026-12-07
impact:
action:
evidence_level: bytecode
checks:
- id: ed25519-lib
  bytecode: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  has: 8508787a2656c153719e4d7af79bc1b5eb209cab
  says: the contract embeds the address of a standalone Ed25519 library (BasePointMultiply, ecPow128)
  for:
  - what
  - notes
- id: register-gate-admin
  call: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  data: "0xf660ab910000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x82144e003d7c24e733f5ed77ed7dc6e1d38351e1"
  is: ""
  says: this one address can register a new source (bind an Ed25519-certified feed)
  for:
  - admin
  - notes
- id: register-gate-stranger
  call: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  data: "0xf660ab910000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Unauthorized source registration"
  says: anyone else is refused
  for:
  - notes
- id: admin-eoa
  code: "0x82144e003d7c24e733f5ed77ed7dc6e1d38351e1"
  is: empty
  says: the registering address is a key, not a contract
  for:
  - notes
- id: relayer-nonce
  nonce: "0xf28f8a9ab84499424324fb8e43f04ca8f8d533d8"
  min: 1572
  says: a single relayer key has posted every one of this contract's certified calls
  for:
  - notes
- id: signer-check
  bytecode: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  has: 5369676e65722061646472657373206d69736d617463682e
  says: 'the contract compares each recovered signer with a bound address ("Signer address mismatch.")'
  for:
  - what
  - evidence-1
- id: bindings
  tx: "0x653125ab119f51fbcf46bcbe7dc3b981f4b9afdf2fc1dd26bce4338680092b1f"
  ok: true
  says: sixteen Ed25519 identities were bound to secp256k1 addresses in one transaction
  for:
  - what
  - evidence-2
  - notes
- id: facts-call
  tx: "0x2ab6f38b6804088b4aec99ec96738c99a48230bf3e1ac2a046815e3ef30abf21"
  to: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  ok: true
  says: a facts call carrying eleven secp256k1 signatures succeeded
  for:
  - evidence-2
  - notes
- id: target-empty
  code: "0x7d67a4613a9823858017c269b5ec1d096761b73f"
  is: empty
  says: the contract a certified fact names as its target has no code
  for:
  - notes
- id: lyquor-tag
  bytecode: "0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2"
  has: 6c7971756f725f72656d6f74655f65766d5f7631
  says: the code carries the domain tag lyquor_remote_evm_v1
  for:
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25e73-e6f5-77ac-8777-939d973e31fb, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer-check, bindings and facts-call show facts signed by a bound secp256k1 committee; ed25519 only binds identities; the consumer question stays open"
  claims: "44df1393645ea7d8af99c3006761981b04821655eedb05a8a55856fb00977a51"
related: []
---

## What happens

This contract stores "facts" from other chains once enough members of a committee sign them. Each member's Ed25519 identity is bound to a secp256k1 address, and each fact signature is recovered with ecrecover and matched to it. A quantum computer that recovers enough members' keys can forge facts.

## Evidence

- [The contract](https://etherscan.io/address/0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2#code) recovers each signer of a fact and refuses one that does not match its bound address.
- [Sixteen identities](https://etherscan.io/tx/0x653125ab119f51fbcf46bcbe7dc3b981f4b9afdf2fc1dd26bce4338680092b1f) were bound in one transaction; [a facts call](https://etherscan.io/tx/0x2ab6f38b6804088b4aec99ec96738c99a48230bf3e1ac2a046815e3ef30abf21) carried eleven signatures.

## Reviewer notes

### Mechanism

Unverified; read from heimdall 0.9.2 output and disassembly. 0xa7be2024 binds an Ed25519 identity to a secp256k1 address once, checked by the Ed25519 library 0x8508787a (Ed25519 is used only there). `facts` (0xeddfc069) recovers each signer with ecrecover and compares it with the bound address ("Signer address mismatch."); committee changes arrive as facts (epochs). `registerSource` (0xf660ab91), gated to the key 0x82144e00, only adds sources. The contract has no CALL opcode: it moves no value and calls nothing; `getConfig`, `getConfigHash` and `getEpoch` read facts back for whatever trusts them. The code carries Lyquor domain tags (lyquor_remote_evm_v1), a lead to the team, not a name.

### Checks


- eth_getCode at block 26,590,000: 13,618 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer (not a proxy); `registerSource` is gated to 0x82144e00… instead, backed by the `register-gate-admin`/`register-gate-stranger` checks
- Sourcify/Blockscout for 0x6815d23f12d3fa2ddc0fccb95e0acbacab8ac6f2: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the contract holds no ETH and no priced token; it moves no value itself. The fact read in a sample names a target with no code, and Blockscout shows no contract reading this one.
- The vote threshold is not established.

### Questions

- Which contract on Ethereum acts on these facts, if any? Without one, nothing moves value or gates a user action through this check; severity, impact and action wait on it.

### History

- 2026-12-10: checked by casparschwa (#1048): facts are signed by a committee of secp256k1 keys (Ed25519 only binds identities), so PQ-4 became PQ-5 and the text was corrected; no consumer was found. Other addresses of the same registrar are in use (0x06555306, 0x45cc82ca, 0x034e1443) and are not filed. Stays a candidate.
- 2026-12-09: reported by CPerezz:01a257fe. Created at block 26,469,849, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
