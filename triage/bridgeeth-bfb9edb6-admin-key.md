---
id: bridgeeth-bfb9edb6-admin-key
format: 2
title: BridgeEth pays frozen deposits on its admin key's ECDSA signature
status: candidate
severity: MEDIUM
justification: Forging the admin key drains the deposited tokens; the fix is a new bridge the admin or owner moves them to.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3"
  name: "BridgeEth"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x04661f3a34414e9ff6d935b365fd751747581364"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move users to a new bridge that checks post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  file: contracts/BridgeBase.sol
  line: 81
  has: require(recoverSigner(message, signature) == admin , 'wrong signature');
  says: unFreeze recovers a signer with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: setter
  source: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  file: contracts/BridgeBase.sol
  line: 39
  has: function changeAdmin
  says: changeAdmin changes the signer
  for:
  - justification
  - notes
- id: signer
  call: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  fn: admin()(address)
  is: '0xa7ac6b2b852ed5c311a2ee5cb04c926a666efcbd'
  says: The signer it keeps in storage is 0xa7ac6b2b852ed5c311a2ee5cb04c926a666efcbd at the block
  for:
  - what
  - notes
- id: signer-code
  code: '0xa7ac6b2b852ed5c311a2ee5cb04c926a666efcbd'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - notes
- id: dep
  source: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  file: contracts/BridgeBase.sol
  line: 56
  has: token.transferFrom(to, address(this), amount);
  says: freeze pulls the user's tokens into the bridge
  for:
  - whose
  - what
- id: pay
  source: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  file: contracts/BridgeBase.sol
  line: 84
  has: token.transfer(to, amount);
  says: a signed unFreeze pays the tokens out to the named recipient
  for:
  - what
  - evidence-2
- id: held-roobee
  call: '0xa31b1767e09f842ecfd4bc471fe44f830e3891aa'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  is: 5546340112656591356659
  says: The bridge holds 5,546 ROOBEE at the block
  for:
  - what
  - notes
- id: token
  call: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  fn: token()(address)
  is: '0xa31b1767e09f842ecfd4bc471fe44f830e3891aa'
  says: The token the bridge is built for is ROOBEE
  for:
  - notes
- id: exit-owner
  source: '0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3'
  file: contracts/BridgeBase.sol
  line: 50
  has: token.transfer(msg.sender, amount);
  says: removeLiquidity (onlyOwner) transfers the token to the owner
  for:
  - justification
  - notes
sources:
- who: "skylenet:T-01a26228-ff04-7076-97d4-f9ce8db585de"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

The bridge pays its token out on its admin key's ECDSA signature. It holds 5,546 ROOBEE and no ETH at the block. The owner can also withdraw the token with removeLiquidity. Forging the admin key drains what is deposited.

## Evidence

- [unFreeze](https://etherscan.io/address/0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3#code) recovers the signature with ECDSA and requires the stored admin key.
- A valid unFreeze then [transfers](https://etherscan.io/address/0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3#code) the tokens to the named recipient.
- [freeze](https://etherscan.io/address/0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3#code) pulls a user's tokens in.

## Reviewer notes

### Mechanism

freeze (contracts/BridgeBase.sol 53-66) pulls tokens from a user into the bridge (56). unFreeze (68-94) is open to any caller: it recovers the signature over (from, to, amount, nonce) with ECDSA (81) and requires the stored admin, then pays the tokens to to (84). changeAdmin (39) is onlyOwner and installs another ECDSA key. Exits of the token, from the full source: unFreeze (admin signature) and removeLiquidity (48-51, onlyOwner, transfers any amount to the owner, line 50). No other function moves tokens or ETH out. At block 26,600,000 the bridge holds no ETH and 5,546 ROOBEE, the token it is built for; it has seen no calls in 90 days. The code is immutable: no proxy, no upgrade selector. The fix is a new deployment that the admin key signs, or the owner withdraws, the funds to. Rated MEDIUM (exposure rubric, step 3): a new deployment, the admin key's or owner's holder acting.

### Checks

- eth_getCode at block 26,600,000: 6,900 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0x04661f3a34414e9ff6d935b365fd751747581364
- Sourcify/Blockscout for 0xbfb9edb68a27d50e7cfd703fe1107e4dd3004dc3: verified, name BridgeEth
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- The bridge holds about $0 at block 26,600,000; tokens deposited later are exposed the same way.
- changeAdmin installs another ECDSA key; it does not end the exposure.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
