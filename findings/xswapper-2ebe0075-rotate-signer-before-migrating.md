---
id: xswapper-2ebe0075-rotate-signer-before-migrating
format: 2
title: Swap refunds need validator keys rotated before they move to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a validator moves to real code; the validators can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  name: XSwapper
  code: verified
  code_url: https://etherscan.io/address/0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04#code
  copies: 2
  family: d3442d1075be2cdd4f22e6518b1a0209
  upgradeable: 'no'
value:
  usd: 124
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Replace any validator key with the supervisor's setValidator before moving that validator's account to real
  code.
evidence_level: source
checks:
- id: sup
  call: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  fn: supervisor()(address)
  is: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  says: the swapper's supervisor contract
  for:
  - evidence-1
  - what
- id: paused
  call: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  fn: paused()(bool)
  is: true
  says: the swapper is paused at the block
  for:
  - what
- id: unpause
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: XSwapper.sol
  line: 388
  has: function unpause() external onlyRole(ROLE_MANAGER)
  says: only the manager role can unpause
  for:
  - what
- id: req3
  call: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  fn: swapRequests(uint256)(uint32,uint256,address,address,uint256,uint256,uint256,address,uint8)
  args:
  - 3
  is:
  - 43114
  - 3
  - '0x37d6da103946ad22c18e75356f9ea9616b96fc2a'
  - '0x37d6da103946ad22c18e75356f9ea9616b96fc2a'
  - 49864213
  - 900000
  - 700000
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 0
  says: swap 3, 49.864213 USDC of one user, is still open
  for:
  - what
  - whose
- id: req4
  call: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  fn: swapRequests(uint256)(uint32,uint256,address,address,uint256,uint256,uint256,address,uint8)
  args:
  - 4
  is:
  - 1818
  - 4
  - '0xb79f96cd3d939fd26c1b583d57f78fb4b503973a'
  - '0xb79f96cd3d939fd26c1b583d57f78fb4b503973a'
  - 49870996
  - 900000
  - 600000
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 0
  says: swap 4, 49.870996 USDC of another user, is still open
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  is: 99735209
  says: the swapper holds exactly the two open deposits in USDC
  for:
  - what
  - whose
- id: refund-sig
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: XSwapper.sol
  lines:
  - 336
  - 343
  has: supervisor.checkSignatures(sigIdHash, signatures);
  says: refund needs the supervisor's signature check
  for:
  - evidence-1
  - what
- id: refund-pay
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: XSwapper.sol
  line: 347
  has: _safeTransferAsset(request.sender, request.YPoolToken, request.YPoolTokenAmount - refundGasFee);
  says: a refund pays the deposit back to the user who made it
  for:
  - whose
- id: claim-sig
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: XSwapper.sol
  lines:
  - 316
  - 323
  has: supervisor.checkSignatures(sigIdHash, signatures);
  says: claim needs the supervisor's signature check
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: Supervisor.sol
  line: 54
  has: address recovered = sigIdHash.recover(signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: member
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: Supervisor.sol
  line: 55
  has: require(validators[recovered], "ERR_NOT_VALIDATOR");
  says: the recovered address must be a stored validator
  for:
  - evidence-2
  - justification
  - what
- id: rotate
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: Supervisor.sol
  lines:
  - 86
  - 105
  has: validators[_validator] = false;
  says: setValidator adds or removes a validator when the current validators sign
  for:
  - action
  - justification
- id: sel-check
  selector: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: checkSignatures(bytes32,bytes[])
  says: the supervisor at the block has checkSignatures
  for:
  - evidence-2
  - what
- id: sel-setval
  selector: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: setValidator(address,bool,uint256,bytes[])
  says: the supervisor at the block has setValidator
  for:
  - action
- id: threshold
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: threshold()(uint256)
  is: 1
  says: one validator signature suffices at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ebe0075, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XSwapper refunds and claims swaps only on a validator''s ECDSA signature checked by its supervisor
    0xe445fc44, where validators can be replaced; paused, but the manager (a live key) can unpause: INFORMATIONAL
    under PQ-17 (was LOW), funds-locked. A candidate. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refund/claim call supervisor.checkSignatures (XSwapper.sol 316-351), which ECDSA-recovers stored validators (Supervisor.sol 50-59); setValidator (86-105) rotates; node reads match"
  claims: "d6b80447f040c98d1c0a8eab06a7e4d4aa6ec1d5a3e8ed240419ebb6b70cf2aa"
related: []
---

## What happens

This swapper holds two open swaps and releases them, by refund or claim, only on a validator signature its supervisor checks with ECDSA. A validator whose account moves to real code stops counting; an EIP-7702 delegation keeps working. It is paused at this block.

## Evidence

- [refund and claim](https://etherscan.io/address/0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04#code) call the supervisor's checkSignatures before they release a swap.
- [checkSignatures](https://etherscan.io/address/0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04#code) recovers each signature with ECDSA and requires a stored validator.

## Reviewer notes

### Mechanism

refund (XSwapper.sol 336-351) and claim (316-334), like batchClaim and lockCloseSwap, hash the request and call supervisor.checkSignatures, which reverts unless the first threshold signatures recover, by ECDSA, to stored validators in ascending order (Supervisor.sol 50-59). refund then pays the deposit back to request.sender (347); claim moves it to the YPool vault. The supervisor at 0xe445fc44a267dfb02ea116ad43f6788e91df44c8 has threshold 1 and carries the selectors of checkSignatures, setValidator and setThreshold. setValidator (86-105) adds or removes a validator when the current threshold of validators signs. The swapper holds 99.735209 USDC, exactly the two open requests 3 and 4 of two users. It is paused; unpause needs ROLE_MANAGER (388).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no recovery in this address's own code: the scanner is right that it calls no precompile, but every release goes through the supervisor's ECDSA check.
- Ruled out: an ERC-1271 path for validators with real code: checkSignatures has none (Supervisor.sol 50-59).
- Ruled out: a release without signatures: closeSwap (worker role) pays out of the vault for swaps from other chains and does not touch the held deposits; no owner rescue function exists in XSwapper.sol.
- Ruled out: the supervisor contract has its own row; the other copy of this code (0x73ce60416035b8d7019f6399778c14ccf5c9c7a1) is its own address.

### Questions

- Who holds ROLE_MANAGER on this swapper at block 26,438,999 (its RoleGranted and RoleRevoked logs), and can that key still unpause it? If nobody can, the open swaps stay locked whatever the validators do.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
