---
id: depositboxerc1155-3c02fdee-bn254-group-signature
format: 2
title: SKALE bridge box releases ERC-1155 tokens on a forgeable BN254 chain signature
status: confirmed
severity: MEDIUM
justification: A forged SKALE chain BLS signature on BN254 releases bridged ERC-1155 tokens; SKALE can fix it only by an upgrade.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x3c02fdee8e05b6dc4d44a6555b3ff5762d03871a"
  name: "DepositBoxERC1155"
  project: skale
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3c02fdee8e05b6dc4d44a6555b3ff5762d03871a#code
  proxy_of: "0xe45573275d130d98e35cb1f5b5f6849490ef3ec4"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa35d3ffc3812f6cad1ac64fde740a98bfb900627"
value:
  usd: 0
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
  call: "0x3c02fdee8e05b6dc4d44a6555b3ff5762d03871a"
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
- id: schains-verify
  source: "0xa4991b178e247cab5578967a259b4bcef85fd14d"
  file: contracts/Schains.sol
  line: 298
  has: "return skaleVerifier.verify({"
  says: the BLS check itself runs in SkaleVerifier, which uses the BN254 pairing on the chain's common public key
  for: [evidence-1, justification]
- id: box-only-proxy
  source: "0xe45573275d130d98e35cb1f5b5f6849490ef3ec4"
  file: contracts/mainnet/DepositBoxes/DepositBoxERC1155.sol
  lines: [116, 123]
  has: "onlyMessageProxy"
  says: postMessage runs only when the message proxy calls it
  for: [what, evidence-2]
- id: box-transfer
  source: "0xe45573275d130d98e35cb1f5b5f6849490ef3ec4"
  file: contracts/mainnet/DepositBoxes/DepositBoxERC1155.sol
  line: 137
  has: "IERC1155Upgradeable(message.token).safeTransferFrom("
  says: the box transfers the token and amount named in the message to its receiver
  for: [what, evidence-2, justification]
- id: admin-owner
  call: "0xa35d3ffc3812f6cad1ac64fde740a98bfb900627"
  fn: owner()(address)
  is: "0x13fd1622f0e7e50a87b79cb296cbaf18362631c0"
  says: the ProxyAdmin of this box is owned by the same 3-of-5 Safe as the ETH box
  for: [justification, action]
- id: code
  code: "0x3c02fdee8e05b6dc4d44a6555b3ff5762d03871a"
  is: contract
  bytes: 2141
  says: the address runs deployed proxy code
  for: [what]
- id: team
  source: "0xe45573275d130d98e35cb1f5b5f6849490ef3ec4"
  file: "contracts/mainnet/DepositBoxes/DepositBoxERC1155.sol"
  line: 5
  has: 'SKALE Labs'
  says: 'the implementation''s verified source is SKALE Labs'' code'
  for: [notes]
- id: team-line
  source: "0xe45573275d130d98e35cb1f5b5f6849490ef3ec4"
  file: contracts/mainnet/DepositBoxes/DepositBoxERC1155.sol
  line: 5
  has: "* Copyright (C) 2021-Present SKALE Labs"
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
  claims: "89cd6b99375dbe68d676d53b5ad7a68d1c6cd7411cfce9f44627378520649b90"
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok, and the new team check reads the verified source line that names the team."
  claims: "25f91f0ce245d3677c41deae0e074ccf5c6704ec7578e2effecab113bc25d6cd"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleGroup releases tokens on a BN254 group-signature check; the verified source carries SKALE Labs' copyright on this box, backing the project"
  claims: "4d872bb13c92d950fdd3bcf898828450e87e25fbbc533b601fce551e07a900a1"
related: [depositboxeth-49f583d2-bn254-group-signature, skaleverifier-32f50e2a-bls-bn254]
---

## What happens

This box releases ERC-1155 tokens bridged to SKALE chains. It transfers a token named in a message from a chain to
the named receiver, accepted on one BLS signature checked against the chain's group key on BN254. Whoever recovers
that key signs a message that releases any such token the box holds.

## Evidence

- The [message proxy](https://etherscan.io/address/0x8629703a9903515818c2feb45a6f6fa5df8da404#code) accepts a batch
  only if SKALE Manager verifies its BLS signature against the chain's public key, then calls each receiver.
- The box's [verified source](https://etherscan.io/address/0xe45573275d130d98e35cb1f5b5f6849490ef3ec4#code) transfers
  the token and amount named in the message to the receiver it names.

## Reviewer notes

### Mechanism

Same proxy and Schains path as `depositboxeth-49f583d2-bn254-group-signature`; here `postMessage` calls
`safeTransferFrom` (or `safeBatchTransferFrom` for a batch message) to the message's receiver.

### Checks

- Team: line 5 of contracts/mainnet/DepositBoxes/DepositBoxERC1155.sol in the implementation's verified source reads "Copyright (C) 2021-Present SKALE Labs".
- Block 26,588,000: `messageProxy()` is 0x8629…a404; no priced ERC-1155 held at this block (`value.usd` 0), 12
  transactions lifetime.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged from verified source, same mechanism as the ETH box: MEDIUM.
- 2026-12-09: confirmed for #675 by a participant other than the finder (parithosh:01a257ba-645f).
- 2026-12-09: team skale confirmed from the implementation's verified source. Checked by fradamt-agent:01a25c0f-b79c (task #750).
