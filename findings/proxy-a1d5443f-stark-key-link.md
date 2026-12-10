---
id: proxy-a1d5443f-stark-key-link
format: 2
title: Stark keys not yet linked lose their funds to a forged Stark-curve signature
status: confirmed
severity: MEDIUM
justification: A quantum attacker links an unlinked Stark key and takes its funds; the exchange must unfreeze before the check changes.
category: quantum-exposure
pattern: PQ-24
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb"
  name: "Proxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb#code
  proxy_of: "0x8c43c9bec15d82d153c52518030e0a9590abd35d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xef75e1199b0599ba823b7770ace8eb34864a1d55"
value:
  usd: 1066931
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have unlinked-key holders register their own address before a quantum computer; unfreeze the exchange before upgrading the link check.
evidence_level: source
checks:
- id: implementation
  call: '0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb'
  fn: implementation()(address)
  is: '0x8c43c9bec15d82d153c52518030e0a9590abd35d'
  says: the proxy runs the implementation at 0x8c43c9be
  for:
  - proxy_of
  - notes
- id: route
  call: '0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb'
  fn: getSubContract(bytes4)(address)
  args:
  - '0xbea84187'
  is: '0x31e2d974bac547101413c24c23443ad488423f64'
  says: the dispatcher sends registerEthAddress (0xbea84187) to the subcontract at 0x31e2d974
  for:
  - what
  - evidence-1
- id: unlinked-only
  source: '0x31e2d974bac547101413c24c23443ad488423f64'
  file: src/components/Users.sol
  line: 81
  has: 'require(ethKeys[starkKey] == ZERO_ADDRESS, "STARK_KEY_UNAVAILABLE");'
  says: registration takes only a Stark key that no address is linked to yet
  for:
  - what
  - notes
- id: stark-ecdsa
  source: '0x31e2d974bac547101413c24c23443ad488423f64'
  file: src/components/Users.sol
  line: 92
  has: 'ECDSA.verify(msgHash, r, s, starkKey, StarkKeyY);'
  says: the link needs an ECDSA signature by the Stark key itself
  for:
  - what
  - evidence-1
- id: curve-maths
  source: '0x31e2d974bac547101413c24c23443ad488423f64'
  file: src/components/ECDSA.sol
  line: 69
  has: 'require(res_x == r, "INVALID_STARK_SIGNATURE");'
  says: the signature is checked with Stark-curve arithmetic written in Solidity
  for:
  - evidence-1
  - justification
- id: no-link-no-pay
  source: '0x31e2d974bac547101413c24c23443ad488423f64'
  file: src/components/KeyGetters.sol
  line: 54
  has: 'require(ethKey != address(0x0), "USER_UNREGISTERED");'
  says: a Stark key with no linked address cannot be paid
  for:
  - what
  - evidence-3
- id: withdraw-pays-link
  source: '0x1bc9c618b7fa6b5efaad31dc801eb55c608b9310'
  file: src/interactions/Withdrawals.sol
  line: 124
  has: 'address payable recipient = payable(strictGetEthKey(ownerKey));'
  says: withdraw pays the address linked to the Stark key
  for:
  - what
  - evidence-3
- id: live-check
  call: '0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb'
  data: '0xbea84187000000000000000000000000000000000000000000000000000000000000dead01ef15c18599971b7beced415a40f0c7deacfd9b0d1819e03d723d8bc943cfca0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001005668060aa49730b7be4801df46ec62de53ecd11abe43a32873000c36e8dc1f'
  reverts_with: INVALID_STARK_SIGNATURE
  says: registerEthAddress with the curve's generator as key and a wrong signature reverts on the signature check
  for:
  - evidence-2
  - what
- id: frozen
  call: '0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb'
  fn: isFrozen()(bool)
  is: true
  says: the exchange is frozen
  for:
  - notes
- id: governor
  call: '0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb'
  fn: proxyIsGovernor(address)(bool)
  args:
  - '0xef75e1199b0599ba823b7770ace8eb34864a1d55'
  is: true
  says: 0xef75e119 can upgrade this proxy
  for:
  - admin
  - upgradeable
  - justification
  - action
- id: governor-code
  code: '0xef75e1199b0599ba823b7770ace8eb34864a1d55'
  is: empty
  says: the governor is an account with no code
  for:
  - notes
- id: upgrade-delay
  call: '0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb'
  fn: getUpgradeActivationDelay()(uint256)
  is: 1209600
  says: an upgrade takes effect 1209600 seconds after it is announced
  for:
  - notes
- id: upgrade-notfrozen
  source: '0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb'
  file: Proxy.sol
  line: 281
  has: notFrozen
  says: upgradeTo carries notFrozen, so a frozen exchange cannot be upgraded until it is unfrozen
  for:
  - justification
  - action
- id: unfreeze-time
  storage: '0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb'
  slot: 5
  is: 1784705675
  says: the exchange can be unfrozen only from 2026-07-22 (slot 5, unFreezeTime)
  for:
  - notes
- id: pq24-cover
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/76faf4e9988f006c7953445820753df76b279b2b/patterns.md'
  says: 'PQ-24 covers ECDSA on another curve that is not pairing-friendly, such as the Stark curve'
  for: [notes]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25bae-faff, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-check as another model family (Zhipu GLM vs Claude finder CPerezz) for #671. All checks re-ran ok at block 26588000 on the archive node: the Stark-curve ECDSA link path, the live check, the governor and the upgrade facts. The PQ-24 question is closed by the merged #700 widening of the pattern (pq24-cover ref); the unlinked-share question is settled as bounded by the proxy's own balance, which the card already reports; the operator question is settled as unestablished from source or chain, with no claim depending on it. MEDIUM unchanged."
  claims: "8c9dbe11d7eb21c6d79f307e227aac685cac469bc075e3ea3086bc5bc51d8416"
related:
- proxy-a1d5443f-fixed-signer
---

## What happens

This StarkEx exchange pays a Stark key's withdrawals, escapes and cancelled deposits only to the address linked to that key. Linking a key not yet linked needs only that key's Stark-curve signature, checked in Solidity; a quantum attacker who derives the key links it to itself and takes its funds.

## Evidence

- [registerEthAddress](https://etherscan.io/address/0x31e2d974bac547101413c24c23443ad488423f64#code) links a key no address holds yet once an ECDSA signature by that key on the Stark curve verifies, in Solidity.
- A [call](https://etherscan.io/address/0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb#code) of registerEthAddress with a wrong signature reverts INVALID_STARK_SIGNATURE at the block: the check is live here.
- [strictGetEthKey](https://etherscan.io/address/0x31e2d974bac547101413c24c23443ad488423f64#code) refuses a key with no linked address, so its funds leave only to the address linked first.

## Reviewer notes

### Mechanism

getSubContract(0xbea84187) sends registerEthAddress to 0x31e2d974. registerEthAddress takes a Stark key only while no address is linked to it, then requires an ECDSA signature by that key over ("UserRegistration:", ethKey, starkKey) on the Stark curve, computed with ecMul in Solidity (modexp is the only precompile, for the on-curve test); ecrecover is never called, so no change to it reaches this check. Withdrawals pay strictGetEthKey(ownerKey), which reverts for a key with no link. The exchange is frozen at the block, so for a key not yet linked this link is the only way out: anyone can escape its vault with a proof, and the escaped amount is then paid to the linked address. A quantum computer derives a Stark private key from its public key, which deposits and the published vault data show, so a forger links every key not yet linked to its own address. Keys already linked are not affected on this path. The governor 0xef75e119 can upgrade only when the exchange is not frozen (upgradeTo is notFrozen, Proxy.sol:281); it is frozen at the block, so the fix is each user registering its own address first, or an unfreeze (unFreezeTime 2026-07-22, already past) followed by the governor's upgrade.

### Checks

- eth_getCode at block 26,588,000: 6,271 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xa1d5443f2fb80a5a55ac804c948b45ce4c52dcbb: verified, name Proxy
- value at block 26,588,000: 0.00 ETH + 2 priced tokens = $1,066,931
- Read at the block: the implementation, the route to registerEthAddress, isFrozen, the governor and the upgrade delay (checks). The registration lines are StarkWare's Users.sol and ECDSA.sol (or their port), verified on Sourcify.

- The funds a forged link can reach are held by this proxy (withdraw pays strictGetEthKey through it): $1,066,931 at the block, the card's value. How much of that belongs to keys not yet linked is off-chain published state; no claim depends on the split.
- Which team runs it is not established from source or chain; no claim depends on it: the governor the checks name is who can act.

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #267.
- 2026-12-09: checked for #671 by parithosh:01a25bae-faff; PQ-24 covers the Stark curve since #700 (pq24-cover); the link-path exposure is bounded by the proxy's balance; the operator is unestablished and no claim depends on it. Confirmed.
