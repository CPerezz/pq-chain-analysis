---
id: zetaconnectoreth-000007cf-tss-unlock-pool
format: 2
title: ZetaChain ETH connector releases ZETA pool on one TSS key
status: candidate
severity: LOW
justification: The ZETA pool is empty and deposits are paused, so nothing is movable through this check today.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-11
block: 26610000
contract:
  address: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  name: "ZetaConnectorEth"
  project: zetachain
  label:
  code: verified
  code_url: https://etherscan.io/address/0x000007cf399229b2f5a4d043f20e90c9c98b7c6a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xaeb6ddb7708467814d557e340283248be8e43124"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Retire the connector or gate its ZETA release on a post-quantum verifier before deposits resume.
evidence_level: source
checks:
- id: only-tss
  source: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  file: ZetaConnectorEth.sol
  line: 436
  has: if (msg.sender != tssAddress) revert CallerIsNotTss(msg.sender);
  says: the release path accepts only calls from the tssAddress
  for:
  - evidence-1
  - justification
  - what
- id: onreceive-transfer
  source: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  file: ZetaConnectorEth.sol
  line: 582
  has: bool success = IERC20(zetaToken).transfer(destinationAddress, zetaValue);
  says: onReceive moves the locked ZETA to any destination the call names
  for:
  - evidence-1
  - what
- id: send-paused
  source: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  file: ZetaConnectorEth.sol
  line: 553
  has: function send(ZetaInterfaces.SendInput calldata input) external override whenNotPaused {
  says: deposits through send are blocked while the contract is paused
  for:
  - what
- id: paused-now
  call: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  fn: paused()(bool)
  is: true
  says: the contract is paused, so deposits are blocked
  for:
  - justification
  - notes
- id: tss-address
  call: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  fn: tssAddress()(address)
  is: "0x70e967acfcc17c3941e87562161406d41676fd83"
  says: the TSS address in storage is the ZetaChain TSS key
  for:
  - what
- id: tss-updater
  call: "0x000007cf399229b2f5a4d043f20e90c9c98b7c6a"
  fn: tssAddressUpdater()(address)
  is: "0xaeb6ddb7708467814d557e340283248be8e43124"
  says: 0xaeb6ddb7708467814d557e340283248be8e43124 can re-point the TSS address
  for:
  - admin
- id: tss-nonce
  nonce: "0x70e967acfcc17c3941e87562161406d41676fd83"
  min: 1
  says: the TSS key has signed on chain
  for:
  - evidence-1
- id: zeta-addresses
  ref: https://github.com/zeta-chain/protocol-contracts-evm/blob/68e25bf468565a8c139a413232da4aabfdd970db/data/addresses.mainnet.json
  says: ZetaChain's contract repository lists this address as its connector on Ethereum
  for:
  - project
sources:
- who: "skylenet:T-01a268c2-8e03-7394-b5ce-8eb9bf3152e4"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related:
- erc20custody-0bad40d9-tss-withdrawer-releases-pool
---

## What happens

ZETA deposits for ZetaChain lock in this connector until the TSS key calls onReceive to release them. The pool is empty and deposits are paused, so nothing is movable today; if deposits resume, the same one secp256k1 key moves whatever locks here.

## Evidence

- [onReceive sends the locked ZETA](https://etherscan.io/address/0x000007cf399229b2f5a4d043f20e90c9c98b7c6a#code) only to calls from the TSS address.
- [send locks deposits](https://etherscan.io/address/0x000007cf399229b2f5a4d043f20e90c9c98b7c6a#code) and is blocked while the contract is paused.
- [The TSS address in storage](https://etherscan.io/address/0x000007cf399229b2f5a4d043f20e90c9c98b7c6a#code) is the same key that gates ZetaChain's custody.

## Reviewer notes

### Mechanism

onlyTssAddress (lines 435-438) gates the release: onReceive (lines 574-592) transfers the locked ZETA to any destinationAddress and is not gated by paused; onRevert (lines 599-615) is whenNotPaused and TSS-only; send (lines 553-568) is whenNotPaused and pulls ZETA in, so deposits are blocked while paused. paused() is true at the block; the pauser and the tssAddressUpdater are the same address 0xaeb6ddb7708467814d557e340283248be8e43124, which also holds the DEFAULT_ADMIN_ROLE of the ERC20Custody (related card). updateTssAddress (lines 462-469) accepts the TSS or the updater. The connector is the old ZETA deposit path: the pool holds $1, the last transaction was 2026-10-15 (block 26,195,442, about 26,700 lifetime transactions), and ZetaChain's newer GatewayEVM forwards deposits to the TSS EOA. The TSS key 0x70e967acfcc17c3941e87562161406d41676fd83 is a plain EOA (nonce 79,221, empty code). Rated LOW because nothing can be taken through this check while the pool is empty and deposits are paused; if the pauser unpauses and ZETA flows again, the card is the same single-key exposure as the custody.

### Checks

- Header facts from the scaffold at block 26,610,000; holdings re-read by the scaffold (0.00 ETH + 1 priced token = $1).
- Storage read at the block: tssAddress 0x70e967ac…, tssAddressUpdater 0xaeb6ddb7…, pauserAddress 0xaeb6ddb7…, paused true.
- Ruled out: onReceive has no pause gate, so unpausing is not needed for the key to release; there is simply nothing to release today.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26610000.
- 2026-12-12: judgment written from verified source and reads at the block.
