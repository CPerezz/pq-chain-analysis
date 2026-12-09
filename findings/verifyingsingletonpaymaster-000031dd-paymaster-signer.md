---
id: verifyingsingletonpaymaster-000031dd-paymaster-signer
format: 2
title: Biconomy paymaster's gas deposit open to forged ECDSA sponsorships
status: confirmed
severity: MEDIUM
justification: Rotating the ECDSA signer does not help; MEDIUM because the fix is a new paymaster users switch
  to.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26588000
contract:
  address: '0x000031dd6d9d3a133e663660b959162870d755d4'
  name: VerifyingSingletonPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x000031dd6d9d3a133e663660b959162870d755d4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x129443ca2a9dec2020808a2868b38dda457eacc7'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: funds-loss
action: Deploy a paymaster that verifies sponsorship via ERC-1271 or a post-quantum scheme, and move deposits
  to it
evidence_level: source
checks:
- id: recover
  source: '0x000031dd6d9d3a133e663660b959162870d755d4'
  file: contracts/smart-contract-wallet/paymasters/verifying/singleton/VerifyingSingletonPaymaster.sol
  line: 202
  has: hash.toEthSignedMessageHash().recover(paymasterData.signature)
  says: the paymaster signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x000031dd6d9d3a133e663660b959162870d755d4'
  file: contracts/smart-contract-wallet/paymasters/verifying/singleton/VerifyingSingletonPaymaster.sol
  line: 201
  has: verifyingSigner !=
  says: validation fails unless the recovered address equals the stored signer
  for:
  - evidence-1
  - what
- id: signer
  call: '0x000031dd6d9d3a133e663660b959162870d755d4'
  fn: verifyingSigner()(address)
  is: '0xC6dAB8652E5E9749523bA948F42d5944584E4e73'
  says: the sponsorship signer is 0xc6da...4e73
  for:
  - what
- id: signercode
  code: '0xc6dab8652e5e9749523ba948f42d5944584e4e73'
  is: empty
  says: the signer is a plain account, so forging its key alone authorises sponsorship
  for:
  - what
- id: deposit
  call: '0x000031dd6d9d3a133e663660b959162870d755d4'
  fn: getDeposit()(uint256)
  is: '509226844688096158'
  says: the EntryPoint deposit that pays sponsored gas is 0.51 ETH
  for:
  - evidence-2
  - whose
- id: setter
  source: '0x000031dd6d9d3a133e663660b959162870d755d4'
  file: contracts/smart-contract-wallet/paymasters/verifying/singleton/VerifyingSingletonPaymaster.sol
  line: 132
  has: function setSigner(address _newVerifyingSigner) external payable onlyOwner {
  says: the owner can only swap the signer for another ECDSA key, not change the scheme
  for:
  - action
  - justification
- id: sponsor-balances
  source: '0x000031dd6d9d3a133e663660b959162870d755d4'
  file: 'contracts/smart-contract-wallet/paymasters/verifying/singleton/VerifyingSingletonPaymaster.sol'
  lines: [78, 83]
  has: 'function depositFor(address paymasterId) external payable nonReentrant {'
  says: anyone deposits for any paymasterId, and the deposit is credited to that sponsor's balance in the paymaster
  for: [whose, what, notes]
sources:
- who: 'CPerezz:01a257f1'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: same Biconomy v1 code on another source path: recovery must equal the codeless verifyingSigner; setSigner swaps keys only; depositFor credits sponsors, whose mixed"
  claims: "4590c11a578b50533ae3a89345121758a41e5bfce2efa70020908796df00cdb3"
related: []
---

## What happens

This ERC-4337 paymaster sponsors a user operation's gas when ECDSA recovers its stored signer from the paymaster data. A quantum attacker who forges the signer key self-sponsors its own operations and spends the gas balances sponsors deposited here for their own users.

## Evidence

- [VerifyingSingletonPaymaster](https://etherscan.io/address/0x000031dd6d9d3a133e663660b959162870d755d4#code) recovers the paymaster signature with ECDSA and rejects it unless it equals the stored signer.
- [getDeposit()](https://etherscan.io/address/0x000031dd6d9d3a133e663660b959162870d755d4#readContract) returns 0.51 ETH held in the EntryPoint; that deposit pays sponsored gas and is what forged sponsorships drain.

## Reviewer notes

### Mechanism

An earlier build of the same Biconomy paymaster as 0x00000f79...44789, on a different source path with shifted line numbers. validatePaymasterUserOp recovers the paymaster signature with ECDSA (lines 200-203) and fails validation unless it equals the stored verifyingSigner (0xc6da...4e73, a plain account, shared with the other Biconomy paymaster) — the same signer key sponsors through both addresses. On a match the EntryPoint pays the operation's gas from this paymaster's own deposit. A CRQC holder derives the signer's private key from a public signature and signs sponsorship for its own user operations, spending the deposit. setSigner (line 132, onlyOwner) only swaps in another ECDSA key; the contract is not upgradeable, so the fix is a new paymaster deployment that users switch to. The deposit is the sum of sponsors' balances: depositFor credits any paymasterId, and a forged sponsorship names a paymasterId and spends its balance. MEDIUM: the fix is a new paymaster sponsors move to.

### Checks

- Header facts: this address alone, at block 26,588,000. Deposit, signer and its code re-read on the node.
- The deposit is not the operator's alone: sponsors fund it per paymasterId with depositFor, and the signer's sponsorship decides whose balance pays (whose: mixed, with the operator's fee balance).

### History

- 2026-12-09: filed from checks re-run on the node at block 26,588,000.
- 2026-12-09: confirmed for #671 by a participant other than the finder (parithosh:01a257ba-645f). Corrected whose to mixed: the deposit holds sponsors' balances per paymasterId, which a forged sponsorship spends; the rating stands.
