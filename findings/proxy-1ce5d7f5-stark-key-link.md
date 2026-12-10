---
id: proxy-1ce5d7f5-stark-key-link
format: 2
title: Stark keys not yet linked lose their funds to a forged Stark-curve signature
status: confirmed
severity: MEDIUM
justification: A quantum attacker links an unlinked Stark key and takes its funds; the exchange must unfreeze before the check changes.
category: quantum-exposure
pattern: PQ-24
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x1ce5d7f52a8abd23551e91248151ca5a13353c65"
  name: "Proxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1ce5d7f52a8abd23551e91248151ca5a13353c65#code
  proxy_of: "0x8c43c9bec15d82d153c52518030e0a9590abd35d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1983fa368be3a5b96613ebd4f90e1197c9c376e4"
value:
  usd: 152745
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Unfreeze and upgrade the link check to a post-quantum scheme, or have users link their keys first.
evidence_level: source
checks:
- id: "implementation"
  call: "0x1ce5d7f52a8abd23551e91248151ca5a13353c65"
  fn: "implementation()(address)"
  is: "0x8c43c9bec15d82d153c52518030e0a9590abd35d"
  says: "the proxy runs the implementation at 0x8c43c9be"
  for: [proxy_of, notes]
- id: "route"
  call: "0x1ce5d7f52a8abd23551e91248151ca5a13353c65"
  fn: "getSubContract(bytes4)(address)"
  args: ["0xbea84187"]
  is: "0x31e2d974bac547101413c24c23443ad488423f64"
  says: "the dispatcher sends registerEthAddress (0xbea84187) to the subcontract at 0x31e2d974"
  for: [what, evidence-1]
- id: "unlinked-only"
  source: "0x31e2d974bac547101413c24c23443ad488423f64"
  file: "src/components/Users.sol"
  line: 81
  has: "require(ethKeys[starkKey] == ZERO_ADDRESS, \"STARK_KEY_UNAVAILABLE\");"
  says: "registration takes only a Stark key that no address is linked to yet"
  for: [what, notes]
- id: "stark-ecdsa"
  source: "0x31e2d974bac547101413c24c23443ad488423f64"
  file: "src/components/Users.sol"
  line: 92
  has: "ECDSA.verify(msgHash, r, s, starkKey, StarkKeyY);"
  says: "the link needs an ECDSA signature by the Stark key itself"
  for: [what, evidence-1]
- id: "curve-maths"
  source: "0x31e2d974bac547101413c24c23443ad488423f64"
  file: "src/components/ECDSA.sol"
  line: 69
  has: "require(res_x == r, \"INVALID_STARK_SIGNATURE\");"
  says: "the signature is checked with Stark-curve arithmetic written in Solidity"
  for: [evidence-1, justification]
- id: "no-link-no-pay"
  source: "0x31e2d974bac547101413c24c23443ad488423f64"
  file: "src/components/KeyGetters.sol"
  line: 54
  has: "require(ethKey != address(0x0), \"USER_UNREGISTERED\");"
  says: "a Stark key with no linked address cannot be paid"
  for: [what, evidence-3]
- id: "withdraw-pays-link"
  source: "0x1bc9c618b7fa6b5efaad31dc801eb55c608b9310"
  file: "src/interactions/Withdrawals.sol"
  line: 124
  has: "address payable recipient = payable(strictGetEthKey(ownerKey));"
  says: "withdraw pays the address linked to the Stark key"
  for: [what, evidence-3]
- id: "live-check"
  call: "0x1ce5d7f52a8abd23551e91248151ca5a13353c65"
  data: "0xbea84187000000000000000000000000000000000000000000000000000000000000dead01ef15c18599971b7beced415a40f0c7deacfd9b0d1819e03d723d8bc943cfca0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001005668060aa49730b7be4801df46ec62de53ecd11abe43a32873000c36e8dc1f"
  reverts_with: "INVALID_STARK_SIGNATURE"
  says: "registerEthAddress with the curve's generator as key and a wrong signature reverts on the signature check"
  for: [evidence-2, what]
- id: "frozen"
  call: "0x1ce5d7f52a8abd23551e91248151ca5a13353c65"
  fn: "isFrozen()(bool)"
  is: true
  says: "the exchange is frozen"
  for: [notes, justification]
- id: "governor"
  call: "0x1ce5d7f52a8abd23551e91248151ca5a13353c65"
  fn: "isUpgradeGovernor(address)(bool)"
  args: ["0x1983fa368be3a5b96613ebd4f90e1197c9c376e4"]
  is: true
  says: "0x1983fa36 can upgrade this proxy"
  for: [admin, upgradeable, justification, action]
- id: "governor-code"
  code: "0x1983fa368be3a5b96613ebd4f90e1197c9c376e4"
  is: "empty"
  says: "the governor is an account with no code"
  for: [notes]
- id: "upgrade-delay"
  call: "0x1ce5d7f52a8abd23551e91248151ca5a13353c65"
  fn: "getUpgradeActivationDelay()(uint256)"
  is: 604800
  says: "an upgrade takes effect 604800 seconds after it is announced"
  for: [notes]
- id: "upgrade-notfrozen"
  source: "0x1ce5d7f52a8abd23551e91248151ca5a13353c65"
  file: "Proxy.sol"
  line: 312
  has: "notFrozen"
  says: "upgradeTo carries notFrozen, so a frozen exchange cannot be upgraded until it is unfrozen"
  for: [justification, action]
- id: "pq24-cover"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/76faf4e9988f006c7953445820753df76b279b2b/patterns.md"
  says: "PQ-24 covers ECDSA on another curve that is not pairing-friendly, such as the Stark curve"
  for: [notes]
sources:
- who: "casparschwa:T-01a25f50-1b78-7271-be26-94dccc8332eb"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at block 26598000: registerEthAddress verifies the Stark key's own ECDSA signature with Stark-curve arithmetic in Solidity (never ecrecover) and the link decides where withdrawals pay; PQ-24 as widened by #700."
  claims: "da40077d94d4e76362c2c9df4c14521b3450738d34b474135af027da4e300a73"
related: []
---

## What happens

This StarkEx exchange pays a Stark key's withdrawals only to the address linked to that key. Linking a key not yet linked needs only that key's Stark-curve signature, checked in Solidity; a quantum attacker who derives the key links it to itself and takes its funds.

## Evidence

- [registerEthAddress](https://etherscan.io/address/0x31e2d974bac547101413c24c23443ad488423f64#code) links a key no address holds yet once an ECDSA signature by that key on the Stark curve verifies, in Solidity.
- A [call](https://etherscan.io/address/0x1ce5d7f52a8abd23551e91248151ca5a13353c65#code) of registerEthAddress with a wrong signature reverts INVALID_STARK_SIGNATURE at the block: the check is live here.
- [strictGetEthKey](https://etherscan.io/address/0x31e2d974bac547101413c24c23443ad488423f64#code) refuses a key with no linked address, so its funds leave only to the address linked first.

## Reviewer notes

### Mechanism

getSubContract(0xbea84187) sends registerEthAddress to 0x31e2d974. registerEthAddress takes a Stark key only while no address is linked to it, then requires an ECDSA signature by that key over ("UserRegistration:", ethKey, starkKey) on the Stark curve, computed in Solidity; ecrecover is never called, so no change to it reaches this check. Withdrawals pay strictGetEthKey(ownerKey) (0x1bc9c618), which reverts for a key with no link. A quantum computer derives a Stark private key from its public key, which deposits and the published vault data show, so a forger links every key not yet linked to its own address. Keys already linked are not affected on this path. The exchange is frozen at the block: the governor 0x1983fa36 can upgrade only after an unfreeze (upgradeTo is notFrozen, Proxy.sol:312), so the fix is each user linking its own address first, or an unfreeze followed by an upgrade.

### Checks

- eth_getCode at block 26,598,000: 6,984 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,598,000: no answer
- Sourcify/Blockscout for 0x1ce5d7f52a8abd23551e91248151ca5a13353c65: verified, name Proxy
- value at block 26,598,000: 0.00 ETH + 1 priced token = $152,745

- The registration subcontract 0x31e2d974 is also behind the confirmed cards proxy-a1d5443f-stark-key-link and proxy-faae2946-stark-key-link; this proxy is another deployment, found by the scan of #1140 (Stark-curve constants in runtime code, then the StarkWare proxies whose ImplementationAdded initializer names 0x31e2d974).
- The funds a forged link can reach are those this proxy holds (the card's value). How much of that belongs to keys not yet linked is off-chain published state; no claim depends on the split.
- Which team runs it is not established from source or chain; no claim depends on it: the governor the checks name is who can act.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: judgment written for issue #1140.
