---
id: candidepaymaster08-a8151918-paymaster-signer
format: 2
title: Candide paymaster's gas deposit open to forged ECDSA sponsorships
status: confirmed
severity: MEDIUM
justification: Rotating owner() does not help; MEDIUM because the fix is a new paymaster users switch to.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26588000
contract:
  address: '0xa8151918eac3818deb713d3dbbb7930329fe86ed'
  name: CandidePaymaster08
  code: verified
  code_url: https://etherscan.io/address/0xa8151918eac3818deb713d3dbbb7930329fe86ed#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3cfdc212769c890907bce93d3d8c2c53de6a7a89'
value:
  usd: 110
  whose: operator
  basis: held
activity: {}
impact: funds-loss
action: Deploy a paymaster that verifies sponsorship with a post-quantum scheme and move the deposit; the key
  is both signer and admin
evidence_level: source
checks:
- id: recover
  source: '0xa8151918eac3818deb713d3dbbb7930329fe86ed'
  file: contracts/CandidePaymaster08.sol
  line: 278
  has: if (owner() != _hash.recover(paymasterData.signature)) {
  says: _validatePaymasterUserOp recovers the sponsorship signer with ECDSA and compares it with owner()
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xa8151918eac3818deb713d3dbbb7930329fe86ed'
  fn: owner()(address)
  is: '0x3cfDc212769c890907bcE93D3d8C2c53dE6a7a89'
  says: the sponsorship signer and the admin are the same account, 0x3cfd...a789
  for:
  - what
  - justification
- id: ownernonce
  nonce: '0x3cfdc212769c890907bce93d3d8c2c53de6a7a89'
  is: 60987
  says: that account is a live signing EOA, not a plain unused key
  for:
  - what
- id: deposit
  call: '0xa8151918eac3818deb713d3dbbb7930329fe86ed'
  fn: getDeposit()(uint256)
  is: '21470373153900021'
  says: the EntryPoint deposit that pays sponsored gas is 0.021 ETH
  for:
  - evidence-2
  - whose
- id: setter
  source: '0xa8151918eac3818deb713d3dbbb7930329fe86ed'
  file: '@openzeppelin/contracts/access/Ownable2Step.sol'
  line: 35
  has: function transferOwnership(address newOwner) public virtual override onlyOwner {
  says: there is no separate signer-setting function; only transferOwnership replaces owner()
  for:
  - action
  - justification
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
  note: "tools/verify_card.py, another model, from --prepare: sponsorship recovers owner() with ECDSA and the deposit is the operator's; the owner can only swap keys and the contract is not upgradeable, so the fix is a new paymaster"
  claims: "d021b4243a2f96905ec18e4abcb2507a6a8497c4c6d3f8179a8b31abf3b13ab9"
related:
- candidepaymaster08-a8151918-rotate-signer-before-migrating
---

## What happens

This ERC-4337 paymaster sponsors a user operation's gas when ECDSA recovers owner() from the sponsorship signature, the same key that administers it. A quantum attacker who forges that key self-sponsors its own operations and drains the EntryPoint gas deposit.

## Evidence

- [CandidePaymaster08](https://etherscan.io/address/0xa8151918eac3818deb713d3dbbb7930329fe86ed#code) recovers the sponsorship signature with ECDSA and compares it with owner(), not a separate signer field.
- [getDeposit()](https://etherscan.io/address/0xa8151918eac3818deb713d3dbbb7930329fe86ed#readContract) returns 0.021 ETH held in the EntryPoint; that deposit pays sponsored gas and is what forged sponsorships drain.

## Reviewer notes

### Mechanism

_validatePaymasterUserOp hashes the sponsorship data and fails validation (line 278) unless ECDSA recovery of paymasterData.signature equals owner() (0x3cfd...a789, a live EOA, nonce 60,987 at the block). On a match the EntryPoint pays the operation's gas from this paymaster's own deposit. A CRQC holder derives that key's private key from any public signature and signs sponsorship for its own user operations, spending the deposit. There is no separate verifyingSigner: the same owner() key is the admin, so rotating it (Ownable2Step.transferOwnership, two-step) only installs another ECDSA key, not a different verification scheme. The contract is not upgradeable, so the fix is a new paymaster deployment that users switch to. The deposit is the operator's own withdrawable gas money, so MEDIUM.

### Checks

- Header facts: this address alone, at block 26,588,000. Deposit, owner and its nonce re-read on the node.
- Ruled out: users' funds. The deposit is the operator's withdrawable gas money, not user balances.

### History

- 2026-12-09: filed from checks re-run on the node at block 26,588,000.
- 2026-12-09: confirmed for #671 by a participant other than the finder (parithosh:01a257ba-645f).
