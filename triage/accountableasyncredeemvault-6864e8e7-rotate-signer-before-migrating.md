---
id: accountableasyncredeemvault-6864e8e7-rotate-signer-before-migrating
format: 2
title: "Accountable vault deposits and redemptions wait on the strategy's KYC signer"
status: candidate
severity: "INFORMATIONAL"
justification: "Breaks only if the signer's account takes real code; the strategy can set another."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6864e8e76ee963855a9cf43609db58c571c55fe4"
  name: "AccountableAsyncRedeemVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6864e8e76ee963855a9cf43609db58c571c55fe4#code
  proxy_of:
  copies: 1
  family: "0x20ef691b88e64617a12a902f0cdfb400a2cf1d51109955b659bcf8cd9aff6f68"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The strategy sets another signer with setSigner before the signer's account takes code."
evidence_level: "source"
checks:
- id: verify-signer
  source: "0x6864e8e76ee963855a9cf43609db58c571c55fe4"
  file: src/access/Authorizable.sol
  lines: [54, 84]
  has: "if (!SignatureChecker.isValidSignatureNow(signer_, digest, signature)) revert InvalidSignature();"
  says: an authorized deposit or redemption needs the stored signer's signature over the auth data
  for: [what, evidence-1]
- id: gated
  source: "0x6864e8e76ee963855a9cf43609db58c571c55fe4"
  file: src/vault/AccountableAsyncRedeemVault.sol
  lines: [62, 64]
  has: "onlyAuth(receiver, controller)"
  says: deposit, mint, requestRedeem and redeem are gated by the signature check
  for: [what, evidence-1]
- id: signer-set
  source: "0x6864e8e76ee963855a9cf43609db58c571c55fe4"
  file: src/vault/AccountableVault.sol
  lines: [235, 237]
  has: "function setSigner(address signer_) public override(IAuthorizable, Authorizable) onlyStrategy {"
  says: only the strategy can set the signer, so the path is reopenable
  for: [justification, action]
- id: signer-zero
  call: "0x6864e8e76ee963855a9cf43609db58c571c55fe4"
  fn: signer()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: the signer is unset at the block, so no signature can pass today
  for: [what, justification]
- id: supply-zero
  call: "0x6864e8e76ee963855a9cf43609db58c571c55fe4"
  fn: totalSupply()(uint256)
  is: "0"
  says: no shares exist at the block
  for: [justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault's deposits, mints and redemptions carry a transaction-auth signature from the signer the strategy stores, checked with ecrecover through ERC-1271. A signer whose account takes real code is no longer recovered, so user deposits and redemptions stop until the strategy sets another signer. At the block the signer is unset and no shares exist, so the signed path is dormant until the strategy opens it.

## Evidence

- [Authorizable](https://etherscan.io/address/0x6864e8e76ee963855a9cf43609db58c571c55fe4#code) checks each deposit or redemption against the stored signer's signature; [setSigner](https://etherscan.io/address/0x6864e8e76ee963855a9cf43609db58c571c55fe4#code) is the strategy's rotation.

## Reviewer notes

### Mechanism

The vault's deposit, mint, requestRedeem and redeem are wrapped in onlyAuth(receiver, controller), which in AccountableVault calls _isVerified or _areVerified; in KYC permission mode those reach Authorizable._verify, which hashes the TxAuthData (call data, contract, account, nonce, block expiry) and requires SignatureChecker.isValidSignatureNow(signer_, digest, signature). setSigner is overridden to onlyStrategy and only in KYC mode. The strategy can still move funds itself (lockAssets, releaseAssets, forceTransferShares), so a dead signer delays users rather than locking the vault. At the block signer() is zero and totalSupply() is zero, so no signed path runs today; a live strategy key can set a signer and reopen it, so the finding is dormant, not closed. Under EIP-8151 a signer with real code stops recovering; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 308 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x20ef691b`, 1 address of the sweep runs this code. A same-project vault of another code family was settled as not affected at the same state on #534 (row 292).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
