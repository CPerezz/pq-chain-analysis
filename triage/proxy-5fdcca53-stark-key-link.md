---
id: proxy-5fdcca53-stark-key-link
format: 2
title: Stark keys not yet linked lose their funds to a forged Stark-curve signature
status: candidate
severity: MEDIUM
justification: A quantum attacker can link an unlinked Stark key to itself and take its funds; a live governor can
  upgrade the check.
category: quantum-exposure
pattern: PQ-24
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x5fdcca53617f4d2b9134b29090c87d01058e27e9"
  name: "Proxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5fdcca53617f4d2b9134b29090c87d01058e27e9#code
  proxy_of: "0x273b65a7231321d4ee47a4c47408ef43517455ec"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd2c37fc6fd89563187f3679304975655e448d192"
value:
  usd: 351498
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the link check to a post-quantum scheme, or close it once the remaining keys are linked another way.
evidence_level: source
checks:
- id: implementation
  call: '0x5fdcca53617f4d2b9134b29090c87d01058e27e9'
  fn: implementation()(address)
  is: '0x273b65a7231321d4ee47a4c47408ef43517455ec'
  says: the proxy runs the implementation at 0x273b65a7
  for:
  - proxy_of
  - notes
- id: unlinked-only
  source: '0x273b65a7231321d4ee47a4c47408ef43517455ec'
  file: src/bridge/starkex/LegacyStarkExchangeBridge.sol
  line: 314
  has: 'require(ethKeys[starkKey] == address(0), "STARK_KEY_UNAVAILABLE")'
  says: registration takes only a Stark key that no address is linked to yet
  for:
  - what
  - notes
- id: stark-ecdsa
  source: '0x273b65a7231321d4ee47a4c47408ef43517455ec'
  file: src/bridge/starkex/LegacyStarkExchangeBridge.sol
  line: 324
  has: 'StarkCurveECDSA.verify(msgHash, r, s, starkKey, starkKeyY);'
  says: the link needs an ECDSA signature by the Stark key itself
  for:
  - what
  - evidence-1
- id: curve-maths
  source: '0x273b65a7231321d4ee47a4c47408ef43517455ec'
  file: src/bridge/starkex/libraries/StarkCurveECDSA.sol
  line: 46
  has: 'require(res_x == r, "INVALID_STARK_SIGNATURE");'
  says: the signature is checked with Stark-curve arithmetic written in Solidity
  for:
  - evidence-1
  - justification
- id: no-link-no-pay
  source: '0x273b65a7231321d4ee47a4c47408ef43517455ec'
  file: src/bridge/starkex/LegacyStarkExchangeBridge.sol
  line: 212
  has: 'require(ethKey != address(0x0), "USER_UNREGISTERED");'
  says: a Stark key with no linked address cannot be paid
  for:
  - what
  - evidence-3
- id: withdraw-pays-link
  source: '0x273b65a7231321d4ee47a4c47408ef43517455ec'
  file: src/bridge/starkex/LegacyStarkExchangeBridge.sol
  line: 59
  has: 'address payable recipient = payable(strictGetEthKey(ownerKey));'
  says: withdraw pays the address linked to the Stark key
  for:
  - what
  - evidence-3
- id: live-check
  call: '0x5fdcca53617f4d2b9134b29090c87d01058e27e9'
  data: '0xbea84187000000000000000000000000000000000000000000000000000000000000dead01ef15c18599971b7beced415a40f0c7deacfd9b0d1819e03d723d8bc943cfca0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001005668060aa49730b7be4801df46ec62de53ecd11abe43a32873000c36e8dc1f'
  reverts_with: INVALID_STARK_SIGNATURE
  says: registerEthAddress with the curve's generator as key and a wrong signature reverts on the signature check
  for:
  - evidence-2
  - what
- id: frozen
  call: '0x5fdcca53617f4d2b9134b29090c87d01058e27e9'
  fn: isFrozen()(bool)
  is: false
  says: the exchange is not frozen
  for:
  - notes
- id: governor
  call: '0x5fdcca53617f4d2b9134b29090c87d01058e27e9'
  fn: proxyIsGovernor(address)(bool)
  args:
  - '0xd2c37fc6fd89563187f3679304975655e448d192'
  is: true
  says: 0xd2c37fc6 can upgrade this proxy
  for:
  - admin
  - upgradeable
  - justification
  - action
- id: governor-code
  code: '0xd2c37fc6fd89563187f3679304975655e448d192'
  is: contract
  says: the governor is a contract
  for:
  - notes
- id: upgrade-delay
  call: '0x5fdcca53617f4d2b9134b29090c87d01058e27e9'
  fn: getUpgradeActivationDelay()(uint256)
  is: 1209600
  says: an upgrade takes effect 1209600 seconds after it is announced
  for:
  - notes
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This migrated StarkEx bridge pays a Stark key's funds only through withdraw, to the address linked to that key. Linking a key not yet linked needs only that key's Stark-curve signature, checked in Solidity; a quantum attacker who derives the key links it to itself and takes its pending withdrawal.

## Evidence

- [registerEthAddress](https://etherscan.io/address/0x273b65a7231321d4ee47a4c47408ef43517455ec#code) links a key no address holds yet once an ECDSA signature by that key on the Stark curve verifies, in Solidity.
- A [call](https://etherscan.io/address/0x5fdcca53617f4d2b9134b29090c87d01058e27e9#code) of registerEthAddress with a wrong signature reverts INVALID_STARK_SIGNATURE at the block: the check is live here.
- [strictGetEthKey](https://etherscan.io/address/0x273b65a7231321d4ee47a4c47408ef43517455ec#code) refuses a key with no linked address, so its funds leave only to the address linked first.

## Reviewer notes

### Mechanism

the implementation 0x273b65a7 holds registerEthAddress itself (a migrated bridge, ported from StarkEx's Users.sol, keeping only withdraw, registerEthAddress and registerSender; isFrozen is a pure function that always returns false, and the escape and deposit-cancel flows no longer exist here). registerEthAddress takes a Stark key only while no address is linked to it, then requires an ECDSA signature by that key over ("UserRegistration:", ethKey, starkKey) on the Stark curve, computed with ecMul in Solidity (modexp is the only precompile, for the on-curve test); ecrecover is never called, so no change to it reaches this check. Withdrawals pay strictGetEthKey(ownerKey), which reverts for a key with no link; a key not yet linked has only this path to its pending withdrawal. A quantum computer derives a Stark private key from its public key, which deposits and the published vault data show, so a forger links every key not yet linked to its own address. Keys already linked are not affected on this path. The exchange is not frozen, so the multisig governor 0xd2c37fc6 can upgrade after its 14-day (1,209,600-second) delay.

### Checks

- eth_getCode at block 26,588,000: 5,720 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0x5fdcca53617f4d2b9134b29090c87d01058e27e9: verified, name Proxy
- value at block 26,588,000: 226.49 ETH + 4 priced tokens = $351,498
- Read at the block: the implementation, the route to registerEthAddress, isFrozen, the governor and the upgrade delay (checks). The registration lines are StarkWare's Users.sol and ECDSA.sol (or their port), verified on Sourcify.

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #267.

### Questions

- How much is held under keys not yet linked is not established: it needs the vault owners of the published state set against getEthKey.
- PQ-24 as proposed names secp256k1; this entry needs it to cover the Stark curve (suggested on its pull request).
- Which team runs it: not established from source or chain.
