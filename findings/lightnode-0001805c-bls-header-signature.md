---
id: lightnode-0001805c-bls-header-signature
format: 2
title: "Bridge light node trusts BN254 BLS signatures a classical attacker forges"
status: confirmed
severity: MEDIUM
justification: "A forged validator signature proves any receipt; the MAP bridge no longer reads it, and the admin Safe can upgrade."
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
- id: impl
  storage: "0x0001805c0b57dbd48b5c5c26e237a135ddc678ae"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x92649181ccf7775be3b212ff2e02f8f57366bff3"
  says: the proxy runs the LightNode implementation
  for: [proxy_of, notes]
- id: no-beacon
  storage: "0x0001805c0b57dbd48b5c5c26e237a135ddc678ae"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [notes]
- id: no-eip1822
  storage: "0x0001805c0b57dbd48b5c5c26e237a135ddc678ae"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [notes]
- id: no-zos-impl
  storage: "0x0001805c0b57dbd48b5c5c26e237a135ddc678ae"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [notes]
- id: no-zos-admin
  storage: "0x0001805c0b57dbd48b5c5c26e237a135ddc678ae"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [notes]
- id: no-owner-fn
  selector: "0x0001805c0b57dbd48b5c5c26e237a135ddc678ae"
  fn: owner()
  absent: true
  says: the proxy code has no owner() function; the admin comes from the EIP-1967 slot
  for: [notes]
- id: no-upgrade-fn
  selector: "0x0001805c0b57dbd48b5c5c26e237a135ddc678ae"
  fn: upgradeTo(address)
  absent: true
  says: the proxy code has no upgrade function; the implementation does, behind the admin slot
  for: [notes]
- id: bridge-lightnode
  call: "0xfeb2b97e4efce787c08086dc16ab69e063911380"
  fn: "lightNode()(address)"
  is: "0x0066d7c5e489f351fee88a1c0def2e5fb3a410de"
  says: the MAP bridge's light node at the block is another proxy, not this one
  for: [what, justification, notes]
- id: bridge-repointed
  logs: "0xfeb2b97e4efce787c08086dc16ab69e063911380"
  topic: "0xdbbd7b2f0d0e7ab85011e3c9115c836f3cc29f189c9c0f77b8f0dc718116c946"
  from: 20523782
  to: 20523782
  count: 1
  has: "0x0000000000000000000000000066d7c5e489f351fee88a1c0def2e5fb3a410de"
  says: in block 20,523,782 the bridge set its light node to 0x0066d7c5
  for: [what, justification, notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyProofData requires the header's BLS seal (pairing 0x08), the proxy's impl and admin slots, the empty beacon/EIP-1822/ZOS slots, the bridge's lightNode() = 0x0066d7c5 and its SetLightClient log all hold as stated."
  claims: "83f314100952e6f41b3df499eb6aebaddd2006c0bc5a9853b5a7453ed077e151"
related: []
---

## What happens

This light node accepts receipts from its relay chain once validators sign the block header with an aggregate BLS
signature on BN254, which the setup's trapdoor lets an attacker with that classical computing forge. The MAP bridge
stopped reading it, but its admin Safe can upgrade it.

## Evidence

- In the [verified source](https://etherscan.io/address/0x92649181ccf7775be3b212ff2e02f8f57366bff3#code), verifyProofData checks the header's aggregate BLS signature with the pairing precompile 0x08.
- The bridge called it in [this swap](https://etherscan.io/tx/0x9741b929e9e857064de2757e1d7666880f25c0590a58e23a0b8c5b9f5c2f2339) before paying out, and [has read another light node](https://etherscan.io/tx/0xe724b6c275c4d02a7e5ec1b6cce5839122267954e976c36b095497cca4d2887c) since 2024.

## Reviewer notes

### Mechanism

verifyProofData and verifyProofDataWithCache (LightNode.sol 132-159, 285-315) check the receipt's MPT proof, then
_verifyHeaderSig: the header seal via the verify tool, and checkSig (342-354), which checks that the aggregated G2 key
matches a two-thirds quorum of the epoch's stored G1 keys and that the BLS signature over the header verifies with a
BN254 pairing (BGLS.sol 150-159, 234-238). updateBlockHeader moves to the next epoch's validators on the same check.
The proxy is UUPS; the admin (a Safe) can upgrade it or call setVerifyTool. Rated MEDIUM: one admin upgrade, no
protocol change. The bridge that used it (MAPOmnichainServiceProxyV2, 0xfeb2b97e) moved its pointer from this light
node to 0x6951b909 in block 20,131,293 and to 0x0066d7c5 in block 20,523,782, and nothing has called this one since
block 20,112,320; a reader is a setting away, so the exposure is dormant, not gone.

### Checks

- eth_getCode at block 26,588,000: 708 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x92649181ccf7775be3b212ff2e02f8f57366bff3
- EIP-1967 admin slot at block 26,588,000: 0x117f6135206af7e23e33c1eefad69750c75a6888
- beacon, EIP-1822 and both ZeppelinOS slots empty at block 26,588,000; no owner() or upgradeTo selector in the proxy
- Sourcify/Blockscout for 0x0001805c0b57dbd48b5c5c26e237a135ddc678ae: verified, name LightNodeProxy
- Sourcify/Blockscout for 0x92649181ccf7775be3b212ff2e02f8f57366bff3: verified, name LightNode
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified implementation 0x92649181.
- The bridge transaction's trace and the bridge's calls to this address from XATU: the bridge called it from block
  19,433,820 to 20,131,197, then called 0x6951b909 from block 20,131,366.
- bridge lightNode() at block 26,588,000: 0x0066d7c5; its SetLightClient log in block 20,523,782 names 0x0066d7c5.
- The verified source names no team; the bridge's verified name (MAPOmnichainServiceProxyV2) and the event names
  point to MAP Protocol, left unset.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.
- 2026-12-09: checked for #870 by qu0b:coord-20261209 at block 26,588,000. The bridge's lightNode() is 0x0066d7c5 and
  its SetLightClient logs moved the pointer off this node in blocks 20,131,293 and 20,523,782, so no bridge reads it
  today; it holds nothing and nothing has called it since block 20,112,320. MEDIUM kept: one admin upgrade (or a
  reader set back to it) decides the exposure, and the admin Safe is live.
- 2026-12-09: both questions closed. Funds: the bridge 0xfeb2b97e pays out from its pool but reads 0x0066d7c5 now, so
  a forged header here releases nothing until a reader is pointed back. Team: this contract's source names none and
  its admin is the Safe 0x117f6135, whose owner is not on chain; project stays empty.
