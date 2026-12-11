---
id: consolidationschecker-033e5bae-consolidation-quorum
format: 2
title: StakeWise consolidations open on six forgeable oracle signatures
status: candidate
severity: LOW
justification: Nothing can be taken through the check; a forged approval only lets a consolidation track an unlisted destination.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-11
block: 26604000
contract:
  address: "0x033e5bae5bdc459cbb7d388b41a9d62020be810f"
  name: "ConsolidationsChecker"
  project: stakewise
  label:
  code: verified
  code_url: https://etherscan.io/address/0x033e5bae5bdc459cbb7d388b41a9d62020be810f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Recut the oracle committee to post-quantum keys through the Keeper owner, and plan a vault upgrade that verifies them.
evidence_level: source
checks:
- id: recover
  source: '0x033e5bae5bdc459cbb7d388b41a9d62020be810f'
  file: contracts/validators/ConsolidationsChecker.sol
  line: 85
  has: 'currentOracle = ECDSA.recover(data, signatures[startIndex:startIndex + _signatureLength]);'
  says: each oracle signature is recovered with ECDSA in the checker's own code
  for:
  - evidence-1
  - what
- id: inset
  source: '0x033e5bae5bdc459cbb7d388b41a9d62020be810f'
  file: contracts/validators/ConsolidationsChecker.sol
  line: 88
  has: 'if (currentOracle <= lastOracle || !_keeper.isOracle(currentOracle)) {'
  says: the recovered address must be a Keeper oracle, in ascending order, or the check fails
  for:
  - evidence-1
  - what
- id: min-oracles
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: validatorsMinOracles()(uint256)
  is: '6'
  says: six oracle signatures are required
  for:
  - what
  - justification
- id: total-oracles
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: totalOracles()(uint256)
  is: '11'
  says: the Keeper lists eleven oracles
  for:
  - what
- id: oracle-listed
  call: '0x6b5815467da09daa7dc83db21c9239d98bb487b5'
  fn: isOracle(address)(bool)
  args:
  - '0x624ec1141eb0c3be58b382737718852665c35cf0'
  is: 'true'
  says: the Keeper's oracle list holds the committee's keys
  for:
  - what
- id: vault-call
  source: '0xf113bfd6423291b1dd2ca76f897bff54456e7c88'
  file: contracts/vaults/modules/VaultValidators.sol
  line: 167
  has: 'IConsolidationsChecker(_consolidationsChecker).verifySignatures(address(this), validators, oracleSignatures);'
  says: a vault calls the checker to approve consolidating into an untracked destination validator
  for:
  - evidence-2
  - what
- id: manager-gate
  source: '0xf113bfd6423291b1dd2ca76f897bff54456e7c88'
  file: contracts/vaults/modules/VaultValidators.sol
  line: 159
  has: 'if (!_isValidatorsManager(validators, bytes32(validatorsManagerNonce), validatorsManagerSignature)) {'
  says: the vault also requires its validators manager, so the oracle quorum is one of two gates
  for:
  - what
- id: dest-track
  source: '0xf113bfd6423291b1dd2ca76f897bff54456e7c88'
  file: contracts/libraries/ValidatorUtils.sol
  line: 275
  has: 'v2Validators[destPubKeyHash] = true;'
  says: an approved consolidation marks the destination validator as the vault's own
  for:
  - what
- id: project
  source: '0x033e5bae5bdc459cbb7d388b41a9d62020be810f'
  file: contracts/validators/ConsolidationsChecker.sol
  line: 13
  has: '@author StakeWise'
  says: the verified source names the team
  for:
  - project
sources:
- who: "skylenet:T-01a263ab-e7a5-7169-8360-edd83918a4bf"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

StakeWise's ConsolidationsChecker verifies the oracle committee's signatures that let a vault consolidate validators
into a destination it has not registered. Six of eleven forgeable ECDSA keys open it, and the vaults' checker
address is fixed in their code, so the fix is a new deployment.

## Evidence

- [ConsolidationsChecker](https://etherscan.io/address/0x033e5bae5bdc459cbb7d388b41a9d62020be810f#code) recovers six
  oracle signatures with ECDSA and requires each to be a Keeper-listed oracle.
- [VaultValidators.consolidateValidators](https://etherscan.io/address/0xf113bfd6423291b1dd2ca76f897bff54456e7c88#code)
  calls the checker and then marks the destination validator as the vault's own.

## Reviewer notes

### Mechanism

A vault's consolidateValidators (contracts/vaults/modules/VaultValidators.sol, line 153) first requires the vault to
be collateralized and its validators manager to approve (line 159 — the manager signature or the manager calling,
the second gate beside the oracle quorum). With oracleSignatures provided, it calls
IConsolidationsChecker(_consolidationsChecker).verifySignatures (line 167); the checker (contracts/validators/
ConsolidationsChecker.sol) hashes the vault and validator list under its EIP-712 domain, recovers
_keeper.validatorsMinOracles() (6) signatures in ascending order (line 85), and requires each signer to be in the
Keeper's oracle list (line 88, eleven oracles). An approved consolidation then marks the destination public key as
the vault's own (contracts/libraries/ValidatorUtils.sol, line 275), where an unapproved one must already be tracked.

The checker is a standalone contract with no owner, and the vaults hold its address as an immutable, so no call can
re-point it: the fix is a new checker plus a vault implementation upgrade, and the oracle keys are replaced through
the Keeper's owner. A quantum computer recovers six oracle keys from the public keys leaked by any past signature
batch and approves consolidations the oracles never saw; together with the vault's manager key it re-points
validator accounting. Nothing is taken by the approval itself, hence LOW.

### Checks

- The quorum values read from the Keeper at the block: validatorsMinOracles 6, totalOracles 11, and a listed oracle.
- The vault caller is a live implementation (GenesisVault's code at the block delegates to 0xf113bfd6).
- Ruled out: the consolidation alone moves balances between the vault's own beacon validators and pays a queue fee;
  the manager gate and collateralization check stand beside the oracle quorum.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26604000.
- 2026-12-11: refiled on work/1729-stakewise-consolidations after a truncation during the branch move; content as
  verified.
