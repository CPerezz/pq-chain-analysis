---
id: zasset-f0000101-redeem-groth16-bn254
format: 2
title: Union zUSDC mints on redeem proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: A forged BN254 Groth16 proof and attestor signature would mint unbacked zUSDC; the fix is an upgrade.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf0000101561619d8a61abd045f47af4f41afe62d"
  name: "ZAsset"
  project: union
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf0000101561619d8a61abd045f47af4f41afe62d#code
  proxy_of: "0x410e4b64d6333a20bc8bcad4e38c3b2fb8f0d4e4"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last: 2026-02-02
impact: funds-loss
action: Upgrade redeem to a hash-based (STARK or WHIR) proof and a post-quantum attestor signature.
evidence_level: source
checks:
- id: project-repo
  ref: "https://github.com/unionlabs/union/blob/031785bb6dc6b957c624e62bc64c184409c97d7b/deployments/deployments.json#L592"
  says: "Union's own deployment list names this token's manager at line 592 and its IBC handler at 638"
  for: [project]
- id: redeem-proof
  source: "0x410e4b64d6333a20bc8bcad4e38c3b2fb8f0d4e4"
  file: contracts/ZAsset.sol
  lines: [286, 288]
  has: Verifier.verifyProof( proof, commitments, commitmentPok, [uint256(inputsHash)] );
  says: redeem checks a Groth16 proof over the hash of its inputs
  for: [what, evidence-1, justification]
- id: redeem-mints
  source: "0x410e4b64d6333a20bc8bcad4e38c3b2fb8f0d4e4"
  file: contracts/ZAsset.sol
  line: 290
  has: _mint(beneficiary, redeemAmount);
  says: a passing redeem mints zUSDC to the beneficiary it names
  for: [what, evidence-1, justification]
- id: attestor-sig
  source: "0x410e4b64d6333a20bc8bcad4e38c3b2fb8f0d4e4"
  file: contracts/ZAsset.sol
  lines: [245, 249]
  has: $.attestor, attestedMessage, signature
  says: redeem also needs a signature by the attestor
  for: [what, justification]
- id: attestor
  call: "0xf0000101561619d8a61abd045f47af4f41afe62d"
  fn: attestor()(address)
  is: "0xdb2cef6d390d344b46757e2cee24447a3bcc808f"
  says: the attestor is 0xdb2c…808f
  for: [notes]
- id: attestor-eoa
  code: "0xdb2cef6d390d344b46757e2cee24447a3bcc808f"
  is: empty
  says: the attestor is a key, not a contract, so its signature is ECDSA
  for: [justification, notes]
- id: bn254-pairing
  source: "0x410e4b64d6333a20bc8bcad4e38c3b2fb8f0d4e4"
  file: contracts/ZAsset.sol
  line: 907
  has: success := staticcall(gas(), PRECOMPILE_VERIFY, f, 0x300, f, 0x20)
  says: the proof is decided with the BN254 pairing precompile (0x08)
  for: [what, evidence-2]
- id: precompile-8
  source: "0x410e4b64d6333a20bc8bcad4e38c3b2fb8f0d4e4"
  file: contracts/ZAsset.sol
  line: 322
  has: uint256 constant PRECOMPILE_VERIFY = 0x08;
  says: PRECOMPILE_VERIFY is the BN254 pairing precompile
  for: [evidence-2]
- id: unwrap
  call: "0xf0000101561619d8a61abd045f47af4f41afe62d"
  fn: underlying()(address)
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: zUSDC wraps USDC, which redeem can pay out directly when asked to unwrap
  for: [what, notes]
- id: upgrade-restricted
  source: "0x410e4b64d6333a20bc8bcad4e38c3b2fb8f0d4e4"
  file: contracts/UnionversalToken.sol
  lines: [243, 245]
  has: internal override restricted {}
  says: upgrades are allowed to whoever the access manager authorises
  for: [justification, action]
- id: authority
  call: "0xf0000101561619d8a61abd045f47af4f41afe62d"
  fn: authority()(address)
  is: "0x40cdff51ae7487e0b4a4d6e5f86eb15fb7c1d9f4"
  says: the access manager is 0x40cd…d9f4
  for: [notes]
- id: safe-can-upgrade
  call: "0x40cdff51ae7487e0b4a4d6e5f86eb15fb7c1d9f4"
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - "0x6a742078f90c2e16d8c9f83e41749410c314edd4"
  - "0xf0000101561619d8a61abd045f47af4f41afe62d"
  - "0x4f1ef286"
  is:
  - "true"
  - "0"
  says: the access manager lets the Safe 0x6a74…edd4 call upgradeToAndCall on this token at once
  for: [justification, action, notes]
- id: safe-threshold
  call: "0x6a742078f90c2e16d8c9f83e41749410c314edd4"
  fn: getThreshold()(uint256)
  args: []
  is: "5"
  says: that Safe needs five signatures
  for: [notes]
- id: last-redeem
  logs: "0xf0000101561619d8a61abd045f47af4f41afe62d"
  topic: "0xdc013715024602616599d62723b14eed2b92fbefe85c725f99328116524b23a2"
  from: 24369405
  to: 24369405
  min: 1
  says: a redeem ran on 2026-02-02
  for: [notes]
- id: usdc-held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xf0000101561619d8a61abd045f47af4f41afe62d"]
  is: 57
  says: the contract holds 0.000057 USDC
  for: [notes]
- id: supply
  call: "0xf0000101561619d8a61abd045f47af4f41afe62d"
  fn: totalSupply()(uint256)
  is: 86
  says: zUSDC's supply is 86 base units
  for: [notes]
- id: sig-in-calldata
  source: "0x410e4b64d6333a20bc8bcad4e38c3b2fb8f0d4e4"
  file: contracts/ZAsset.sol
  line: 220
  has: bytes calldata signature,
  says: the attestor's signature is an argument of redeem, so every redeem publishes one
  for: [notes]
- id: union-manager
  call: '0xf0000101561619d8a61abd045f47af4f41afe62d'
  fn: authority()(address)
  is: '0x40cdff51ae7487e0b4a4d6e5f86eb15fb7c1d9f4'
  says: the token's access manager is Union's manager contract
  for:
  - notes
- id: union-core
  call: '0xf0000101561619d8a61abd045f47af4f41afe62d'
  fn: ibcHandler()(address)
  is: '0xee4ea8d358473f0fcebf0329feed95d56e8c04d7'
  says: the token's IBC handler is Union's core contract
  for:
  - notes
- id: team-line
  source: "0x410e4b64d6333a20bc8bcad4e38c3b2fb8f0d4e4"
  file: contracts/ZAsset.sol
  line: 68
  has: "// union ibc handler"
  says: the verified source names the union IBC handler it serves
  for: [project]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem (ZAsset.sol:211-296) checks the ECDSA attestor (245-249) and a Groth16 proof that reverts on failure (907-915, precompile 0x08), then mints (290) or unwraps USDC; upgrade restricted to Safe"
  claims: "b237c4384ecd404ee442652faac5bc76a84a8a1a3c468281a71b9a56d213a9c6"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem (ZAsset.sol:211-296) checks the ECDSA attestor (245-249) and a Groth16 proof that reverts on failure (907-915, precompile 0x08), then mints (290) or unwraps USDC; upgrade restricted to Safe"
  claims: "fcabeb1c9a6e7c1b575e04fbd9cdcad1c7c0f04858dd55fadef73b7aaa0eff47"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: this token's authority() and ibcHandler() are 0x40cdff51...d9f4 and 0xee4ea8d3...04d7, which Union's own deplo"
  claims: "0275f8ae4b2e53de06e5791ce81b31a7851445db4598b08fa6657ee8361eeda1"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team is pinned: Union's own deployment list names this token's manager and IBC handler at a full commit; the redeem, attestor, pairing and authority checks re-run at the block."
  claims: "ea5fa1e2b68e46a40fe9b5faedb35710d822a1d079e0cf6afb1759d78cd2a389"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem verifies a Groth16 proof before releasing the asset; the verified source names the union IBC handler, which backs the project"
  claims: "c1689cb34a25ea02b18e556e15cf77d2a7f3e0a511e56e11d29305a56e7aef90"
related: []
---

## What happens

zUSDC is Union's private wrapped USDC. Its redeem mints zUSDC, or pays USDC, when a Groth16 proof over the BN254 curve and an attestor's ECDSA signature both pass. A quantum attacker who recovers the setup trapdoor and the attestor's key can mint zUSDC that no deposit backs.

## Evidence

- [redeem](https://etherscan.io/address/0x410e4b64d6333a20bc8bcad4e38c3b2fb8f0d4e4#code) mints to the beneficiary once the attestor's signature and the Groth16 proof pass.
- The [proof check](https://etherscan.io/address/0x410e4b64d6333a20bc8bcad4e38c3b2fb8f0d4e4#code) ends in the BN254 pairing precompile.

## Reviewer notes

### Mechanism

`redeem` (ZAsset.sol lines 211-296) adds the amount to the nullifier's redeemed balance, checks the attestor's signature over `attestedMessage` with `SignatureCheckerLib` (lines 245-249), reads up to four light-client state roots from the IBC handler, hashes them with the chain id, nullifier, amounts, attestation and beneficiary, and calls `Verifier.verifyProof` (line 286), a Groth16 verifier with a Pedersen commitment (pairing at line 866 for the commitment, line 907 for the proof, precompile 0x08 at line 322). It then mints `redeemAmount` to the beneficiary (line 290) and, with `unwrap`, burns it and sends USDC (line 293). With the trapdoor and the attestor's key (an account without code), a forged redeem mints any amount under a fresh nullifier. The contract is UUPS; upgrades are `restricted` by the access manager (UnionversalToken.sol line 245).

### Checks

- Block 26,588,000: proxy over 0x410e…d4e4; holds 0.000057 USDC; zUSDC supply 86 base units.
- Activity: the last events Blockscout lists (Redeemed, Attested, Withdrawn) are in block 24,369,405 (2026-02-02); the 90-day count was not measured.
- Upgrade: the access manager lets the Safe `0x6a74…edd4` call `upgradeToAndCall` with no delay, and that Safe needs 5 signatures (second reading, #338; re-read here). The attestor's nonce is 0, but each redeem carries its signature in calldata, from which its public key follows.
- Team: this token's authority() and ibcHandler() are 0x40cdff51...d9f4 and 0xee4ea8d3...04d7, which Union's own deployment list names manager and core on Ethereum (unionlabs/union, deployments/deployments.json lines 592 and 638 at 031785bb).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000; filed as a candidate, MEDIUM (exposure rubric: the fix is an upgrade).
- 2026-12-09: team name checked for #582.
