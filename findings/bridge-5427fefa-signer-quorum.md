---
id: bridge-5427fefa-signer-quorum
format: 2
title: Celer cBridge pays out liquidity on signer keys a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: Forged signer signatures pay out the bridge's liquidity; no upgrade exists, so the fix is a new contract users move to.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x5427fefa711eff984124bfbb1ab6fbf5e3da1820"
  name: "Bridge"
  project: celer
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5427fefa711eff984124bfbb1ab6fbf5e3da1820#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf380166f8490f24af32bf47d1aa217fba62b6575"
value:
  usd: 1504792
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a bridge that checks post-quantum signer signatures and move liquidity and users to it.
evidence_level: source
checks:
- id: recover
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: Signers.sol
  line: 106
  has: address signer = _hash.recover(_sigs[i]);
  says: each signer's signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: quorum
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: Signers.sol
  line: 100
  has: uint256 quorum = (totalPower * 2) / 3 + 1;
  says: the signers must hold over two thirds of the signing power
  for:
  - what
  - evidence-1
- id: reset
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: Signers.sol
  line: 72
  has: function resetSigners(address[] calldata _signers, uint256[] calldata _powers) external onlyOwner {
  says: the owner can only install another set of ECDSA signer addresses, after a notice period
  for:
  - action
  - justification
  - evidence-3
- id: owner
  call: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  fn: owner()(address)
  is: '0xf380166f8490f24af32bf47d1aa217fba62b6575'
  says: the cBridge's owner is 0xf380166f
  for:
  - evidence-3
  - notes
- id: docs
  ref: https://github.com/celer-network/cBridge-docs-gh/blob/0afcbb2f94b66b53312fe8cecc390fd415dd2d55/reference/contract-addresses.md
  says: Celer's own docs list this address on Ethereum mainnet
  for:
  - project

- id: relay
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: Bridge.sol
  line: 98
  has: verifySigs(abi.encodePacked(domain, _relayRequest), _sigs, _signers, _powers);
  says: relay checks the signers' signatures over the transfer before paying
  for:
  - what
  - evidence-2
- id: pay
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: Bridge.sol
  line: 118
  has: _sendToken(request.receiver, request.token, request.amount);
  says: relay sends the signed amount of the signed token to the signed receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
- id: lp
  source: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  file: Pool.sol
  line: 73
  has: verifySigs(abi.encodePacked(domain, _wdmsg), _sigs, _signers, _powers);
  says: liquidity withdrawals are approved by the same signatures
  for:
  - what
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover, quorum, relay, pay and lp show payouts on ECDSA signatures of two thirds of signer power; reset shows the owner can only install other ECDSA signers"
  claims: "565e0047d9134f2b43f0875559ef4ce35be07ee886f14180466c8799c62c9c61"
- who: "skylenet:T-01a260d3-894a-76fa-a9ed-77ecb5df83c6, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: relay and liquidity withdrawals verify ECDSA signatures over two thirds of signer power, the owner can only reset ECDSA signers, and the contract has no upgrade path; no other card covers this issue."
  claims: "df0734423190586f2db88fbce9a8d01f5644de2f1bd15adc473fbf9f956939b0"
related:
- bridge-5427fefa-rotate-signer-before-migrating
- originaltokenvaultv2-7510792a-signer-quorum
- originaltokenvault-b37d31b2-signer-quorum
---

## What happens

Celer's cBridge holds liquidity providers' tokens and pays out a transfer or a withdrawal when signers holding over two thirds of the signing power sign it with ECDSA. A quantum attacker who derives enough signer keys can sign payouts that drain it.

## Evidence

- [verifySigs](https://etherscan.io/address/0x5427fefa711eff984124bfbb1ab6fbf5e3da1820#code) recovers each signer's signature with ECDSA and needs over two thirds of the signing power.
- [relay](https://etherscan.io/address/0x5427fefa711eff984124bfbb1ab6fbf5e3da1820#code) then sends the signed amount to the signed receiver.
- The contract cannot be upgraded; its [owner](https://etherscan.io/address/0xf380166f8490f24af32bf47d1aa217fba62b6575) can only install other ECDSA signers.

## Reviewer notes

### Mechanism

relay(_relayRequest, sigs, signers, powers) checks keccak256(signers, powers) against the stored ssHash, recovers each signature with ECDSA over the eth_sign hash of (domain, request) and sums powers until over two thirds (Signers.sol 88-123), records the transfer id, applies volume caps and delays above a threshold, and sends the token (Pool._sendToken). Pool.withdraw (liquidity removal and refunds) uses the same check. The signer set changes by updateSigners signed by the current set, or by resetSigners from the owner after a notice period; both take addresses, so the check stays ECDSA. Governors can pause and set caps and delays, which bound but do not stop forged payouts.

### Checks

- eth_getCode at block 26,598,000: 20,574 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,598,000: 0xf380166f8490f24af32bf47d1aa217fba62b6575
- Sourcify/Blockscout for 0x5427fefa711eff984124bfbb1ab6fbf5e3da1820: verified, name Bridge
- value at block 26,598,000: 10.53 ETH + 8 priced tokens = $1,504,792
- Not upgradeable (header); the owner is 0xf380166f. Volume caps and delay thresholds per token were not read; they slow, not stop, a forged quorum.
- Value: the header's $1,504,792 counts ETH and priced tokens; unpriced tokens are not counted.
- Separate issues on this contract: the PQ-17 and PQ-18 cards.
- Rated MEDIUM: no upgrade, so the fix is a new deployment users move to (a migration), not a setting.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: checked at block 26,598,000 and moved to findings.
