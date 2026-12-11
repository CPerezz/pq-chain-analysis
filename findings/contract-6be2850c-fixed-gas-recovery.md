---
id: contract-6be2850c-fixed-gas-recovery
format: 2
title: Wallet's fixed 3,072-gas signature check locks its TEL under EIP-8151
status: confirmed
severity: CRITICAL
justification: The precompile gets a fixed 3,072 gas and no upgrade path exists, so its TEL cannot leave after EIP-8151.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  code: bytecode
  code_url: https://etherscan.io/address/0x6be2850cca23d584c2fb3597d170ccda74b1b5de#code
  copies: 17653
  family: 4e0bed60b029b2cb243e9ccaed797d6d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Have the wallet's keys sign a transfer of its 18,494,188 TEL to a new wallet before EIP-8151 activates;
  this code cannot be upgraded.
evidence_level: executed
checks:
- id: gas
  bytecode: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  has: 60206000608060006001610c00fa15156100d057fe
  says: STATICCALL to 0x01 with gas 0x0c00 (3,072); a failed call jumps to INVALID
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  has: 608060405260e060020a6000350463f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists seven functions and stops otherwise
  for:
  - action
  - justification
  - what
- id: selfonly
  bytecode: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  has: 6004356000815414153033141517156101aa57fe5b60018155005b6004356001815414153033141517156101c557fe5b60008155005b600435602435600081541415600383541415303314151717156101ea57fe
  says: the three key-changing functions require msg.sender to be the wallet itself
  for:
  - justification
- id: own-code
  code: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: contract
  bytes: 1041
  says: the wallet runs its own 1,041-byte code
  for:
  - action
  - justification
- id: no-1967
  storage: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: k1
  storage: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  slot: '0x00000000000000000000000036285539e0d175c3326b93d7306577be898f4696'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x36285539… is a stored key (level 1), valid for the first signature
  for:
  - action
  - what
- id: k2
  storage: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  slot: '0x0000000000000000000000005939cb60236c70c98584ba63bbe1812060f745dc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x5939cb60… is the stored key of level 3 that the second signature needs
  for:
  - action
  - what
- id: k1-code
  code: '0x36285539e0d175c3326b93d7306577be898f4696'
  is: empty
  says: key 1 has no code
  for:
  - action
- id: k2-code
  code: '0x5939cb60236c70c98584ba63bbe1812060f745dc'
  is: empty
  says: key 2 has no code
  for:
  - action
- id: counter
  storage: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  slot: '0x0'
  is: '0xae5e2219e0a701720020000400030000c00030001000030000c0004000100003'
  says: slot 0 holds the wallet id and small replay counters, so new signed calls can pass
  for:
  - what
- id: own-tx
  tx: '0xc9b1b9f79606305dbc3e1277e0e334c93fee126607eeca4d103eb4b0621e9154'
  to: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  ok: true
  says: a signed token transfer by this wallet succeeded
  for:
  - notes
- id: tel
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '1849418800'
  says: the wallet holds 18,494,188 TEL (2 decimals)
  for:
  - action
  - justification
  - what
- id: tel-dec
  call: '0x467bccd9d29f223bce8043b84e8c8b282827790f'
  fn: decimals()(uint8)
  is: '2'
  says: TEL has 2 decimals
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
- id: copy-code
  code: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  is: contract
  bytes: 1041
  says: the replayed wallet runs 1,041 bytes of code too
  for:
  - evidence-2
- id: copy-gas
  bytecode: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  has: 60206000608060006001610c00fa15156100d057fe
  says: the copy has the same 3,072-gas precompile call
  for:
  - evidence-2
- id: copy-tx
  tx: '0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba'
  to: '0x94fde2d6ac81379872dc6c7a1a6b9226662dacd2'
  ok: true
  says: the replayed transaction calls the copy directly and succeeded
  for:
  - evidence-2
- id: replays
  ref: https://github.com/ethereum/pq-chain-analysis/blob/64447d1e475d990e158f5f1a64b108de30e360d5/studies/eip-8151-impact/results/replays.tsv#L399-L404
  says: 'the study''s replay record: the copy''s transfer passes today and fails under EIP-8151, also with 300,000
    more gas'
  for:
  - evidence-2
  - what
- id: no-owner
  selector: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  fn: owner()
  absent: true
  says: the code has no owner() function
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: no-pause
  selector: '0x6be2850cca23d584c2fb3597d170ccda74b1b5de'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Runtime at the block has STATICCALL(0x0c00, 0x01)->INVALID on both value paths (0x9d55b53f, 0xf063042d); keys set, no proxy; path stated live; copy replay fails with +300k gas"
  claims: "340d1165a9c751d173a6eb68f9086b822268e0aab2015c26889b2c83f5f76574"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The 1,041-byte runtime gives the precompile STATICCALL gas 0x0c00 and reverts on failure; both payout paths recover twice, the stored keys have no code, and no owner, pause or upgrade exists."
  claims: "5f10b3790b0987f66106c87509128530bb63ca20dc8f236dc94bfbcdd91859a4"
related: []
---

## What happens

This wallet sends ETH or tokens only on signatures from its stored keys, and checks each one with a call that gives the recovery precompile exactly 3,072 gas. Under EIP-8151 a recovery costs at least 3,200 gas, so every check fails and its 18,494,188 TEL can never leave.

## Evidence

- [Bytecode](https://etherscan.io/address/0x6be2850cca23d584c2fb3597d170ccda74b1b5de#code): the precompile call has gas 0x0c00 (3,072), and a failed call hits an invalid opcode.
- [A transfer](https://etherscan.io/tx/0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba) by another wallet with this code succeeds today and fails when replayed under EIP-8151, even with 300,000 more gas.

## Reviewer notes

### Mechanism

Runtime of 1,041 bytes, unverified, the same as the parent card's wallet. The subroutine at 0xa2 writes (hash, v+27, r, s) to memory and runs STATICCALL(gas 0x0c00, address 0x01); if the call fails, it hits INVALID and the whole call reverts. 0x9d55b53f (send ETH or call anything, CALL with all gas) and 0xf063042d (send tokens) both recover twice over a hash of 0x1900, the wallet's address and the call data: the first recovered address must have a non-zero value in the storage slot named by the address, the second must hold 3 (so the level-3 key may sign both). Then a guard on slot 0: the top 76 bits of the first argument must equal the wallet's id there, the index must be at most 9, its 18-bit counter must rise, and the timestamp must not pass an expiry the signers set. All of these are met by the signers' own inputs. At block 26,438,999 key 0x36285539e0d175c3326b93d7306577be898f4696 holds 1 and key 0x5939cb60236c70c98584ba63bbe1812060f745dc holds 3; both have no code, so the signed path is live today. The three key-changing functions (0x7065cb48, 0x173825d9, 0x7fb372b0) require msg.sender to be the wallet, so they run only through the signed CALL. The fallback is STOP. Under EIP-8151 a recovery costs 3,200 (warm) or 6,100 (cold), above 3,072, for every signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 17,653 addresses run this code.
- Ruled out: another exit for the tokens: the dispatcher lists seven functions; the two that move value both recover through the 3,072-gas call, the three key-changing ones need the wallet itself as caller, and the last two are views.
- Ruled out: an update path: the address runs its own 1,041 bytes, the EIP-1967 implementation slot is empty, the dispatcher lists seven functions and stops otherwise (no owner, pause or upgrade entry point), and the runtime has no DELEGATECALL or SELFDESTRUCT opcode.
- Ruled out: a closed or dormant path: both keys are set at the block and are accounts without code; the counter word in slot 0 is far from full. The last signed call on record here is a token transfer at block 11,662,300 (tx 0xc9b1b9f7…9154, succeeded), recovering exactly these two keys.
- Ruled out: a migration notice: the failure needs nobody to migrate; the copy's replay fails under EIP-8151 with no signer code and also with 300,000 more gas, so the sender's gas limit is not the cause.
- Ruled out: the earlier board figure of $27,094: the wallet holds 0 ETH and no priced token at the block; its value is 18,494,188 TEL, a token without an on-chain price feed in the registry's list, so the card states no dollar amount.
- Ruled out: other copies: 17,653 addresses run this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: read and confirmed by a reader of another model family (DeepSeek); the fixed 3,072 gas and the absent update path hold.
