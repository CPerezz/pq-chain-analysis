---
id: lockreleasetokenpool-04790065-ccip-commit-signers
format: 2
title: CCIP's PT-sUSDE pool releases PT-sUSDE on quantum-forgeable commit signatures
status: candidate
severity: MEDIUM
justification: Forged commit signatures let an off-ramp release the pool's tokens; the fix needs new commit verification.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x04790065826123136eb50d9df1276f98376a6e91"
  name: "LockReleaseTokenPool"
  project: chainlink
  label:
  code: verified
  code_url: https://etherscan.io/address/0x04790065826123136eb50d9df1276f98376a6e91#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x44835bbba9d40deda9b64858095ecfb2693c9449"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move CCIP commit reports to post-quantum signatures, or point the pool at a router whose off-ramps check them.
evidence_level: source
checks:
- id: release
  source: '0x04790065826123136eb50d9df1276f98376a6e91'
  file: contracts/pools/LockReleaseTokenPool.sol
  line: 74
  has: getToken().safeTransfer(releaseOrMintIn.receiver, localAmount);
  says: releaseOrMint pays the amount in the message to its receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: validate
  source: '0x04790065826123136eb50d9df1276f98376a6e91'
  file: contracts/pools/LockReleaseTokenPool.sol
  line: 67
  has: _validateReleaseOrMint(releaseOrMintIn);
  says: releaseOrMint first validates the caller
  for:
  - what
- id: onlyramp
  source: '0x04790065826123136eb50d9df1276f98376a6e91'
  file: contracts/pools/TokenPool.sol
  line: 231
  has: _onlyOffRamp(releaseOrMintIn.remoteChainSelector);
  says: only an off-ramp the router lists for that source chain may release
  for:
  - what
  - evidence-1
- id: token
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
  fn: getToken()(address)
  is: '0xe8483517077afa11a9b07f849cee2552f040d7b2'
  says: the pool pays out the token at 0xe8483517
  for:
  - what
- id: symbol
  call: '0xe8483517077afa11a9b07f849cee2552f040d7b2'
  fn: symbol()(string)
  is: PT-sUSDE-5FEB2026
  says: that token answers symbol PT-sUSDE-5FEB2026
  for:
  - what
- id: balance
  call: '0xe8483517077afa11a9b07f849cee2552f040d7b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x04790065826123136eb50d9df1276f98376a6e91'
  is: 1110808971828009604226252
  says: the pool holds 1,110,809 PT-sUSDE-5FEB2026 at block 26,590,000
  for:
  - what
- id: chain
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
  fn: isSupportedChain(uint64)(bool)
  args:
  - '124615329519749607'
  is: true
  says: the pool accepts transfers from source chain 124615329519749607
  for:
  - what
  - evidence-1
- id: router
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
  fn: getRouter()(address)
  is: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  says: the pool trusts the CCIP router at 0x80226fc0
  for:
  - what
  - evidence-1
- id: ramp
  call: '0x80226fc0ee2b096224eeac085bb9a8cba1146f7d'
  fn: isOffRamp(uint64,address)(bool)
  args:
  - '124615329519749607'
  - '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  is: true
  says: the router lists the off-ramp 0x26d3681d for one of this pool's source chains
  for:
  - what
  - evidence-1
- id: recover
  source: '0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5'
  file: src/v0.8/ccip/ocr/MultiOCR3Base.sol
  line: 318
  has: address signer = ecrecover(hashedReport, uint8(rawVs[i]) + 27, rs[i], ss[i]);
  says: that off-ramp accepts commit reports on ECDSA signatures of its signers
  for:
  - what
  - evidence-1
  - justification
- id: owner
  call: '0x04790065826123136eb50d9df1276f98376a6e91'
  fn: owner()(address)
  is: '0x44835bbba9d40deda9b64858095ecfb2693c9449'
  says: the pool's owner, who can set its router, is 0x44835bbb
  for:
  - evidence-3
  - action
- id: docs
  ref: https://github.com/smartcontractkit/documentation/blob/1524868a6b135e02faa4c22e6c8bd08ba57e79df/src/config/data/ccip/v1_2_0/mainnet/tokens.json
  says: Chainlink's own CCIP token list names this address as the Ethereum pool for PTsUSDE
  for:
  - project
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related:
- offramp-26d3681d-commit-signer-quorum
---

## What happens

This pool holds the PT-sUSDE-5FEB2026 that CCIP users send from Ethereum and pays it out when an off-ramp the router lists delivers a message. The off-ramp accepts messages committed on ECDSA signatures of its signers, so a quantum attacker who derives enough of them can release the pool's tokens.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0x04790065826123136eb50d9df1276f98376a6e91#code) pays only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x26d3681dfc9e4c8c79cfbf461adec8a21d5d73c5#code), which checks commit signers with ECDSA.
- It then [sends the amount](https://etherscan.io/address/0x04790065826123136eb50d9df1276f98376a6e91#code) in the message to its receiver.
- The pool's [owner](https://etherscan.io/address/0x44835bbba9d40deda9b64858095ecfb2693c9449#code) can set its router; the router's off-ramps decide what a valid message is.

## Reviewer notes

### Mechanism

releaseOrMint(releaseOrMintIn) calls _validateReleaseOrMint: the source chain must be supported, the caller must be an off-ramp the router lists for that chain (_onlyOffRamp, router.isOffRamp), the risk-management proxy must not curse the chain, and the inbound rate limit must allow the amount; it then safeTransfers the amount to the receiver. The CCIP OffRamp 0x26d3681d (one of the off-ramps the router lists for this pool's lanes) executes messages from roots committed by MultiOCR3Base, which recovers each commit signature with ecrecover and needs F+1 distinct signers. The router's owner (Chainlink's timelock) sets which off-ramps count; the pool's owner sets its router and rate limits.

### Checks

- eth_getCode at block 26,590,000: 19,030 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x44835bbba9d40deda9b64858095ecfb2693c9449
- Sourcify/Blockscout for 0x04790065826123136eb50d9df1276f98376a6e91: verified, name LockReleaseTokenPool
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- The header's $0 counts priced tokens only: the pool holds 1,110,809 PT-sUSDE-5FEB2026 (the balance check), which tools/tokens.json does not price.
- No card or review row on this address before.
- Inbound rate limits were not read; other lanes the router lists for this pool were not read.
- Rated MEDIUM: a fix needs new commit verification in CCIP and a router or pool change (several parties).

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
