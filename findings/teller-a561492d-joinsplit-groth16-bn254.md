---
id: teller-a561492d-joinsplit-groth16-bn254
format: 2
title: Nocturne pool releases deposits on proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: A forged BN254 Groth16 proof would release users' deposits; the fix is an upgrade by Nocturne's timelock.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xa561492dfc1a90418cc8b9577204d56c17cb32ff"
  name: "Teller"
  project: nocturne
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa561492dfc1a90418cc8b9577204d56c17cb32ff#code
  proxy_of: "0x721c1ecd8ddff9c38e614e5c3ff6bdcefcafde44"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x40eec91b339159c461112fd35a8f502da2f83c7d"
value:
  usd: 45991
  whose: users
  basis: held
activity:
  txs_90d:
  last: 2026-09-19
impact: funds-loss
action: Upgrade the Teller to a hash-based (STARK or WHIR) proof system, or ask depositors to withdraw first.
evidence_level: source
checks:
- id: verifier
  call: "0xa561492dfc1a90418cc8b9577204d56c17cb32ff"
  fn: _joinSplitVerifier()(address)
  is: "0xbe2810d1a29f9fb00ac97b0024bc7794f9c59046"
  says: the Teller checks spends with the JoinSplitVerifier contract
  for: [what, evidence-1]
- id: proof-gates-bundle
  source: "0x721c1ecd8ddff9c38e614e5c3ff6bdcefcafde44"
  file: contracts/Teller.sol
  line: 187
  has: require(success, "Batch JoinSplit verify failed");
  says: processBundle runs the operations only once every JoinSplit proof passes
  for: [what, evidence-1, justification]
- id: pays-handler
  source: "0x721c1ecd8ddff9c38e614e5c3ff6bdcefcafde44"
  file: contracts/Teller.sol
  line: 155
  has: AssetUtils.transferAssetTo(encodedAsset, address(_handler), value);
  says: the Teller sends its assets to the Handler that carries out the proven operations
  for: [what, justification]
- id: bn254-pairing
  source: "0xbe2810d1a29f9fb00ac97b0024bc7794f9c59046"
  file: contracts/libs/Pairing.sol
  lines: [135, 137]
  has: "success := staticcall( sub(gas(), 2000), 8,"
  says: the verifier decides with the BN254 pairing precompile (address 8)
  for: [what, evidence-2]
- id: fixed-key
  source: "0xbe2810d1a29f9fb00ac97b0024bc7794f9c59046"
  file: contracts/JoinSplitVerifier.sol
  lines: [9, 12]
  has: function verifyingKey() internal pure
  says: the Groth16 verifying key is written into the verifier's code
  for: [evidence-2, justification]
- id: verifier-set-once
  source: "0x721c1ecd8ddff9c38e614e5c3ff6bdcefcafde44"
  file: contracts/Teller.sol
  line: 85
  has: _joinSplitVerifier = IJoinSplitVerifier(joinSplitVerifier);
  says: the verifier is set in initialize, so only an upgrade of the Teller changes it
  for: [justification, action]
- id: upgrade-by-timelock
  call: "0x40eec91b339159c461112fd35a8f502da2f83c7d"
  fn: owner()(address)
  is: "0x47794ab20f45bdc18ef6ecbcb19e1fdf82c6e8db"
  says: the proxy's admin contract is owned by a timelock, which can upgrade the Teller
  for: [justification, action, notes]
- id: timelock-code
  code: "0x47794ab20f45bdc18ef6ecbcb19e1fdf82c6e8db"
  is: contract
  says: the admin's owner is a contract (a TimelockController)
  for: [notes]
- id: recent-bundles
  logs: "0xa561492dfc1a90418cc8b9577204d56c17cb32ff"
  topic: "0xfec2a67ed9b86b647c1349697f212d4dcdebf6f761d72814cf46fd58e21494c3"
  from: 26012256
  to: 26012593
  min: 5
  says: operations were proven and processed on 2026-09-19
  for: [notes]
- id: safe-proposes
  call: "0x47794ab20f45bdc18ef6ecbcb19e1fdf82c6e8db"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x29989e8695d3902f1d7feda2698fe526d2227941"]
  is: true
  says: the Teller's owner Safe may propose operations to the timelock
  for: [action, notes]
- id: no-delay
  call: "0x47794ab20f45bdc18ef6ecbcb19e1fdf82c6e8db"
  fn: getMinDelay()(uint256)
  is: 0
  says: the timelock has no minimum delay
  for: [notes]
- id: safe-threshold
  call: "0x29989e8695d3902f1d7feda2698fe526d2227941"
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs three of its owners
  for: [notes]
- id: open-executor
  call: "0x47794ab20f45bdc18ef6ecbcb19e1fdf82c6e8db"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0x0000000000000000000000000000000000000000"]
  is: true
  says: anyone may execute a proposed operation
  for: [notes]
- id: owner-06c32c-idle
  nonce: "0x06c32c5243f6d534f72d23232547aa8c134abc0c"
  is: 0
  says: this Safe owner has never sent a transaction
  for: [notes]
- id: owner-d4ed21-idle
  nonce: "0xd4ed21f7fde2c911b029ed836629af3fa31aefc3"
  is: 0
  says: this Safe owner has never sent a transaction
  for: [notes]
- id: owner-bfe761-idle
  nonce: "0xbfe761fed31b950feb146cf28c61e35e2a39788b"
  is: 0
  says: this Safe owner has never sent a transaction
  for: [notes]
- id: safe-owners
  call: "0x29989e8695d3902f1d7feda2698fe526d2227941"
  fn: getOwners()(address[])
  is:
  - "0x06c32c5243f6d534f72d23232547aa8c134abc0c"
  - "0xd4ed21f7fde2c911b029ed836629af3fa31aefc3"
  - "0xbfe761fed31b950feb146cf28c61e35e2a39788b"
  - "0x7f4aa0c9c0f5ce04a2afa0ef632a2059b106b49e"
  says: the Safe's four owners are the three keys above and one more address
  for: [justification, notes]
- id: owner-7f4aa0
  nonce: "0x7f4aa0c9c0f5ce04a2afa0ef632a2059b106b49e"
  is: 14
  says: the fourth owner has sent 14 transactions
  for: [notes]
- id: owner-06c32c-code
  code: "0x06c32c5243f6d534f72d23232547aa8c134abc0c"
  is: empty
  says: the first of the three idle owners is an EOA
  for: [notes]
- id: owner-d4ed21-code
  code: "0xd4ed21f7fde2c911b029ed836629af3fa31aefc3"
  is: empty
  says: the second of the three idle owners is an EOA
  for: [notes]
- id: owner-bfe761-code
  code: "0xbfe761fed31b950feb146cf28c61e35e2a39788b"
  is: empty
  says: the third of the three idle owners is an EOA
  for: [notes]
- id: project-repo
  ref: https://github.com/nocturne-xyz/protocol/blob/c0aa250c5d0585d0ad64f94b5272894ed98bb369/packages/contracts/contracts/Teller.sol
  says: Nocturne's protocol repository holds the Teller
  for: [project]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25bae-faff, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed as the checker of another model family (Zhipu GLM vs Claude finder). All checks re-ran ok at block 26588000, including the new getOwners read naming all four Safe owners, the nonce and code checks on them, and the Nocturne repository ref for the project. The open question is closed: three owners have never sent a transaction (presumed live) and one has sent 14, so the Safe can still reach its threshold of three and propose the upgrade; MEDIUM unchanged."
  claims: "e0fc88c540202fe758bfd2aae4e44e357baa8ac0c0bb1207b8696bd422b51b71"
related: []
---
## What happens

The Teller holds the deposits of the Nocturne privacy pool. It runs a withdrawal or transfer only when a Groth16 proof over the BN254 curve passes. A quantum attacker who recovers the setup trapdoor from the verifying key can prove spends of notes that do not exist and empty the pool.

## Evidence

- [processBundle](https://etherscan.io/address/0x721c1ecd8ddff9c38e614e5c3ff6bdcefcafde44#code) runs operations only after every JoinSplit proof passes, then sends the pool's assets to the Handler.
- [The verifier](https://etherscan.io/address/0xbe2810d1a29f9fb00ac97b0024bc7794f9c59046#code) has its key written into its code and decides with the BN254 pairing precompile.

## Reviewer notes

### Mechanism

`processBundle` (Teller.sol lines 164-224) computes each operation's digest, extracts the JoinSplit proofs and public inputs, and calls `_joinSplitVerifier.verifyProof` or `batchVerifyProofs` (lines 243-247); line 187 reverts unless they pass. The Handler then processes each operation and pulls assets with `requestAsset` (line 155). The verifier (0xbe28…9046) is Groth16 with a hard-coded key (`verifyingKey()`, line 9) and the precompiles 6, 7 and 8 (Pairing.sol lines 78, 101, 135-137). With the trapdoor a prover satisfies the pairing for any public inputs (nullifiers, new note commitments, the operation digest), so a forged operation spends value that no deposit backs. The verifier address is set only in `initialize` (line 85); the owner can only pause (line 108).

### Checks

- Block 26,588,000: the proxy points at 0x721c…de44; its admin 0x40ee…3c7d is owned by TimelockController 0x4779…E8Db, whose ProxyAdmin can upgrade the Teller to a new verifier. The Teller's owner is a Safe (0x2998…7941) whose last transaction Blockscout lists on 2024-05-06. That Safe has four EOA owners read at the block: three have never sent a transaction (presumed live) and one has sent 14. With threshold three of four, the Safe can still reach its threshold and holds the timelock's proposer role, the timelock has no delay and anyone may execute, so the Safe alone can upgrade the Teller.
- Holdings: WETH, rETH and DAI, $45,991 at the block.
- Activity: Blockscout lists six processBundle transactions in the 90 days to the block (one on 2026-09-09, five on 2026-09-19), all from one bundler; the 90-day count with internal calls was not measured.
- Not checked: the Handler's own paths (0x33ab…19CD, a proxy).

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: filed as a candidate, MEDIUM (exposure rubric: the fix is an upgrade).
- 2026-12-09: checked for #852 by parithosh:01a25bae-faff; closed the open question: the Safe's four owners are EOAs read at the block, three with no transaction ever (presumed live) and one with 14, so it can still reach its threshold of three and propose the upgrade. Also backed the project with Nocturne's protocol repository. Rating MEDIUM unchanged.
