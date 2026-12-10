---
id: depositboxerc20-8fb1a35b-bn254-group-signature
format: 2
title: SKALE bridge box pays out ERC-20 tokens on a forgeable BN254 chain signature
status: confirmed
severity: MEDIUM
justification: A forged SKALE chain BLS signature on BN254 releases bridged tokens; SKALE can fix it only by an upgrade.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x8fb1a35bb6fb9c47fb5065be5062cb8dc1687669"
  name: "DepositBoxERC20"
  project: skale
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8fb1a35bb6fb9c47fb5065be5062cb8dc1687669#code
  proxy_of: "0xedf7b1d29e99be10177d2110cbfab6dc466344ee"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa35d3ffc3812f6cad1ac64fde740a98bfb900627"
value:
  usd: 703
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge to check SKALE chain messages with a post-quantum signature before BN254 keys can be recovered.
evidence_level: source
primitive: bn254
checks:
- id: proxy
  call: "0x8fb1a35bb6fb9c47fb5065be5062cb8dc1687669"
  fn: messageProxy()(address)
  is: "0x8629703a9903515818c2feb45a6f6fa5df8da404"
  says: this box takes its messages from the same SKALE message proxy as the ETH box
  for: [what, evidence-1]
- id: mp-verify
  source: "0xd1ffc52c0a5b8513bccfcd26632df1999929788b"
  file: contracts/mainnet/MessageProxyForMainnet.sol
  lines: [304, 307]
  has: '"Signature is not verified"'
  says: the message proxy accepts a batch of messages only if its signature verifies
  for: [what, evidence-1]
- id: mp-schains
  source: "0xd1ffc52c0a5b8513bccfcd26632df1999929788b"
  file: contracts/mainnet/MessageProxyForMainnet.sol
  lines: [519, 529]
  has: ").verifySchainSignature("
  says: the signature check is delegated to SKALE Manager's Schains contract
  for: [evidence-1]
- id: schains-key
  source: "0xa4991b178e247cab5578967a259b4bcef85fd14d"
  file: contracts/Schains.sol
  lines: [292, 296]
  has: "getCommonPublicKey("
  says: Schains checks the signature against the chain's common BLS public key from KeyStorage
  for: [what, evidence-1]
- id: schains-verify
  source: "0xa4991b178e247cab5578967a259b4bcef85fd14d"
  file: contracts/Schains.sol
  line: 298
  has: "return skaleVerifier.verify({"
  says: the BLS check itself runs in SkaleVerifier, which uses the BN254 pairing
  for: [evidence-1, justification]
- id: box-only-proxy
  source: "0xedf7b1d29e99be10177d2110cbfab6dc466344ee"
  file: contracts/mainnet/DepositBoxes/DepositBoxERC20.sol
  lines: [187, 196]
  has: "onlyMessageProxy"
  says: postMessage runs only when the message proxy calls it
  for: [what, evidence-2]
- id: box-pay
  source: "0xedf7b1d29e99be10177d2110cbfab6dc466344ee"
  file: contracts/mainnet/DepositBoxes/DepositBoxERC20.sol
  line: 214
  has: "IERC20MetadataUpgradeable(message.token).safeTransfer(message.receiver, message.amount);"
  says: the box transfers the token and amount in the message to its receiver, unless the amount is delayed
  for: [what, evidence-2, justification]
- id: admin-owner
  call: "0xa35d3ffc3812f6cad1ac64fde740a98bfb900627"
  fn: owner()(address)
  is: "0x13fd1622f0e7e50a87b79cb296cbaf18362631c0"
  says: the ProxyAdmin of this box is owned by the same 3-of-5 Safe as the ETH box
  for: [justification, action, evidence-3]
- id: team
  source: "0xedf7b1d29e99be10177d2110cbfab6dc466344ee"
  file: "contracts/mainnet/DepositBoxes/DepositBoxERC20.sol"
  line: 5
  has: 'SKALE Labs'
  says: 'the implementation''s verified source is SKALE Labs'' code'
  for: [notes]
- id: team-line
  source: "0xedf7b1d29e99be10177d2110cbfab6dc466344ee"
  file: contracts/mainnet/DepositBoxes/DepositBoxERC20.sol
  line: 5
  has: "* Copyright (C) 2019-Present SKALE Labs"
  says: the verified source carries SKALE Labs' copyright on this deposit box
  for: [project]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: same message proxy and BN254 chain-key check as the ETH box; this box's postMessage releases the named tokens; SKALE's 3-of-n Safe owns both ProxyAdmins, so an upgrade fixes it: MEDIUM"
  claims: "d63f7e2f7e7fa2249faa2eabe7ca7c24dbdf2dceb24c31759d34ac248db78ecb"
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok, and the new team check reads the verified source line that names the team."
  claims: "60e5b485c4ba9d4a3ca287e9c246266b28a2e0a2621c78d6c541f63063851325"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleGroup pays out on a BN254 group-signature check; the verified source carries SKALE Labs' copyright on this box, backing the project"
  claims: "0d90f20e84c91e24ab6e1d63b0ee588712410e22e1d2888d58a2912172a4c9f5"
related: [depositboxeth-49f583d2-bn254-group-signature, skaleverifier-32f50e2a-bls-bn254]
---

## What happens

This box holds ERC-20 tokens bridged to SKALE chains. It transfers a token out on a message from a chain, accepted on
one BLS signature checked against the chain's group key on BN254. Whoever recovers that key signs a message that pays
the chain's deposited tokens to any address.

## Evidence

- The [message proxy](https://etherscan.io/address/0x8629703a9903515818c2feb45a6f6fa5df8da404#code) accepts a batch
  only if SKALE Manager verifies its BLS signature against the chain's public key, then calls each receiver.
- The box's [verified source](https://etherscan.io/address/0xedf7b1d29e99be10177d2110cbfab6dc466344ee#code) transfers
  the token and amount in the message to the receiver it names.
- The box can be upgraded by a
  [3-of-5 Safe](https://etherscan.io/address/0x13fd1622f0e7e50a87b79cb296cbaf18362631c0).

## Reviewer notes

### Mechanism

Same proxy and Schains path as `depositboxeth-49f583d2-bn254-group-signature`. Here `postMessage` subtracts the
amount from the chain's recorded transfer total and sends it with `safeTransfer`, unless a schain has set a transfer
delay and threshold for that token and the receiver is not on its trusted list, in which case the transfer queues
instead of paying immediately (`_createDelayedTransfer`). A forged signature still eventually releases the tokens:
the delay only lets the schain owner raise an objection on one route, and most schains have not set a delay.

### Checks

- Team: line 5 of contracts/mainnet/DepositBoxes/DepositBoxERC20.sol in the implementation's verified source reads "Copyright (C) 2019-Present SKALE Labs".
- Block 26,588,000: `messageProxy()` of the box is 0x8629…a404, and its ProxyAdmin is the same Safe (0x13fd…31c0) as
  the ETH box's.
- Value: 4 priced tokens held, $703 total.
- Not re-checked here: whether any specific schain has set a non-zero `transferDelay`; the forgeable-signature issue
  holds regardless, since the delay is a schain-owner opt-in, not a default.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged from verified source, same mechanism as the ETH box: MEDIUM.
- 2026-12-09: confirmed for #675 by a participant other than the finder (parithosh:01a257ba-645f).
- 2026-12-09: team skale confirmed from the implementation's verified source. Checked by fradamt-agent:01a25c0f-b79c (task #750).
