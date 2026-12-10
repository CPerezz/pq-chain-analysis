---
id: contract-4cffd7bc-attestation-signer
format: 2
title: Tokenised-stock desk settles trades on attestations recovered with ECDSA
status: confirmed
severity: MEDIUM
justification: Forged attestation and price keys sign trades drawn on the vault; a 3-signature Safe can upgrade, so MEDIUM.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xeb1f0da5d7a4dd5910b2c298be82343f4057bae4ff77261f036480f72f9cef68.sol
  proxy_of: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  copies: 1
  family:
  upgradeable: 'yes'
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the attestation check to a post-quantum signer before a signed trade is settled against the vault.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: fn-1
  bytecode: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  has: 63d0e6ceb0
  says: the implementation dispatches 0xd0e6ceb0
  for:
  - what
- id: fn-2
  bytecode: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  has: 63801e6da3
  says: the implementation dispatches 0x801e6da3
  for:
  - what
- id: recover
  bytecode: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the implementation recovers signers with ECDSA
  for:
  - what
  - evidence-2
- id: signer-role
  bytecode: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  has: 7fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70
  says: the code has a SIGNER_ROLE constant
  for:
  - what
  - justification
- id: signer-grant
  logs: '0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  from: 26491437
  to: 26590000
  count: 1
  has: f8daf0dff9d81791aa96d05f314544f8123abb42
  says: SIGNER_ROLE was granted once, to 0xf8daf0df
  for:
  - what
  - justification
- id: has-role
  call: '0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xf8daf0dff9d81791aa96d05f314544f8123abb42'
  is: 'true'
  says: 0xf8daf0df holds SIGNER_ROLE at the block
  for:
  - what
  - justification
- id: trade
  tx: '0x4e35dfc3cd19f9a7dae4c397c4655ce3260a376a84c3cd5b2f957fc497df71d9'
  to: '0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782'
  ok: 'true'
  says: a signed redemption burned the token and paid USDC from the vault
  for:
  - what
  - evidence-1
- id: trades
  logs: '0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782'
  topic: '0x58075dd4ed2d2ac5aad1e09325aea8323802c1d3953b443f00b27d619467af18'
  from: 26491437
  to: 26590000
  count: 2
  says: two attested trades were executed
  for:
  - what
- id: upgrade-path
  selector: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  fn: upgradeToAndCall(address,bytes)
  says: an upgrade entry point exists
  for:
  - justification
  - action
- id: proxiable
  selector: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  fn: proxiableUUID()
  says: the implementation is UUPS
  for:
  - notes
- id: roles
  selector: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  fn: hasRole(bytes32,address)
  says: the implementation carries an access-control role table
  for:
  - notes
- id: signer-role-required
  bytecode: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  has: 7fed82e8858f919528fd86c81da277f0812ef4876fae8bc5251645af9640d3f49f602052604090205460ff1615610b0957
  says: both trade paths look up the recovered address under SIGNER_ROLE and revert (0x127a982d) when it lacks the role
  for: [what, justification, evidence-2]
- id: price-verifier
  call: '0x0c5a87755d44951e90e6437cb316d52dbe825103'
  data: '0x5010af4d'
  is: '0x000000000000000000000000829dae331f263d3d64a31e9f97e34bc4f1dd5445'
  says: the desk's manager names 0x829dae33 as the verifier of the price report each trade carries
  for: [what, notes]
- id: price-verify-fn
  bytecode: '0x829dae331f263d3d64a31e9f97e34bc4f1dd5445'
  has: 6314be5146
  says: the price verifier exposes the function the trade calls with the report (0x14be5146)
  for: [what, notes]
- id: price-ecdsa
  bytecode: '0x829dae331f263d3d64a31e9f97e34bc4f1dd5445'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the price verifier recovers its signer with ECDSA
  for: [what, justification]
- id: upgrader-role
  call: '0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x7fd7a3af05065fceebbda0b021206943423e4fdc'
  is: true
  says: the Safe 0x7fd7a3af holds UPGRADER_ROLE
  for: [justification, action]
- id: upgrader-gate
  bytecode: '0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea'
  has: 335f9081527fab71e3f32666744d246edff3f96e4bdafee2e9867098cdd118a979a7464786a8
  says: the code checks the caller against the UPGRADER_ROLE member table
  for: [justification, action]
- id: upgrader-threshold
  call: '0x7fd7a3af05065fceebbda0b021206943423e4fdc'
  fn: getThreshold()(uint256)
  is: 3
  says: the upgrading Safe needs three signatures
  for: [justification]
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25e85-3d95-7593-a99b-33ff9fa9d839, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: trace of 0x4e35dfc3 shows ecrecover to SIGNER_ROLE holder 0xf8daf0df gating a burn plus USDC paid from the vault; price verifier 0x829dae33 also ECDSA; no ERC-1271 or unsigned trade path"
  claims: "4077cc87b7d740b1491b3e16d89dff8583b802389c8059363fd6249d873454e1"
- who: "skylenet:T-01a25e85-3d95-7593-a99b-33ff9fa9d839, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Trace of 0x4e35dfc3 shows ecrecover to the sole SIGNER_ROLE holder gating a burn plus vault USDC paid; price verifier also ECDSA; no ERC-1271 or unsigned trade path; no duplicate."
  claims: "9b6c588963c89bb2b9bdd39d78f475efbece340ff6fa849311f46b9ede5bac2a"
- who: "skylenet:T-01a25e85-3d95-7593-a99b-33ff9fa9d839, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: checks settle it: tx 0x4e35dfc3 recovers the sole SIGNER_ROLE holder via ecrecover gating a burn plus vault USDC, price verifier 0x829dae33 also ECDSA, no ERC-1271 or unsigned trade path, no duplicate filed"
  claims: "7fcb4a4282438c3c9f5a7d5115d7cde7aa44d1cfbe5f22f50a80a1633cf9187e"
related: []
---

## What happens

This contract mints and redeems a tokenised stock against USDC held by a vault. Each trade needs an attestation from the key holding its signer role and a price report a separate verifier checks, both ECDSA. A quantum computer that recovers both keys could sign trades drawn on the vault.

## Evidence

- [A redemption](https://etherscan.io/tx/0x4e35dfc3cd19f9a7dae4c397c4655ce3260a376a84c3cd5b2f957fc497df71d9) burned the stock token and paid USDC from the vault on a signed attestation.
- The [decompiled code](code/0xeb1f0da5d7a4dd5910b2c298be82343f4057bae4ff77261f036480f72f9cef68.sol) recovers the attestation signer with ECDSA and reverts unless it holds the signer role, which one account holds.

## Reviewer notes

### Mechanism

d0e6ceb0 and 801e6da3 take a 0x140-byte struct (the recipient and USDC among its words) and a 65-byte signature, plus a second signed blob; recovery is OZ tryRecover (pc 15301). In tx 0x4e35dfc3 0.0556 rAAPL was burned and 19.89 USDC paid from 0xff93671f. Roles from logs: SIGNER 0xf8daf0df, OPERATOR 0x6c5b3fda, UPGRADER 0x7fd7a3af (a Safe), CONFIGURER 0xdf8f9e82, admin moved from 0x5f55fd9f to 0xe6568007; vault 0xf880f418, manager 0x0c5a8775. UUPS.

### Checks

- eth_getCode at block 26,590,000: 130 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x4cffd7bc4bbe8f8ef645bd612d749c6eebb72782: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x1d10ff0eeaf99c889aebc6ccacf90db66d00f0ea: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out an ERC-1271 path: no isValidSignature selector in the implementation.
- Holdings of this address: none on Blockscout; the USDC sits elsewhere (0xff93671f / the vault).

### History

- 2026-12-10: read for #1040 by skylenet: the recovered attestation signer must hold SIGNER_ROLE (both trade paths load its member slot and revert with 0x127a982d otherwise; the redemption's trace read that slot for 0xf8daf0df), and the second blob is a price report that 0x829dae33, named by the manager, recovers with ECDSA (0xff7e6157 in the redemption). UPGRADER_ROLE is a Safe that needs three signatures. Questions closed; confirmed at MEDIUM.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
- 2026-12-09: the implementation is UUPS (upgradeToAndCall, proxiableUUID) with an access-control role table and a Safe among the role holders, so an upgrade fixes it: rated MEDIUM, funds-loss on the USDC the trades draw from the vault.
