---
id: operatorvault-f5c3485c-settlement-attestation-signers
format: 2
title: Vault settlements trust a 2-of-2 NAV attestation from two stored signer keys
status: confirmed
severity: LOW
justification: Forging both keys settles false epochs; the operator admin replaces both by a call.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  name: "OperatorVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164#code
  proxy_of:
  copies: 1
  family: "0x4b13c2cd4309f341a439525a36c0fb83c5a53b2b9589887b054ed518d18a32d1"
  upgradeable:
  admin: "0x8b8b06fef9da683c10ba10023ed06fd7723fdbf2"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the operator admin able to replace both signers by a call before either key's account takes code.
evidence_level: source
checks:
- id: verify-src
  source: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  file: contracts/v3/filler/vault/libraries/VaultPolicy.sol
  lines: [673, 677]
  has: "!VaultLib.isSigner(src.strategySigner(), digest, strategySignature)"
  says: an epoch settles only on a NAV attestation signed by both the stored strategy and risk signers
  for: [what, evidence-1, justification]
- id: recover-src
  source: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  file: contracts/v3/filler/vault/libraries/VaultLib.sol
  lines: [192, 199]
  has: "(address recovered, ECDSA.RecoverError recoveryError,) = ECDSA.tryRecover(hash, signature);"
  says: both signatures recover with ecrecover, no ERC-1271 path for the two roles
  for: [what, justification]
- id: setter-src
  source: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  file: contracts/v3/filler/vault/OperatorVault.sol
  lines: [565, 575]
  has: "function setStrategySigner(address next) external onlyOperatorAdmin {"
  says: the operator admin replaces the strategy signer by a call and proposes the risk signer with a delay
  for: [justification, action, evidence-2]
- id: signers
  call: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  fn: strategySigner()(address)
  is: "0xb3d79f72a904b81786d25808c4d9be8c8bf9bbb6"
  says: the stored strategy signer at the block
  for: [what]
- id: risk-signer
  call: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  fn: riskSigner()(address)
  is: "0x9bc2f7601f22ffa95bd9ddbf9bc11d06f54b32a3"
  says: the stored risk signer at the block
  for: [what]
- id: opadmin
  call: "0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164"
  fn: operatorAdmin()(address)
  is: "0x8b8b06fef9da683c10ba10023ed06fd7723fdbf2"
  says: the operator admin that can replace both signers
  for: [admin, justification]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-5
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: epochs settle only on attestations both stored signers recover with ecrecover (verify-src, recover-src, signers, risk-signer); the operator admin replaces them (setter-src, opadmin)"
  claims: "0d9cc55837e30990a72c8e50669d691f6605d3b946c301bbe0b6e926275c27a5"
related: []
---

## What happens

This OperatorVault settles redemption and deposit epochs against a NAV attestation that both a stored strategySigner and a stored riskSigner must sign with ECDSA. Forging both keys settles false prices; the operator admin can replace each signer by a call.

## Evidence

- [verifyAttestation](https://etherscan.io/address/0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164#code) requires both signatures to recover to the stored signers.
- [setStrategySigner](https://etherscan.io/address/0xf5c3485cbfc91f78a3ccc0aa08b0900aa7b71164#code) replaces a signer by the operator admin's call.

## Reviewer notes

### Mechanism

A standalone OperatorVault (verified source, no proxy). Epoch settlements (settleRedeemEpoch, line 384; deposits, line 278) call _verifiedLiveNav (line 1002), which calls VaultPolicy.verifyAttestation (VaultPolicy.sol lines 658-678): the attestation binds the vault, chain, epoch and window, and both VaultLib.isSigner checks (VaultLib.sol lines 192-199, ECDSA.tryRecover against the stored keys, contract-signature validation explicitly not performed) must pass. At the block the two keys are set and the operator admin is 0x8b8b06fef9da683c10ba10023ed06fd7723fdbf2. A forger of both keys attests any price and settles epochs on it; the shares also carry a solmate permit beside transfer, a further signed shortcut that only stops for a migrating holder.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.
- Rating: the fix is one operator admin's call (LOW).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
