---
id: lightnode-0001805c-bls-header-signature
format: 2
title: "Bridge light node trusts BN254 BLS signatures a quantum computer forges"
status: candidate
severity: MEDIUM
justification: "A forged validator signature proves any receipt to the bridge; the admin Safe can upgrade the verifier."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x0001805c0b57dbd48b5c5c26e237a135ddc678ae"
  name: "LightNode"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0001805c0b57dbd48b5c5c26e237a135ddc678ae#code
  proxy_of: "0x92649181ccf7775be3b212ff2e02f8f57366bff3"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x117f6135206af7e23e33c1eefad69750c75a6888"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Have the admin Safe upgrade the light node to a post-quantum check once the relay chain's validators move."
evidence_level: source
checks:
- id: header-sig
  source: "0x92649181ccf7775be3b212ff2e02f8f57366bff3"
  file: contracts/LightNode.sol
  line: 124
  has: "bool success = _verifyHeaderSig(v, bh, ist, aggPk);"
  says: updateBlockHeader accepts a new epoch only on the validators' aggregate signature
  for: [what, notes]
- id: proof-sig
  source: "0x92649181ccf7775be3b212ff2e02f8f57366bff3"
  file: contracts/LightNode.sol
  line: 309
  has: "success = _verifyHeaderSig(v, _receiptProof.header, _receiptProof.ist, _receiptProof.aggPk);"
  says: verifyProofData accepts a receipt only if its header carries the validators' aggregate signature
  for: [what, evidence-1]
- id: bls
  source: "0x92649181ccf7775be3b212ff2e02f8f57366bff3"
  file: contracts/LightNode.sol
  line: 353
  has: "BGLS.checkSignature(message, _ist.aggregatedSeal.signature, _aggPk);"
  says: the signature is checked as a BLS signature against the aggregated key
  for: [what, evidence-1]
- id: pairing
  source: "0x92649181ccf7775be3b212ff2e02f8f57366bff3"
  file: contracts/bls/BGLS.sol
  line: 155
  has: "success := staticcall(gas(), 8, input, 0x180, result, 0x20)"
  says: the BLS check is a BN254 pairing (precompile 0x08)
  for: [what, evidence-1]
- id: bridge-use
  tx: "0x9741b929e9e857064de2757e1d7666880f25c0590a58e23a0b8c5b9f5c2f2339"
  to: "0xfeb2b97e4efce787c08086dc16ab69e063911380"
  ok: true
  says: a swapInWithIndex on the MAP bridge at block 20,126,637, whose trace calls this light node's verifyProofDataWithCache before paying out
  for: [what, evidence-2]
- id: upgrade
  source: "0x92649181ccf7775be3b212ff2e02f8f57366bff3"
  file: contracts/LightNode.sol
  line: 403
  has: "require(msg.sender == _getAdmin(), \"LightNode only Admin can upgrade\");"
  says: only the admin can upgrade the light node
  for: [justification, action]
- id: admin
  storage: "0x0001805c0b57dbd48b5c5c26e237a135ddc678ae"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x117f6135206af7e23e33c1eefad69750c75a6888"
  says: the admin is a Safe
  for: [justification, action]
- id: admin-safe
  code: "0x117f6135206af7e23e33c1eefad69750c75a6888"
  is: contract
  says: the admin is a contract (a Safe proxy on Blockscout)
  for: [notes]
- id: quorum
  source: "0x92649181ccf7775be3b212ff2e02f8f57366bff3"
  file: contracts/LightNode.sol
  line: 307
  has: "v.threshold = weight - weight / 3;"
  says: the aggregated key must cover about two thirds of the epoch's keys
  for: [notes]
- id: verify-tool
  source: "0x92649181ccf7775be3b212ff2e02f8f57366bff3"
  file: contracts/LightNode.sol
  line: 96
  has: "function setVerifyTool(address _verifyTool) external onlyOwner {"
  says: the admin can change the verify tool
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This light node lets a cross-chain bridge accept receipts from its relay chain once the validators sign the
block header with an aggregate BLS signature on BN254. A quantum computer recovers their keys from the public keys and
signs a false header, so the bridge accepts a receipt nobody sent.

## Evidence

- In the [verified source](https://etherscan.io/address/0x92649181ccf7775be3b212ff2e02f8f57366bff3#code), verifyProofData checks the header's aggregate BLS signature with the pairing precompile 0x08.
- The bridge called it in [this swap](https://etherscan.io/tx/0x9741b929e9e857064de2757e1d7666880f25c0590a58e23a0b8c5b9f5c2f2339) before paying out.

## Reviewer notes

### Mechanism

verifyProofData and verifyProofDataWithCache (LightNode.sol 132-159, 285-315) check the receipt's MPT proof, then
_verifyHeaderSig: the header seal via the verify tool, and checkSig (342-354), which checks that the aggregated G2 key
matches a two-thirds quorum of the epoch's stored G1 keys and that the BLS signature over the header verifies with a
BN254 pairing (BGLS.sol 150-159, 234-238). updateBlockHeader moves to the next epoch's validators on the same check.
The MAP bridge (MAPOmnichainServiceProxyV2, 0xfeb2b97e) called verifyProofDataWithCache before releasing funds. The
proxy is UUPS; the admin (a Safe) can upgrade it or change the verify tool. Rated MEDIUM: a contract upgrade, but
only after the relay chain's validators have post-quantum keys to check.

### Checks

- eth_getCode at block 26,588,000: 708 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x92649181ccf7775be3b212ff2e02f8f57366bff3
- EIP-1967 admin slot at block 26,588,000: 0x117f6135206af7e23e33c1eefad69750c75a6888
- Sourcify/Blockscout for 0x0001805c0b57dbd48b5c5c26e237a135ddc678ae: verified, name LightNodeProxy
- Sourcify/Blockscout for 0x92649181ccf7775be3b212ff2e02f8f57366bff3: verified, name LightNode
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified implementation 0x92649181.
- The bridge transaction's trace and the bridge's calls to this address from XATU: the bridge called it from block
  19,433,820 to 20,131,197, then called the unverified proxy 0x6951b909 from block 20,131,366.
- The verified source names no team; the bridge's verified name (MAPOmnichainServiceProxyV2) and the event names
  point to MAP Protocol, left unset.

### Questions

- Does the MAP bridge still use this light node, or did 0x6951b909 replace it? Which bridge contract holds the funds
  it releases today?
- Is the team MAP Protocol (maplabs)?

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.
