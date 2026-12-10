---
id: noderegistry-9a2667ec-bls-key-proof
format: 2
title: "Covenants node registry trusts BLS12-381 key proofs a quantum computer forges"
status: confirmed
severity: LOW
justification: "A forged key proof lets someone claim a node's key first and block it; nothing can be taken through it."
category: classical-exposure
pattern: PQ-31
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x9a2667ec55c769f49906d7ab718d36ae26c23be2"
  name: "NodeRegistry"
  project: covenants
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9a2667ec55c769f49906d7ab718d36ae26c23be2#code
  proxy_of: "0x8e534962f6151d7991ad5043f54dedf3c6fe4743"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the key proof to a post-quantum scheme when the node keys move off BLS12-381."
evidence_level: source
checks:
- id: pop-register
  source: "0x8e534962f6151d7991ad5043f54dedf3c6fe4743"
  file: src/NodeRegistry.sol
  line: 362
  has: "_verifyPop(mpkKey, mpkUncompressed, rUncompressed, z, OP_REGISTER, abi.encodePacked(operator));"
  says: registering a node requires a proof of possession of its key
  for: [what, evidence-1]
- id: pop-rotate
  source: "0x8e534962f6151d7991ad5043f54dedf3c6fe4743"
  file: src/NodeRegistry.sol
  line: 412
  has: "_verifyPop(mpkKey, mpkUncompressed, rUncompressed, z, OP_ROTATE, abi.encodePacked(nodeId));"
  says: rotating a node's key requires the same proof
  for: [what, notes]
- id: schnorr
  source: "0x8e534962f6151d7991ad5043f54dedf3c6fe4743"
  file: src/NodeRegistry.sol
  line: 653
  has: "if (keccak256(lhs) != keccak256(rhs)) revert BadPop();"
  says: the proof is a Schnorr check z·P1 == R + c·mpk
  for: [what, evidence-1]
- id: g1msm
  source: "0x8e534962f6151d7991ad5043f54dedf3c6fe4743"
  file: src/NodeRegistry.sol
  line: 134
  has: "address internal constant BLS12_G1MSM = address(0x0c);"
  says: the check uses the BLS12-381 G1 multiplication precompile, with no pairing
  for: [what, evidence-1]
- id: key-burned
  source: "0x8e534962f6151d7991ad5043f54dedf3c6fe4743"
  file: src/NodeRegistry.sol
  line: 363
  has: "mpkUsed[mpkKey] = true;"
  says: a registered key is marked used for good
  for: [what, justification]
- id: upgrade
  source: "0x8e534962f6151d7991ad5043f54dedf3c6fe4743"
  file: src/ProtocolUpgradeable.sol
  line: 23
  has: "function _authorizeUpgrade(address) internal override onlyRole(UPGRADER_ROLE) {}"
  says: holders of UPGRADER_ROLE can upgrade the registry
  for: [action, notes]
- id: upgrader
  call: "0x9a2667ec55c769f49906d7ab718d36ae26c23be2"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3", "0xfba30d9b5e7b0d7eb5e6c56f79d05cfee4fa6362"]
  is: true
  says: the Safe 0xfba30d9b holds UPGRADER_ROLE
  for: [action, notes]
- id: author
  source: "0x8e534962f6151d7991ad5043f54dedf3c6fe4743"
  file: src/NodeRegistry.sol
  line: 52
  has: "/// @title Covenants — NodeRegistry (identity, operator binding, IBE keys, markup)"
  says: the verified source names the Covenants protocol
  for: [notes, project]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registerNode and rotateKey call _verifyPop (NodeRegistry.sol:362,412), a Schnorr check with G1MSM 0x0c and no pairing; a key is marked mpkUsed for good"
  claims: "493b393fc2369552a5712eda0ac7a478b728e19b7fb2d4301022ff4024712ef4"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: covenants` is now backed by the existing `author` source check (line 52: \"/// @title Covenants \u2014 NodeRegistry (identity, operator binding, IBE keys, marku\"), which re-runs ok at the block."
  claims: "33807ee83797bfa73194bb54bfbdd4bc75a92b6fa73ea8aaf1ff2998946f6760"
related: []
---

## What happens

This registry admits a Covenants node's BLS12-381 key only with a Schnorr proof that the caller knows its secret,
checked with curve multiplication and no pairing. A quantum computer recovers the secret from the public key and claims
a victim's key first, which the registry then refuses its owner.

## Evidence

- In the [verified source](https://etherscan.io/address/0x8e534962f6151d7991ad5043f54dedf3c6fe4743#code), registerNode and rotateKey call _verifyPop, which checks z·P1 == R + c·mpk with the BLS12-381 G1 precompiles.

## Reviewer notes

### Mechanism

registerNode and prepareMigrationNode reach _validateRegistration, which requires a 48-byte key not used before, then
_verifyPop (lines 631-654): the challenge c hashes the operator binding, the compressed key and R; the check is
z·P1 == R + c·mpk with G1MSM (0x0c) and G1ADD (0x0b); then mpkUsed marks the key for good. rotateKey does the same,
bound to the node id. The proof exists to stop front-running of a victim's key; with the key's discrete logarithm a
forger defeats it. Nothing is paid or released on the check; registerNode also pulls the caller's own stake. The
registry is a UUPS proxy upgraded by UPGRADER_ROLE, held by a Safe. Whatever the registered BLS12-381 key protects
off chain (identity-based encryption for the market) is outside this contract's path; the on-chain check only
gates registration and rotation, releases nothing, and a forged proof at most front-runs a victim's own registration.
Rated LOW: an auxiliary check, nothing to take.

### Checks

- eth_getCode at block 26,588,000: 130 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x8e534962f6151d7991ad5043f54dedf3c6fe4743
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: no answer
- the verified source of 0x8e534962f6151d7991ad5043f54dedf3c6fe4743 can upgrade: _authorizeUpgrade in ProtocolUpgradeable does not always revert
- Sourcify/Blockscout for 0x9a2667ec55c769f49906d7ab718d36ae26c23be2: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x8e534962f6151d7991ad5043f54dedf3c6fe4743: verified, name NodeRegistry
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified implementation 0x8e534962; the role read on the proxy at block 26,588,000.
- Role logs: DEFAULT_ADMIN_ROLE and UPGRADER_ROLE granted to 0xfba30d9b at blocks 26,084,605-26,084,606 and revoked
  from the deployer 0x3046cf25 by block 26,091,296.
- Team from the source title (NodeRegistry.sol line 52): Covenants, formerly Nillion Dusk (lines 136-139).

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.
- 2026-12-09: second reading: the Schnorr proof-of-possession check, the key-burn, the UPGRADER_ROLE Safe; what the
  key protects off chain does not change the on-chain claim. Rated LOW at step 3 of the quantum-exposure table (the
  check guards only an auxiliary feature through which nothing can be taken).
