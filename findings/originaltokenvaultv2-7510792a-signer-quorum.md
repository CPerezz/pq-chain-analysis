---
id: originaltokenvaultv2-7510792a-signer-quorum
format: 2
title: Celer's V2 token vault releases deposits on keys a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: Forged cBridge signer signatures release the vault's tokens; no upgrade exists, so the fix is a new vault.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x7510792a3b1969f9307f3845ce88e39578f2bae1"
  name: "OriginalTokenVaultV2"
  project: celer
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7510792a3b1969f9307f3845ce88e39578f2bae1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf380166f8490f24af32bf47d1aa217fba62b6575"
value:
  usd: 689068
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a vault that checks post-quantum signatures and move the locked tokens and users to it.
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

- id: verifier
  call: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  fn: sigsVerifier()(address)
  is: '0x5427fefa711eff984124bfbb1ab6fbf5e3da1820'
  says: the vault checks signatures with the cBridge contract's signer set
  for:
  - what
  - evidence-1
- id: withdraw
  source: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  file: OriginalTokenVaultV2.sol
  line: 150
  has: sigsVerifier.verifySigs(abi.encodePacked(domain, _request), _sigs, _signers, _powers);
  says: withdraw checks the signers' signatures over the withdrawal
  for:
  - what
  - evidence-2
- id: pay
  source: '0x7510792a3b1969f9307f3845ce88e39578f2bae1'
  file: OriginalTokenVaultV2.sol
  line: 171
  has: _sendToken(request.receiver, request.token, request.amount);
  says: withdraw then pays the signed amount to the signed receiver
  for:
  - what
  - evidence-2
  - justification
  - whose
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
  note: "tools/verify_card.py, another model, from --prepare: verifier, withdraw and pay show withdrawals pay after the cBridge signer check; recover and quorum show that check is ECDSA over two thirds of power"
  claims: "20e6b1a08c068a0d7a578e4c78e1c01d421685decc5f8492574ea1d78d1029ce"
- who: "skylenet:T-01a260d3-894a-76fa-a9ed-77ecb5df83c6, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: withdraw asks the immutable cBridge verifier, which recovers ECDSA signatures over two thirds of power, then pays the signed amount; the vault has no upgrade path and no other card covers it."
  claims: "de16eee6eef34b58729557663537ad796a3713aefcb79fb95c7d67688d3f4d26"
related:
- originaltokenvaultv2-7510792a-sender-gas-limits
- bridge-5427fefa-signer-quorum
---

## What happens

This vault holds tokens users lock on Ethereum to receive pegged tokens elsewhere, and releases them when Celer's signers holding over two thirds of the signing power sign a withdrawal with ECDSA. A quantum attacker who derives enough signer keys can sign withdrawals that empty it.

## Evidence

- The vault asks the [cBridge contract](https://etherscan.io/address/0x5427fefa711eff984124bfbb1ab6fbf5e3da1820#code), which recovers each signer's signature with ECDSA and needs over two thirds of the power.
- [withdraw](https://etherscan.io/address/0x7510792a3b1969f9307f3845ce88e39578f2bae1#code) then pays the signed amount of the signed token to the signed receiver.
- The vault cannot be upgraded; the cBridge's [owner](https://etherscan.io/address/0xf380166f8490f24af32bf47d1aa217fba62b6575) can only install other ECDSA signers.

## Reviewer notes

### Mechanism

OriginalTokenVaultV2.withdraw(_request, sigs, signers, powers) calls sigsVerifier.verifySigs (immutable, the cBridge contract 0x5427fefa), which checks the supplied set against its stored hash, recovers each signature with ECDSA and needs over two thirds of the power. The vault then records the withdrawal id, applies volume caps and a delay above a per-token threshold, and pays the token to the receiver. The signer set is the cBridge's: rotated by the current set, or reset by the cBridge owner after a notice period, always as ECDSA addresses.

### Checks

- eth_getCode at block 26,598,000: 13,534 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,598,000: 0xf380166f8490f24af32bf47d1aa217fba62b6575
- Sourcify/Blockscout for 0x7510792a3b1969f9307f3845ce88e39578f2bae1: verified, name OriginalTokenVaultV2
- value at block 26,598,000: 0.00 ETH + 3 priced tokens = $689,068
- Not upgradeable (header). Value: the header's $689,068 counts ETH and priced tokens; unpriced tokens are not counted.
- Separate issue on this contract: the PQ-18 card.
- Rated MEDIUM: no upgrade, so the fix is a new deployment users move to.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: checked at block 26,598,000 and moved to findings.
