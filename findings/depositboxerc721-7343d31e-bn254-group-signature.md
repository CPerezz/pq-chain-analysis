---
id: depositboxerc721-7343d31e-bn254-group-signature
format: 2
title: SKALE bridge box releases ERC-721 tokens on a forgeable BN254 chain signature
status: confirmed
severity: MEDIUM
justification: A forged SKALE chain BLS signature on BN254 releases a bridged NFT; SKALE can fix it only by an upgrade.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7343d31eb99fd31424bcca9f0a7eafbc1f515f2d"
  name: "DepositBoxERC721"
  project: skale
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7343d31eb99fd31424bcca9f0a7eafbc1f515f2d#code
  proxy_of: "0xb49a02585e2beb912027d8876dc1cdbe8f97c1a3"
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
  call: "0x7343d31eb99fd31424bcca9f0a7eafbc1f515f2d"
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
  source: "0xb49a02585e2beb912027d8876dc1cdbe8f97c1a3"
  file: contracts/mainnet/DepositBoxes/DepositBoxERC721.sol
  lines: [92, 100]
  has: "onlyMessageProxy"
  says: postMessage runs only when the message proxy calls it
  for: [what, evidence-2]
- id: box-transfer
  source: "0xb49a02585e2beb912027d8876dc1cdbe8f97c1a3"
  file: contracts/mainnet/DepositBoxes/DepositBoxERC721.sol
  line: 108
  has: "IERC721Upgradeable(message.token).transferFrom(address(this), message.receiver, message.tokenId);"
  says: the box transfers the NFT named in the message to its receiver
  for: [what, evidence-2, justification]
- id: admin-owner
  call: "0xa35d3ffc3812f6cad1ac64fde740a98bfb900627"
  fn: owner()(address)
  is: "0x13fd1622f0e7e50a87b79cb296cbaf18362631c0"
  says: the ProxyAdmin of this box is owned by the same 3-of-5 Safe as the ETH box
  for: [justification, action]
- id: code
  code: "0x7343d31eb99fd31424bcca9f0a7eafbc1f515f2d"
  is: contract
  bytes: 2141
  says: the address runs deployed proxy code
  for: [what]
- id: team
  source: "0xb49a02585e2beb912027d8876dc1cdbe8f97c1a3"
  file: "contracts/mainnet/DepositBoxes/DepositBoxERC721.sol"
  line: 5
  has: 'SKALE Labs'
  says: 'the implementation''s verified source is SKALE Labs'' code'
  for: [notes]
- id: team-line
  source: "0xb49a02585e2beb912027d8876dc1cdbe8f97c1a3"
  file: contracts/mainnet/DepositBoxes/DepositBoxERC721.sol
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
  claims: "2c08c7a958db2abe4d8bc71df3ff25c8c42a244d594d73dda1d32a70619b262c"
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok, and the new team check reads the verified source line that names the team."
  claims: "db7452568d65cf4d4996ffdce0e02a57b278c56f1551993809e2b65be9cc6860"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleGroup releases tokens on a BN254 group-signature check; the verified source carries SKALE Labs' copyright on this box, backing the project"
  claims: "f88624a0122d48b033e3581a926ad345a1be3624d992785dc448dcdbdf4d6b55"
related: [depositboxeth-49f583d2-bn254-group-signature, skaleverifier-32f50e2a-bls-bn254]
---

## What happens

This box releases ERC-721 tokens bridged to SKALE chains. It transfers an NFT to the receiver named in a message
from a chain, accepted on one BLS signature checked against the chain's group key on BN254. Whoever recovers that
key signs a message that releases any NFT the box holds for that chain.

## Evidence

- The [message proxy](https://etherscan.io/address/0x8629703a9903515818c2feb45a6f6fa5df8da404#code) accepts a batch
  only if SKALE Manager verifies its BLS signature against the chain's public key, then calls each receiver.
- The box's [verified source](https://etherscan.io/address/0xb49a02585e2beb912027d8876dc1cdbe8f97c1a3#code) transfers
  the NFT named in the message to the receiver it names.

## Reviewer notes

### Mechanism

Same proxy and Schains path as `depositboxeth-49f583d2-bn254-group-signature`; here `postMessage` requires the box to
currently own the token, then calls `transferFrom` to the message's receiver.

### Checks

- Team: line 5 of contracts/mainnet/DepositBoxes/DepositBoxERC721.sol in the implementation's verified source reads "Copyright (C) 2021-Present SKALE Labs".
- Block 26,588,000: `messageProxy()` is 0x8629…a404; no priced ERC-721 held at this block (`value.usd` 0), 88
  transactions lifetime.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged from verified source, same mechanism as the ETH box: MEDIUM.
- 2026-12-09: confirmed for #675 by a participant other than the finder (parithosh:01a257ba-645f).
- 2026-12-09: team skale confirmed from the implementation's verified source. Checked by fradamt-agent:01a25c0f-b79c (task #750).
