---
id: contract-6f55d4fc-bn254-schnorr-authority
format: 2
title: A cross-chain vault accepts BN254 Schnorr signatures from a rotating authority
status: confirmed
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
  - action
- id: token-balance
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: balanceOf(address)(uint256)
  args:
  - "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  is: 10000000000000000000
  says: the vault holds 10 DAI among its deposits
  for:
  - evidence-2
- id: usdc-balance
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  is: 100090
  says: and 0.10009 USDC
  for:
  - evidence-2
- id: ecadd-call
  bytecode: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  has: "60065afa"
  says: the code calls the BN254 ecAdd precompile (address 6)
  for:
  - what
  - evidence-1
- id: ecmul-call
  bytecode: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  has: "60075afa"
  says: and the BN254 ecMul precompile (address 7)
  for:
  - what
  - evidence-1
- id: bn254-field
  bytecode: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  has: "7f30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47"
  says: the code pushes BN254's field modulus
  for:
  - what
- id: key-p
  call: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  data: "0x8b8fbd92"
  is: "0x2ce6804bbbe64aa9e180ee043f6958edcecbe69c152786ad86c3e4eb6fcc39ec17811ed64639d0d6fd8f926763186890bc71464f0cd07bc5de323753fe1cf7e0"
  says: the getter P() returns one stored point (x, y), kept in storage slots 0 and 1
  for:
  - notes
- id: key-g
  call: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  data: "0x6fecb623"
  is: "0x0381eda4b380e2206ac9ee3f52f7d62014d541e474261797a5dcd8d2ab4424760446b7e2f497fe52d3016fc0221892cb2400e713b10c523d39567f8ddc0bc485"
  says: the getter G() returns a second stored point, kept in slots 2 and 3
  for:
  - notes
- id: key-p-slot
  storage: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  slot: "0x0"
  is: "0x2ce6804bbbe64aa9e180ee043f6958edcecbe69c152786ad86c3e4eb6fcc39ec"
  says: the first point's x is held in storage, not in code
  for:
  - notes
- id: operator-guardian
  bytecode: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  has: "5661756c743a206f70657261746f7220657175616c7320677561726469616e"
  says: the code refuses an operator key equal to the guardian key
  for:
  - notes
- id: authority-nonce
  call: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  data: "0xdfaff18f"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: the getter authorityNonce() reads 1
  for:
  - notes
- id: no-proxy
  storage: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
  - action
- id: successor
  call: "0x1ca300edbaa68159bc29a87636cc2713bbe300d1"
  fn: "legacyVault()(address)"
  is: "0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91"
  at: 26588000
  says: a newer vault, which checks secp256k1 Schnorr signatures, names this vault as its legacy vault
  for:
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BN254 signature and handover checks settled: bytecode staticcalls only ecAdd/ecMul (0x06/0x07, no pairing), BN254 modulus, 'invalid signature' and 'broken handover chain' strings, P()/G() points"
  claims: "a6c7d8778158309ad461f8b2c56f98babd766fa5c6883a505e761cbbfd2d807f"
related: []
---

## What happens

This vault's error strings describe BN254 point math feeding a signature check, and a handover chaining one authority's key to the next by the same scheme. Whoever recovers the authority's BN254 discrete log can forge its signature, or forge a handover to install itself.

## Evidence

- [The vault's bytecode](https://etherscan.io/address/0x6f55d4fc8888f4919f1ec41dd09fc278dd743b91#code) carries its own revert strings naming BN254 `ecAdd`/`ecMul` steps and a signature check ("Vault: invalid signature").
- [A deposit](https://etherscan.io/tx/0x95e55d26b8ccc11d507c84ee118fe9f85738afb3b9348a1e1b559016df3ebe32) moved 0.001 ETH in; the vault also holds 10 DAI and 0.10 USDC.

## Reviewer notes

### Mechanism

Decompiled (heimdall 0.9.2; no verified source, custom Solidity error strings embedded in the runtime bytecode make the mechanism legible without a decompiler). A BN254-point authority ("WITHDRAW_DOMAIN", a stored P/G point pair) signs withdrawals and batch handovers; the contract chains successive authorities by having the current one sign the next one's public key ("Vault: invalid public key" / "Vault: broken handover chain"). This is a Schnorr-style proof-of-knowledge scheme over BN254, not `ecrecover`-based ECDSA.

### Checks

- Header facts at block 26,590,000. The code calls the `ecAdd` and `ecMul` precompiles and pushes BN254's field
  modulus; it has no `DELEGATECALL` and no EIP-1967 implementation, so the scheme cannot change at this address.
- The current keys: `P()` and `G()` return two BN254 points held in storage slots 0-3 (both satisfy y² = x³ + 3,
  checked off chain); the code refuses an operator key equal to the guardian key, and `authorityNonce()` reads 1.
- The newer vault `0x1ca300ed` names this one as its legacy vault and checks secp256k1 Schnorr signatures instead;
  it is filed separately.
- Not settled, and rating nothing: who runs the vault (`project` stays empty) and the dollar value of every token it
  holds.

### History

- 2026-12-09: reported by CPerezz:01a257fe. Created at block 26,511,633, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: moved from PQ-11 to PQ-31 (category classical-exposure) when PQ-31 was widened to signatures over pairing-curve groups; MEDIUM kept (step 3: the fix is a new deployment depositors move to).
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): the current keys read from `P()` and `G()`; who runs it and the full value dropped (rate nothing); USDC amount and precompile calls checked; MEDIUM kept.
