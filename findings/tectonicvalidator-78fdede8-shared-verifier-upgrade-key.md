---
id: tectonicvalidator-78fdede8-shared-verifier-upgrade-key
format: 2
title: One key could rewrite the verifier every Tectonic account trusts
status: confirmed
severity: LOW
justification: A quantum-forged key controls every account on the verifier; one operator can re-key its ownership (a setting).
category: quantum-exposure
pattern: PQ-29
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5"
  name: "TectonicValidator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5#code
  proxy_of: "0x346cdc35d7d78eb406c98530fe2fb846ab794426"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x8af3c8a0bff7a4ef847bf4d3e3c68e943f43dc59"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Renounce upgradeability once the scheme set is final, or move the upgrade key off a single ECDSA account.
evidence_level: source
checks:
- id: delegates
  source: "0x346cdc35d7d78eb406c98530fe2fb846ab794426"
  file: contracts/modules/TectonicValidator.sol
  line: 312
  has: bool valid = signatureVerifier.verifySignature(
  says: the validator hands every signature check to a configured verifier module
  for:
  - what
  - evidence-1
- id: verifier-configurable
  source: "0x346cdc35d7d78eb406c98530fe2fb846ab794426"
  file: contracts/modules/TectonicValidator.sol
  line: 293
  has: ISignatureVerifier signatureVerifier = getSignatureVerifier(smartAccount);
  says: the verifier is a module the validator looks up, not inline logic
  for:
  - what
- id: proxyadmin-owner
  call: "0x8af3c8a0bff7a4ef847bf4d3e3c68e943f43dc59"
  fn: owner()(address)
  is: "0xd2b884d157138c115c9adea0957202564f4309b8"
  says: the validator proxy's ProxyAdmin is owned by one account, 0xd2b884d1
  for:
  - justification
  - action
  - evidence-2
- id: verifier-owner
  call: "0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c"
  fn: owner()(address)
  is: "0xd2b884d157138c115c9adea0957202564f4309b8"
  says: the shared signature verifier is owned by the same account 0xd2b884d1
  for:
  - evidence-3
  - notes
- id: upgrade-key-plain
  code: "0xd2b884d157138c115c9adea0957202564f4309b8"
  is: empty
  says: that account is a plain ECDSA account, so a quantum computer can forge its key
  for:
  - what
  - justification
  - evidence-2
- id: default-verifier
  call: "0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5"
  fn: defaultSignatureVerifier()(address)
  is: "0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c"
  says: the validator's default verifier is the shared verifier proxy 0x1761ed80
  for:
  - evidence-2
  - notes
- id: upgrade-key-nonce
  nonce: "0xd2b884d157138c115c9adea0957202564f4309b8"
  is: 7
  says: that account has sent 7 transactions, so its public key is on chain
  for:
  - evidence-3
  - notes
- id: verifier-proxyadmin
  storage: "0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x00000000000000000000000006e826920df6922861dbd82af64db33cb41404d0"
  says: the shared verifier's proxy admin is the ProxyAdmin 0x06e82692
  for:
  - notes
- id: verifier-proxyadmin-owner
  call: "0x06e826920df6922861dbd82af64db33cb41404d0"
  fn: owner()(address)
  is: "0xd2b884d157138c115c9adea0957202564f4309b8"
  says: that ProxyAdmin is owned by the same account 0xd2b884d1
  for:
  - notes
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25d0c-d6be, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every scheme branch calls getSignatureVerifier's verifySignature (TectonicValidator.sol:293-358); both ProxyAdmins and the verifier's owner are 0xd2b884d1, a codeless key with nonce 7"
  claims: "a64246375d5ecae3fd986b64f6c8774a5dadd6389792e6d0905b224a54669d3e"
related:
- kernel-0a1c6b78-ecdsa-beside-falcon
---

## What happens

Tectonic accounts install this validator to check their operations' signatures; it hands every check to a shared, upgradeable verifier. One plain account owns the upgrade key of both, so a quantum computer that forges it replaces the module's code and controls every account, migrated ones included.

## Evidence

- The [validator](https://etherscan.io/address/0x78fdede8bdfdb477c486c41ca2f15d2c7438bcb5#code) hands every signature check to a configured verifier module (`verifySignature`), not to inline logic.
- The validator's ProxyAdmin `0x8af3c8a0` and the shared [signature verifier](https://etherscan.io/address/0x1761ed801dd7a8aa00117a5fa180dd12ff3bbb1c#readProxyContract) are both owned by one account, `0xd2b884d1`.
- That account [`0xd2b884d1`](https://etherscan.io/address/0xd2b884d157138c115c9adea0957202564f4309b8) has no code: a plain ECDSA key, nonce 7, so its public key is already on chain.

## Reviewer notes

### Mechanism

TectonicValidator is an ERC-7579 validator module accounts install. It reads the account's allowed scheme, then hands the actual check to `getSignatureVerifier(smartAccount)` (line 293), which defaults to the shared SignatureVerifier proxy `0x1761ed80` (`verifySignature`, line 312). Both are upgradeable proxies: the validator's ProxyAdmin `0x8af3c8a0`, the verifier's ProxyAdmin `0x06e82692`, and the verifier's own `Ownable2Step` owner are all one plain account `0xd2b884d1` (code `0x`, nonce 7, public key on chain). A quantum computer that forges `0xd2b884d1` calls `upgradeAndCall` on either ProxyAdmin to replace the module's code with logic that returns valid for any operation, or that treats a chosen key as every account's signer. An account that ran `atomicUpgradeToPQ` to switch to Falcon-only (such as `0x9d814f26`) is controlled the same way: the per-account allow list is storage the current code reads, and replacing the code ignores it. So no account's own migration reaches this key.

### Checks

- Read at the block: the validator's EIP-1967 implementation `0x346cdc35` and ProxyAdmin `0x8af3c8a0`, the verifier's implementation `0xe3484e02` and ProxyAdmin `0x06e82692`; the ProxyAdmins' and the verifier's `owner()` all `0xd2b884d1`; that account's code empty and nonce 7 (checks).
- The module holds no funds; the value is what the accounts on it hold (for example `0x9d814f26`), which is not measured here. `value.usd` is 0 for the module itself.
- Related: `kernel-0a1c6b78-ecdsa-beside-falcon` is one account on this validator that also keeps a plain ECDSA scheme; this entry is the system-wide issue, that the module's upgrade key controls every account.

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for decision #362 (file contracts whose control rests on a plain ECDSA account: option 2, a shared-verifier pattern).
- 2026-12-09: rated MEDIUM then LOW on the lead's review of #480. The fix is one known operator moving the two ProxyAdmins' and the verifier's ownership to a post-quantum account (a setting); value and the number of accounts trusting it do not change a rating (quantum-exposure rubric, steps 2-3).
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): the team and the accounts' total value rate nothing, so both questions are dropped and `project` stays empty; the verifier's ProxyAdmin, its owner and the key's nonce checked; LOW unchanged.
