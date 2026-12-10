---
id: contract-86b1a2e2-voucher-voided-by-migration
format: 2
title: Rent channel vouchers stop paying a payee after the payer takes code
status: candidate
severity: MEDIUM
justification: A payee who delivered against a voucher loses it if the payer's account takes real code; an upgrade fixes it.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10#code
  proxy_of: "0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the channels to ask the voucher signer's account through ERC-1271, and settle open vouchers before migrating.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  says: the proxy's EIP-1967 slot names the channels 0x082c2006
  for: [what]
- id: recover
  bytecode: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  has: '7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0841161493f579160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa15'
  says: settle and close recover the voucher signer with ecrecover, s bound checked, full gas
  for: [what, evidence-1]
- id: settle-sel
  selector: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  fn: settle(address,uint256,bytes)
  says: the channels dispatch settle, which takes a signed voucher
  for: [what, evidence-2]
- id: close-sel
  selector: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  fn: close(address,uint256,bytes)
  says: and close, which also takes a signature
  for: [what, justification]
- id: voucher-sel
  selector: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  fn: voucherDigest(address,uint256,uint256)
  says: the voucher is an EIP-712 digest of the channel, amount and nonce
  for: [what, evidence-1]
- id: no-1271
  bytecode: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  has: '1626ba7e'
  absent: true
  says: no ERC-1271 selector appears
  for: [what, justification]
- id: no-1271-shift
  bytecode: '0x082c20063b72a848cdddbbf7b5d47a2dd3df6afc'
  has: '630b135d3f60e11b'
  absent: true
  says: nor is that selector built by a shift
  for: [what]
- id: admin
  storage: '0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000042166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  says: the proxy's admin slot names 0x42166ee1, which can upgrade it
  for: [justification, action]

sources:
- who: "skylenet:T-01a26175-b6fd-7519-8dd3-1d0c1687ffc0"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Rent's channels pay a payee against a voucher the payer signs. settle and close recover the voucher signer with ecrecover (pc 0x4918) and pay out; the payee has already delivered. If the payer's account takes real code before settlement, the voucher stops recovering and the payee is not paid.

## Evidence

- [The channels](https://etherscan.io/address/0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10#code) recover the voucher signer with ecrecover at pc 0x4918 in settle and close, and never call ERC-1271.
- [settle](https://etherscan.io/address/0x86b1a2e2ba0c7bb8325c8e2e178e8db4d6d5fc10#writeContract) pays against a signed voucher whose digest voucherDigest builds.

## Reviewer notes

### Mechanism

The proxy 0x86b1a2e2 delegatecalls 0x082c2006 (EIP-1967 slot). The channels hold a balance per (payer, payee) in channelOf (0xe67ca677) and a bond. settle (0x1c8cbdc9) takes the payer, an amount and a 65-byte voucher, rebuilds the EIP-712 digest with voucherDigest (0x820cf183) and recovers v, r, s at 0x4918 with the OZ ECDSA tryRecover; close (0x579f5b62) checks a signature the same way. Both then pay out of the channel. No branch reads the signer's code size or calls ERC-1271.

### Checks

- Header facts at block 26,590,000; row 429 of the post-snapshot proxy rows (#524), family 0x6d24f3c6.
- The proxy is upgradeable by the admin contract 0x42166ee1; the implementation 0x082c2006 is unverified.
- eth_getCode at block 26,590,000: proxy 794 bytes, implementation 18,816 bytes
- Sourcify/Blockscout for 0x86b1a2e2 and 0x082c2006: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### Questions

Who must sign close, and whether the channel's CLAIM_WINDOW lets the payer take its balance alone: this card reads both payout paths as needing the payer's voucher, which is what makes the payee's reliance real.

### History

- 2026-12-10: judged from the runtime bytecode at block 26,590,000 (task #561).
