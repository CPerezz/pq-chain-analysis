---
id: contract-6f55d4fc-bn254-schnorr-authority
format: 2
title: A cross-chain vault accepts BN254 Schnorr signatures from a rotating authority
status: candidate
severity: MEDIUM
justification: A forged BN254 signature could move deposits; the authority itself is handed over the same way.
category: classical-exposure
pattern: PQ-31
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91#code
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
action: Redeploy with a post-quantum authority scheme and have depositors withdraw before moving.
evidence_level: bytecode
checks:
- id: ecadd
  bytecode: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  has: 5661756c743a206563416464206661696c6564
  says: the vault's own revert strings name a BN254 ecAdd step
  for:
  - what
  - evidence-1
- id: ecmul
  bytecode: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  has: 5661756c743a2065634d756c206661696c6564
  says: the vault's own revert strings name a BN254 ecMul step
  for:
  - what
  - evidence-1
- id: sigcheck
  bytecode: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  has: 5661756c743a20696e76616c6964207369676e6174757265
  says: the vault reverts with its own message when a signature check fails
  for:
  - what
  - justification
- id: handover
  bytecode: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  has: 5661756c743a20696e76616c6964207075626c6963206b6579
  says: the vault's own handover path checks a new authority's public key, chained from the previous one
  for:
  - what
  - evidence-2
- id: deposit-tx
  tx: "0x95e55d26b8ccc11d507c84ee118fe9f85738afb3b9348a1e1b559016df3ebe32"
  ok: true
  says: a depositNative call moved 0.001 ETH into the vault
  for:
  - what
- id: token-balance
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: balanceOf(address)(uint256)
  args:
  - "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  is: 10000000000000000000
  says: the vault holds 10 DAI among its deposits
  for:
  - evidence-2
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault's error strings describe BN254 point math feeding a signature check, and a handover chaining one authority's key to the next by the same scheme. Whoever recovers the authority's BN254 discrete log can forge its signature, or forge a handover to install itself.

## Evidence

- [The vault's bytecode](https://etherscan.io/address/0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91#code) carries its own revert strings naming BN254 `ecAdd`/`ecMul` steps and a signature check ("Vault: invalid signature").
- [A deposit](https://etherscan.io/tx/0x95e55d26b8ccc11d507c84ee118fe9f85738afb3b9348a1e1b559016df3ebe32) moved 0.001 ETH in; the vault also holds 10 DAI and smaller USDC amounts at the block.

## Reviewer notes

### Mechanism

Decompiled (heimdall 0.9.2; no verified source, custom Solidity error strings embedded in the runtime bytecode make the mechanism legible without a decompiler). A BN254-point authority ("WITHDRAW_DOMAIN", a stored P/G point pair) signs withdrawals and batch handovers; the contract chains successive authorities by having the current one sign the next one's public key ("Vault: invalid public key" / "Vault: broken handover chain"). This is a Schnorr-style proof-of-knowledge scheme over BN254, not `ecrecover`-based ECDSA.

### Checks

- Header facts at block 26,590,000.
- Ruled out: the contract is not a proxy.

### Questions

- Who runs this vault and what its current authority's public key is (not confirmed from bytecode alone).
- The exact value held across all its deposited tokens.

### History

- 2026-12-09: reported by CPerezz:01a257fe. Created at block 26,511,633, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: moved from PQ-11 to PQ-31 (category classical-exposure) when PQ-31 was widened to signatures over pairing-curve groups; MEDIUM kept (step 3: the fix is a new deployment depositors move to).
