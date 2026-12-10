---
id: proxy-c4a7c5c9-stark-key-link
format: 2
title: Stark keys not yet linked lose their funds to a forged Stark-curve signature
status: confirmed
severity: MEDIUM
justification: A quantum attacker can link an unlinked Stark key to itself and take its funds; a live governor can upgrade the check.
category: quantum-exposure
pattern: PQ-24
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0xc4a7c5c9a159c2260c3e939085cdd5005034fc74"
  name: "Proxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc4a7c5c9a159c2260c3e939085cdd5005034fc74#code
  proxy_of: "0x67bc2461000cfbe67e9b623ec8b460168bdec5f0"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x21b79debd9de960da634bd84164b341b808fd65d"
value:
  usd: 57
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the link check to a post-quantum scheme, or close it once the remaining keys are linked another way.
evidence_level: source
checks:
- id: "implementation"
  call: "0xc4a7c5c9a159c2260c3e939085cdd5005034fc74"
  fn: "implementation()(address)"
  is: "0x67bc2461000cfbe67e9b623ec8b460168bdec5f0"
  says: "the proxy runs the implementation at 0x67bc2461"
  for: [proxy_of, notes]
- id: "route"
  call: "0xc4a7c5c9a159c2260c3e939085cdd5005034fc74"
  fn: "getSubContract(bytes4)(address)"
  args: ["0xbea84187"]
  is: "0xf1f087a5da4c5938e3ee091edeea4f773fe203ca"
  says: "the dispatcher sends registerEthAddress (0xbea84187) to the subcontract at 0xf1f087a5"
  for: [what, evidence-1]
- id: "unlinked-only"
  source: "0xf1f087a5da4c5938e3ee091edeea4f773fe203ca"
  file: "Users.sol"
  line: 81
  has: "require(ethKeys[starkKey] == ZERO_ADDRESS, \"STARK_KEY_UNAVAILABLE\");"
  says: "registration takes only a Stark key that no address is linked to yet"
  for: [what, notes]
- id: "stark-ecdsa"
  source: "0xf1f087a5da4c5938e3ee091edeea4f773fe203ca"
  file: "Users.sol"
  line: 92
  has: "ECDSA.verify(msgHash, r, s, starkKey, StarkKeyY);"
  says: "the link needs an ECDSA signature by the Stark key itself"
  for: [what, evidence-1]
- id: "curve-maths"
  source: "0xf1f087a5da4c5938e3ee091edeea4f773fe203ca"
  file: "ECDSA.sol"
  line: 69
  has: "require(res_x == r, \"INVALID_STARK_SIGNATURE\");"
  says: "the signature is checked with Stark-curve arithmetic written in Solidity"
  for: [evidence-1, justification]
- id: "no-link-no-pay"
  source: "0xf1f087a5da4c5938e3ee091edeea4f773fe203ca"
  file: "KeyGetters.sol"
  line: 54
  has: "require(ethKey != address(0x0), \"USER_UNREGISTERED\");"
  says: "a Stark key with no linked address cannot be paid"
  for: [what, evidence-3]
- id: "withdraw-pays-link"
  source: "0x8f62a4a85b64df803fdb644a1c7f595bfc6ff8da"
  file: "Withdrawals.sol"
  line: 124
  has: "address payable recipient = payable(strictGetEthKey(ownerKey));"
  says: "withdraw pays the address linked to the Stark key"
  for: [what, evidence-3]
- id: "live-check"
  call: "0xc4a7c5c9a159c2260c3e939085cdd5005034fc74"
  data: "0xbea84187000000000000000000000000000000000000000000000000000000000000dead01ef15c18599971b7beced415a40f0c7deacfd9b0d1819e03d723d8bc943cfca0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001005668060aa49730b7be4801df46ec62de53ecd11abe43a32873000c36e8dc1f"
  reverts_with: "INVALID_STARK_SIGNATURE"
  says: "registerEthAddress with the curve's generator as key and a wrong signature reverts on the signature check"
  for: [evidence-2, what]
- id: "frozen"
  call: "0xc4a7c5c9a159c2260c3e939085cdd5005034fc74"
  fn: "isFrozen()(bool)"
  is: false
  says: "the exchange is not frozen"
  for: [notes, justification]
- id: "governor"
  call: "0xc4a7c5c9a159c2260c3e939085cdd5005034fc74"
  fn: "proxyIsGovernor(address)(bool)"
  args: ["0x21b79debd9de960da634bd84164b341b808fd65d"]
  is: true
  says: "0x21b79deb can upgrade this proxy"
  for: [admin, upgradeable, justification, action]
- id: "governor-code"
  code: "0x21b79debd9de960da634bd84164b341b808fd65d"
  is: "empty"
  says: "the governor is an account with no code"
  for: [notes]
- id: "upgrade-delay"
  call: "0xc4a7c5c9a159c2260c3e939085cdd5005034fc74"
  fn: "getUpgradeActivationDelay()(uint256)"
  is: 0
  says: "an upgrade takes effect 0 seconds after it is announced"
  for: [notes]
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
  claims: "a4f6a669402a48da27b8f8724875557565aa072288b6b92b2f9023b12ae70de3"
related: []
---

## What happens

This StarkEx exchange pays a Stark key's withdrawals only to the address linked to that key. Linking a key not yet linked needs only that key's Stark-curve signature, checked in Solidity; a quantum attacker who derives the key links it to itself and takes its funds.

## Evidence

- [registerEthAddress](https://etherscan.io/address/0xf1f087a5da4c5938e3ee091edeea4f773fe203ca#code) links a key no address holds yet once an ECDSA signature by that key on the Stark curve verifies, in Solidity.
- A [call](https://etherscan.io/address/0xc4a7c5c9a159c2260c3e939085cdd5005034fc74#code) of registerEthAddress with a wrong signature reverts INVALID_STARK_SIGNATURE at the block: the check is live here.
- [strictGetEthKey](https://etherscan.io/address/0xf1f087a5da4c5938e3ee091edeea4f773fe203ca#code) refuses a key with no linked address, so its funds leave only to the address linked first.

## Reviewer notes

### Mechanism

getSubContract(0xbea84187) sends registerEthAddress to 0xf1f087a5. registerEthAddress takes a Stark key only while no address is linked to it, then requires an ECDSA signature by that key over ("UserRegistration:", ethKey, starkKey) on the Stark curve, computed in Solidity; ecrecover is never called, so no change to it reaches this check. Withdrawals pay strictGetEthKey(ownerKey) (0x8f62a4a8), which reverts for a key with no link. A quantum computer derives a Stark private key from its public key, which deposits and the published vault data show, so a forger links every key not yet linked to its own address. Keys already linked are not affected on this path. The exchange is not frozen; the governor 0x21b79deb can upgrade it (delay 0 seconds).

### Checks

- eth_getCode at block 26,598,000: 6,270 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,598,000: no answer
- Sourcify/Blockscout for 0xc4a7c5c9a159c2260c3e939085cdd5005034fc74: verified, name Proxy
- value at block 26,598,000: 0.00 ETH + 1 priced token = $57

- The registration subcontract 0xf1f087a5 is also behind the exchange of the confirmed card proxy-a1d5443f-stark-key-link before its later upgrade; this proxy is another deployment, found by the scan of #1140 (Stark-curve constants in runtime code, then the StarkWare proxies whose ImplementationAdded initializer names 0xf1f087a5).
- The funds a forged link can reach are those this proxy holds (the card's value). How much of that belongs to keys not yet linked is off-chain published state; no claim depends on the split.
- Which team runs it is not established from source or chain; no claim depends on it: the governor the checks name is who can act.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: judgment written for issue #1140.
