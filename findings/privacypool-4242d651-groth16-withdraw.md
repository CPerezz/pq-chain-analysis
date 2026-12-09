---
id: privacypool-4242d651-groth16-withdraw
format: 2
title: A Fhenix privacy pool pays withdrawals on quantum-forgeable Groth16 proofs
status: confirmed
severity: MEDIUM
justification: A forged proof could withdraw others' deposits; the fix is an upgrade by the pool's 2-of-3 Safe.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4242d651ac54bf8e96a782aa4218a3c1308ee659"
  name: "PrivacyPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4242d651ac54bf8e96a782aa4218a3c1308ee659#code
  proxy_of: "0xd9a47cf770358299fa63e02423c9cb009e1df1d8"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x565341f00f44c7e0937cad264ced2ba0642515eb"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade to a post-quantum (hash-based) proof verifier and move notes to the new circuit.
evidence_level: source
checks:
- id: v1
  call: '0x4242d651ac54bf8e96a782aa4218a3c1308ee659'
  fn: 'verifier()(address)'
  is: '0xc284f199ed4376b1a19ad5a052469bbbb87c38eb'
  says: 'the pool''s verifier for 2-input transactions is the Groth16Verifier 0xc284f199'
  for:
  - what
  - evidence-1
- id: v16
  call: '0x4242d651ac54bf8e96a782aa4218a3c1308ee659'
  fn: 'verifier16()(address)'
  is: '0x057f3abc5e4892214b8d7cb33c4cb40039221540'
  says: 'the pool''s verifier for 16-input transactions is the Groth16Verifier16 0x057f3abc'
  for:
  - what
  - notes
- id: verify1
  source: '0xd9a47cf770358299fa63e02423c9cb009e1df1d8'
  file: project/contracts/PrivacyPool.sol
  line: 806
  has: 'ok = verifier.verifyProof(_proof.a, _proof.b, _proof.c, input);'
  says: 'a 2-input transaction is checked by the verifier''s Groth16 verifyProof'
  for:
  - what
  - evidence-1
- id: verify16
  source: '0xd9a47cf770358299fa63e02423c9cb009e1df1d8'
  file: project/contracts/PrivacyPool.sol
  line: 812
  has: 'ok = verifier16.verifyProof(_proof.a, _proof.b, _proof.c, input);'
  says: 'a 16-input transaction is checked by verifier16'
  for:
  - notes
- id: reject
  source: '0xd9a47cf770358299fa63e02423c9cb009e1df1d8'
  file: project/contracts/PrivacyPool.sol
  line: 814
  has: 'if (!ok) revert InvalidProof();'
  says: 'the transaction reverts unless the proof verifies'
  for:
  - what
  - evidence-1
- id: transactpath
  source: '0xd9a47cf770358299fa63e02423c9cb009e1df1d8'
  file: project/contracts/PrivacyPool.sol
  line: 723
  has: '_verifyProof(_proof, _extData);'
  says: 'every transact and deposit goes through the proof check'
  for:
  - what
- id: withdraw
  source: '0xd9a47cf770358299fa63e02423c9cb009e1df1d8'
  file: project/contracts/PrivacyPool.sol
  line: 735
  has: '_createObligation(kind, _extData.asset, _extData.recipient, FHE.asEuint64(uint256(-extAmount) - fee));'
  says: 'a withdrawal creates a payout of the amount to the recipient the transaction names'
  for:
  - what
  - evidence-1
  - justification
- id: payout
  source: '0xd9a47cf770358299fa63e02423c9cb009e1df1d8'
  file: project/contracts/PrivacyPool.sol
  line: 945
  has: 'sent = FHE.receiveEuint64FromCall(wrapper.confidentialTransfer(o.to, share), address(wrapper));'
  says: 'the payout sends the pool''s confidential tokens to that recipient'
  for:
  - what
  - evidence-1
- id: pairing
  source: '0xc284f199ed4376b1a19ad5a052469bbbb87c38eb'
  file: project/contracts/Verifier.sol
  line: 188
  has: 'let success := staticcall(sub(gas(), 2000), 8, _pPairing, 768, _pPairing, 0x20)'
  says: 'the verifier''s check ends in the BN254 pairing precompile at address 8'
  for:
  - what
  - evidence-1
  - justification
  - action
- id: used
  call: '0x4242d651ac54bf8e96a782aa4218a3c1308ee659'
  fn: 'nextIndex()(uint32)'
  is: '27'
  says: '27 note commitments have been inserted: the pool is in use'
  for:
  - evidence-2
- id: asset1
  call: '0x4242d651ac54bf8e96a782aa4218a3c1308ee659'
  fn: 'assets(uint32)(address,address,uint8)'
  args:
  - 1
  is:
  - '0xC7C9099D893Fbf113b063686cddFfEc307893956'
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  - '1'
  says: 'asset 1 is USDC, held through its confidential wrapper 0xc7c9099d'
  for:
  - evidence-2
  - whose
- id: paowner
  call: '0x565341f00f44c7e0937cad264ced2ba0642515eb'
  fn: 'owner()(address)'
  is: '0x8e9bB503fe076699bc1c1368D63D635b712D4161'
  says: 'the ProxyAdmin''s owner is a Safe'
  for:
  - evidence-3
  - justification
  - action
- id: upgrade
  source: '0x565341f00f44c7e0937cad264ced2ba0642515eb'
  file: lib/openzeppelin-contracts/contracts/proxy/transparent/ProxyAdmin.sol
  line: 38
  has: 'function upgradeAndCall('
  says: 'the ProxyAdmin''s owner can upgrade the pool''s implementation'
  for:
  - evidence-3
  - justification
  - action
- id: threshold
  call: '0x8e9bb503fe076699bc1c1368d63d635b712d4161'
  fn: 'getThreshold()(uint256)'
  is: '2'
  says: 'the Safe needs 2 of its owners'' signatures'
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: Every check holds on the node: both Groth16 verifiers gate transact and deposit, a withdrawal pays the recipient the transaction names, and the pool is in use. PQ-7 is classical-exposure; MEDIUM fits, since the verifiers are set only at initialisation and the fix is an implementation upgrade by the ProxyAdmin's 2-of-3 Safe. The open question (encrypted balances) bears on no claim."
  claims: "96c15d4949f3b58db778a0e4c19b246c514022ca5c98872b3435232ffdfc9617"
related: []
---

## What happens

This multi-asset privacy pool (Fhenix confidential tokens) accepts a transfer or withdrawal when a Groth16 proof over BN254 verifies, then pays the named recipient from the pool. With the setup's secret, which a quantum computer could recover, a forged proof could withdraw others' deposits.

## Evidence

- [The pool](https://etherscan.io/address/0xd9a47cf770358299fa63e02423c9cb009e1df1d8#code) requires its [Groth16 verifier](https://etherscan.io/address/0xc284f199ed4376b1a19ad5a052469bbbb87c38eb#code) to accept before it pays a withdrawal to the recipient the transaction names.
- [The pool](https://etherscan.io/address/0x4242d651ac54bf8e96a782aa4218a3c1308ee659) is in use: 27 notes are recorded, in USDC and WETH held through their confidential wrappers.
- [Its ProxyAdmin](https://etherscan.io/address/0x565341f00f44c7e0937cad264ced2ba0642515eb#code) is owned by a 2-of-3 Safe, which can upgrade the pool.

## Reviewer notes

### Mechanism

`transact`, `deposit` and `finalizeDeposit` call `_verifyProof` (line 723), which after the root, nullifier and extData checks runs `verifier.verifyProof` (2 inputs, line 806) or `verifier16.verifyProof` (16 inputs, line 812), both snarkjs Groth16 verifiers on BN254 (pairing at Verifier.sol line 188), and reverts on failure (line 814). For a withdrawal `_transact` creates an obligation for the recipient named in extData (line 735) and `_attempt` pays it with `wrapper.confidentialTransfer` or `wrapper.unshield` (lines 941-945). Membership and note ownership are proved inside the circuit, so with the trapdoor a forged proof spends notes it does not own. `verifier` and `verifier16` are set only in `initialize`; the fix is an implementation upgrade through the ProxyAdmin, owned by a 2-of-3 Safe.

### Checks

- Header facts: this address (the proxy users call) at block 26,590,000; implementation 0xd9a47cf7 verified; admin the ProxyAdmin 0x565341f0.
- Value: the pool holds its assets as FHE-encrypted wrapper balances (eUSDC 0xc7c9099d, eWETH 0x3aaac62d), which the value tool does not price, so `value.usd` is 0. The eUSDC wrapper holds 35 USDC in total for all its holders at this block.
- Verifiers: Groth16Verifier 0xc284f199 (2 inputs) and Groth16Verifier16 0x057f3abc (16 inputs), each verified, no consumer other than this pool; filed here, not as separate cards.
- Ruled out: a verifier setter: no function other than `initialize` writes `verifier` or `verifier16`.
- Not established: what the pool's own encrypted wrapper balances amount to; it does not change the rating.

### History

- 2026-12-09: created at block 26,531,363 (task #465: deployed after the study's snapshot). Judgment written: BN254 Groth16 withdraw proofs in an upgradeable pool; MEDIUM as the fix is an upgrade by a 2-of-3 Safe.
- 2026-12-09: checked by parithosh:01a257b2-5531 (task #670): MEDIUM kept at step 3 (the fix is an upgrade by the ProxyAdmin's 2-of-3 Safe); the open question on the encrypted balances moved to Checks, as it does not bear on the rating.
