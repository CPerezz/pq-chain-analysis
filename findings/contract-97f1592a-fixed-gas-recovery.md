---
id: contract-97f1592a-fixed-gas-recovery
format: 2
title: Wallet gives signature recovery a fixed 3,072 gas; nothing leaves after EIP-8151
status: confirmed
severity: CRITICAL
justification: The precompile gets a fixed 3,072 gas; no upgrade path exists, so no fix comes without a new wallet.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97f1592adb6f5611ddae85060dde69e546016f7c'
  code: decompiled
  code_url: code/0x46550840f29528f1c203e196cc1082e1c1423c7cddb471748db9517c485ca81d.sol
  copies: 17653
  family: 4e0bed60b029b2cb243e9ccaed797d6d
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Sign a transfer of any tokens it holds to a new wallet before EIP-8151 activates; this code has no upgrade
  path.
evidence_level: executed
checks:
- id: gas
  bytecode: '0x97f1592adb6f5611ddae85060dde69e546016f7c'
  has: 60206000608060006001610c00fa15156100d057fe
  says: STATICCALL to 0x01 with gas 0x0c00 (3,072); a failed call jumps to INVALID
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x97f1592adb6f5611ddae85060dde69e546016f7c'
  has: 608060405260e060020a6000350463f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb811461009857005b
  says: the dispatcher lists seven functions and stops otherwise
  for:
  - justification
  - what
- id: selfonly
  bytecode: '0x97f1592adb6f5611ddae85060dde69e546016f7c'
  has: 6004356000815414153033141517156101aa57fe5b60018155005b6004356001815414153033141517156101c557fe5b60008155005b600435602435600081541415600383541415303314151717156101ea57fe
  says: the three key-changing functions require msg.sender to be the wallet itself
  for:
  - justification
- id: nodelegate
  code: '0x97f1592adb6f5611ddae85060dde69e546016f7c'
  is: contract
  bytes: 1041
  says: the wallet runs its own 1,041-byte code, not a proxy
  for:
  - justification
- id: o1
  storage: '0x97f1592adb6f5611ddae85060dde69e546016f7c'
  slot: '0x000000000000000000000000f8ffe742df3cd86f7672e8b3e3f963e22c375f94'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0xf8ffe742… is a stored key
  for:
  - action
  - what
  - whose
- id: o2
  storage: '0x97f1592adb6f5611ddae85060dde69e546016f7c'
  slot: '0x00000000000000000000000016adb908123bf8eed130fce38a1a284cf663f96f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: 0x16adb908… is a stored key
  for:
  - action
  - what
  - whose
- id: c1
  code: '0xf8ffe742df3cd86f7672e8b3e3f963e22c375f94'
  is: empty
  says: key 1 has no code
  for:
  - action
- id: c2
  code: '0x16adb908123bf8eed130fce38a1a284cf663f96f'
  is: empty
  says: key 2 has no code
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x97f1592adb6f5611ddae85060dde69e546016f7c'
  is: '0'
  says: the wallet holds no ETH
  for:
  - action
  - what
  - whose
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
- id: replay-today
  replay: '0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba'
  run: today
  ok: true
  says: the transfer passes under today's rules
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba'
  run: eip8151
  ok: false
  says: the same transfer fails under EIP-8151 with no signer migrated
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related:
- contract-fd1e02b4-fixed-gas-recovery
---

## What happens

This wallet sends ETH or tokens only when two stored keys sign, and checks each signature through a call that gives the recovery precompile exactly 3,072 gas. Under EIP-8151 a recovery costs at least 3,200 gas, so every signature check fails and nothing it holds can ever leave.

## Evidence

- [Bytecode](https://etherscan.io/address/0x97f1592adb6f5611ddae85060dde69e546016f7c#code): the precompile call has gas 0x0c00 (3,072), and a failed call hits an invalid opcode.
- [A transfer](https://etherscan.io/tx/0x790e85fa6ccf1123973b8d1bf8accfcf1f45e8f083408125a240002a35a4a4ba) by a copy of this code succeeds today and fails when replayed under EIP-8151.

## Reviewer notes

### Mechanism

The same runtime code as 0xfd1e02b42694e845fbf28741e5ce9881507d9551 (code hash 0x46550840f29528f1c203e196cc1082e1c1423c7cddb471748db9517c485ca81d), whose card (contract-fd1e02b4-fixed-gas-recovery) gives the path through the code: every payout recovers its signers through one STATICCALL to the precompile with a fixed 0x0c00 (3,072) gas, and the key-changing functions accept only the wallet itself as caller.

### Checks

- Header facts: this address alone, at block 26,438,999; 17,653 addresses run this code.
- Read at this address: its code (the parent's checks on the bytes, asked here), its two keys 0xf8ff…5f94 and 0x16ad…f96f (the address arguments of its creating transaction 0x5e6d8d8fd0238713269b8d661f512de01c1525e6ae03bb02c6f1bce12e6855d2, each stored with flag 3 at the block, neither with code), its ETH and its priced tokens.
- Not read here: whether other keys are stored, and tokens the registry does not price.
- Calls to it (transactions with a call, static call or call code to this address): 0 in the 90 days to the block (blocks 25,791,000 to 26,438,999); none since block 18,664,000 (2023-11-27), where the traces read begin.
- Written by script from the reviewed card of the same code: the same reasoning on every copy, the facts above read at this address and every check run here. No author or refuter read this address.

### History

- 2026-11-19: reported by study eip-8151-impact, as one of the 17,653 addresses that run this code.
- 2026-12-07: written by script from the card of 0xfd1e02b42694e845fbf28741e5ce9881507d9551.
