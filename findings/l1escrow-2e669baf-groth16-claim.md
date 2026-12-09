---
id: l1escrow-2e669baf-groth16-claim
format: 2
title: Zilliqa's migration escrow pays ZIL claims on quantum-forgeable proofs
status: confirmed
severity: MEDIUM
justification: A forged proof could redirect a migrated holder's ZIL; the fix is an implementation upgrade
  through a 48-hour timelock.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2e669bafbfcd5ac83dd87c00430d4e3e9cab4ddd"
  name: "L1Escrow"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2e669bafbfcd5ac83dd87c00430d4e3e9cab4ddd#code
  proxy_of: "0xa3d02e4535a195f687f4be3406f34e1d3f2aa030"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4b75fa2ad23a60cc9063bc886a36799711eef058"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade to a post-quantum claim verifier through the 48-hour timelock before a Merkle root is set.
evidence_level: source
checks:
- id: upgrade-gate
  source: '0xa3d02e4535a195f687f4be3406f34e1d3f2aa030'
  file: src/L1Escrow_v1.sol
  line: 184
  has: function _authorizeUpgrade(address) internal override onlyRole(DEFAULT_ADMIN_ROLE) {}
  says: only the admin role, held by the timelock, can upgrade the implementation.
  for:
  - action
  - justification
- id: recipient-signal
  source: '0xa3d02e4535a195f687f4be3406f34e1d3f2aa030'
  file: src/L1Escrow_v1.sol
  line: 399
  has: recipient = address(uint160(pubSignals[1]));
  says: the recipient of a ZK claim is a public input of the proof.
  for:
  - what
  - notes
- id: c1
  source: '0xa3d02e4535a195f687f4be3406f34e1d3f2aa030'
  file: src/verifier.sol
  line: 112
  has: let success := staticcall(sub(gas(), 2000), 7, mIn, 96, mIn, 64)
  says: the Groth16 verifier inherited by this implementation calls BN254 ecMul/ecAdd precompiles 7 and 6.
  for:
  - evidence-1
  - what
- id: c2
  source: '0xa3d02e4535a195f687f4be3406f34e1d3f2aa030'
  file: src/verifier.sol
  line: 182
  has: 'let pairingSuccess := staticcall('
  says: the pairing check ends in a staticcall to BN254 precompile 8.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim-fn
  source: '0xa3d02e4535a195f687f4be3406f34e1d3f2aa030'
  file: src/L1Escrow_v1.sol
  line: 404
  has: require(verifyProof(pA, pB, pC, pubSignals), InvalidZkProof());
  says: the ZK claim path pays out only after this Groth16 proof verifies.
  for:
  - evidence-1
  - what
- id: token
  call: '0x2e669bafbfcd5ac83dd87c00430d4e3e9cab4ddd'
  fn: TOKEN()(address)
  is: '0xe733c80e930bb5e6430ed19d7f1d22caeafb9a0c'
  says: the escrow pays out this ERC-20 (migrated ZIL).
  for:
  - evidence-2
  - what
- id: balance
  call: '0xe733c80e930bb5e6430ed19d7f1d22caeafb9a0c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2e669bafbfcd5ac83dd87c00430d4e3e9cab4ddd'
  is: '21000000000000000000000000000'
  says: ZIL held by the escrow, in raw token units (not in tools/tokens.json, so not priced).
  for:
  - evidence-2
  - what
- id: root
  call: '0x2e669bafbfcd5ac83dd87c00430d4e3e9cab4ddd'
  fn: root()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no Merkle root is set yet; only entitlement overrides could be claimed today.
  for:
  - notes
- id: admin
  call: '0x2e669bafbfcd5ac83dd87c00430d4e3e9cab4ddd'
  fn: defaultAdmin()(address)
  is: '0x4b75fa2ad23a60cc9063bc886a36799711eef058'
  says: DEFAULT_ADMIN_ROLE (who can upgrade) is a TimelockController.
  for:
  - action
  - justification
- id: delay
  call: '0x4b75fa2ad23a60cc9063bc886a36799711eef058'
  fn: getMinDelay()(uint256)
  is: '172800'
  says: the timelock's minimum delay is 48 hours.
  for:
  - action
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds on the node, including the source lines for the Groth16 pairing, the ZK claim gate, the proof-chosen recipient and the timelock-only upgrade. The card is clear, PQ-7 is classical-exposure, and MEDIUM fits: the verifier can be replaced by an upgrade through a live 48-hour timelock. The open question (when the root is set) does not bear on any claim."
  claims: "4a99f80dc4b2e609a6511c24fc494bec36e4139c81e1af02b4b775329482062e"
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok; project emptied since Zilliqa has not published this escrow's address; no other claim changed."
  claims: "4d9d5e026b4f8253a8f63dbe2f5860439cb75e66eae6462f32276dc50b8427de"
related: []
---

## What happens

This escrow holds the migrated ZIL token and pays a legacy Zilliqa account's claim once a Groth16 proof over BN254 verifies. A quantum attacker who holds the setup trapdoor could forge a proof naming any legacy account and redirect its claim.

## Evidence

- [claim](https://etherscan.io/address/0xa3d02e4535a195f687f4be3406f34e1d3f2aa030#code) pays out only after `verifyProof` (inherited Groth16 check) accepts the caller's proof.
- The escrow [holds](https://etherscan.io/token/0xe733c80e930bb5e6430ed19d7f1d22caeafb9a0c?a=0x2e669bafbfcd5ac83dd87c00430d4e3e9cab4ddd) 21,000,000,000 ZIL, the full migrated supply (unpriced).

## Reviewer notes

### Mechanism

`claim(pA,pB,pC,pubSignals,...)` (line 351) calls `_verifyZkClaim` (line 391), which requires `verifyProof` (the
Groth16Verifier this contract inherits) to accept before recording the proof as paid and paying out through
`_payout`. The verifier (lines 98-186) is a standard snarkjs-style Groth16 check: BN254 ecMul/ecAdd (precompiles 7
and 6) fold the public inputs, then a pairing staticcall to precompile 8 (line 182) decides the proof. The public
signals name an arbitrary `(oldAddress, newAddress)` pair, so a forged proof lets an attacker claim any legacy
account's entitlement to a `newAddress` of their choosing. `root()` is still zero (no Merkle root set), so today
only entitlement overrides (none recorded) could be claimed; the exposure applies once ZK claims open. The fix is
a new verifying key or a hash-based verifier, reachable only through `_authorizeUpgrade`'s DEFAULT_ADMIN_ROLE, held
by a TimelockController (48-hour minimum delay) whose proposer/executor/canceller is a Safe holding GUARDIAN_ROLE.

### Checks

- Header facts: this address (the proxy users call) at block 26,590,000; implementation 0xa3d02e45, admin a live
  TimelockController (48-hour delay).
- Ruled out: an immutable verifier -- `_authorizeUpgrade` is gated only by DEFAULT_ADMIN_ROLE (the timelock), so a
  new implementation can swap the verifying key or the whole check.
- Ruled out: ZK claims already draining the escrow -- `root()` is zero and `outstanding()` is zero; no claim has
  been paid yet.
- Not established: whether and when the escrow's root will be set; it does not change the rating.

### History

- 2026-12-09: created at block 26,549,528 (task #465: deployed after the study's snapshot). Judgment written: the
  ZK claim path trusts a BN254 Groth16 proof over an arbitrary (oldAddress, newAddress) pair, fixable only through
  the 48-hour timelock's upgrade; the escrow holds the full 21B ZIL migration supply, unpriced.
- 2026-12-09: checked by parithosh:01a257b2-5531 (task #670): MEDIUM kept at step 3 (the timelock can upgrade the verifier); the open question on when the root is set moved to Checks, as it does not bear on the rating.
- 2026-12-09: project emptied: the source names Zilliqa (its storage namespace and its token's name), but Zilliqa's migration page (zilliqa.com/migration.html, read 2026-12-09) has not published its Ethereum claim contract yet and warns that only addresses it publishes are real; nothing Zilliqa publishes names this address or its creator 0xeb09f73d. Checked by fradamt-agent:01a25c0f-b79c (task #750).
