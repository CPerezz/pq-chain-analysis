---
id: contract-4961de21-operator-signature
format: 2
title: Adapter executor accepts calls co-signed by listed keys checked with ECDSA
status: confirmed
severity: LOW
justification: A forged plan key spends the executor's free tokens; its owner delists the key with one call, so LOW.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x4961de219e36f0dd09b3934aaa0cdecb8e2bf307'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xee01d23f431d89cda48dfd2138d8e526a0777f0cbc675b67d094212120f9eb59.sol
  proxy_of: '0xc6118362b2a96e80919cb4102e0360be8e395901'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x3684e3a73b23019142339738c29b3b1558747481'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Delist the plan signer key and run plans only from listed callers, or verify plans with a post-quantum scheme.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x4961de219e36f0dd09b3934aaa0cdecb8e2bf307'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xc6118362b2a96e80919cb4102e0360be8e395901'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: magic
  bytecode: '0xc6118362b2a96e80919cb4102e0360be8e395901'
  has: '6354525347'
  says: signed calldata ends with the marker 0x54525347
  for:
  - what
  - evidence-1
- id: signers
  bytecode: '0xc6118362b2a96e80919cb4102e0360be8e395901'
  has: 7f64aa2f2234aa5089699383930b91bd6ffcdd06328b8fae7bafded7ceb661035b
  says: the recovered key is looked up in a stored mapping
  for:
  - what
  - evidence-1
  - justification
- id: recover
  bytecode: '0xc6118362b2a96e80919cb4102e0360be8e395901'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the implementation recovers signers with ECDSA
  for:
  - what
  - evidence-1
- id: execute
  selector: '0xc6118362b2a96e80919cb4102e0360be8e395901'
  fn: execute()
  says: execute() reads packed calldata
  for:
  - what
- id: restricted
  logs: '0x4961de219e36f0dd09b3934aaa0cdecb8e2bf307'
  topic: '0x8651bd7cebef8da02f3533e3e05ccc53c387663de726e094065ae8a4be2eb0a9'
  from: 26585907
  to: 26590000
  min: 1
  says: a restricted mode was set at deployment
  for:
  - what
- id: upgrade-path
  selector: '0xc6118362b2a96e80919cb4102e0360be8e395901'
  fn: scheduleUpgrade(address)
  says: an upgrade must be scheduled first
  for:
  - justification
  - action
- id: proxiable
  selector: '0xc6118362b2a96e80919cb4102e0360be8e395901'
  fn: proxiableUUID()
  says: the implementation is UUPS
  for:
  - notes
- id: restricted-on
  call: '0x4961de219e36f0dd09b3934aaa0cdecb8e2bf307'
  fn: restricted()(bool)
  is: 'true'
  says: the signed path is switched on at the block
  for:
  - notes
- id: owner-code
  code: '0x3684e3a73b23019142339738c29b3b1558747481'
  is: empty
  says: the owner has no code, and it moves only its own tokens
  for:
  - whose
- id: plan-signer-set
  logs: '0x4961de219e36f0dd09b3934aaa0cdecb8e2bf307'
  topic: '0x805c01bfc7d25e91ed5766cd0065d4eb0120230c96dcd92112b41545816cd062'
  from: 26585907
  to: 26590000
  count: 1
  has: d3ff34fbe635e294eb29810a9edbef0bbae52a63
  says: PlanSignerSet(address,bool) listed one key, 0xd3ff34fb, and no other key was listed or removed up to the block
  for: [what, evidence-1, evidence-2, notes]
- id: plan-signer-flag
  storage: '0x4961de219e36f0dd09b3934aaa0cdecb8e2bf307'
  slot: '0x6aa57a40c1576e559516c3999d1302510f2676f6ea6a95979ef6533818a156c7'
  is: 1
  says: that key's flag is set in the mapping the recovered signer is looked up in (keccak of the key and 0x64aa2f22)
  for: [what, notes]
- id: plan-signer-eoa
  code: '0xd3ff34fbe635e294eb29810a9edbef0bbae52a63'
  is: empty
  says: the listed key is an account without code
  for: [notes]
- id: plan-signer-live
  nonce: '0xd3ff34fbe635e294eb29810a9edbef0bbae52a63'
  min: 60000
  says: the listed key has sent over 60,000 transactions, so it is a live operator key
  for: [notes]
- id: unsigned-needs-listed-caller
  call: '0x4961de219e36f0dd09b3934aaa0cdecb8e2bf307'
  data: '0x614619540100020100010000ffffffffa0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x8e4a23d6000000000000000000000000000000000000000000000000000000000000beef'
  says: a plan without a signature from a caller the owner has not listed fails with Unauthorized(caller)
  for: [what, notes]
- id: signed-goes-to-signature
  call: '0x4961de219e36f0dd09b3934aaa0cdecb8e2bf307'
  data: '0x614619540300020100010000ffffffffa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e0ff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000154525347'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x0d44954f'
  says: the same plan in its signed form from that caller stops at the signature check instead
  for: [what, evidence-1, notes]
- id: set-caller-owner-only
  call: '0x4961de219e36f0dd09b3934aaa0cdecb8e2bf307'
  data: '0x9cae6eae000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x8e4a23d6000000000000000000000000000000000000000000000000000000000000beef'
  says: only the owner lists callers (0x9cae6eae)
  for: [action, notes]
- id: set-signers-owner-only
  call: '0x4961de219e36f0dd09b3934aaa0cdecb8e2bf307'
  data: '0x33778b84000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x8e4a23d6000000000000000000000000000000000000000000000000000000000000beef'
  says: only the owner lists or delists plan signer keys (0x33778b84)
  for: [justification, action, notes]
- id: owner-delists
  call: '0x4961de219e36f0dd09b3934aaa0cdecb8e2bf307'
  data: '0x33778b84000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d3ff34fbe635e294eb29810a9edbef0bbae52a63'
  from: '0x3684e3a73b23019142339738c29b3b1558747481'
  is: '0x'
  says: the owner's call delisting the one listed key succeeds at the block
  for: [justification, action, evidence-2, notes]
- id: owner-live
  nonce: '0x3684e3a73b23019142339738c29b3b1558747481'
  min: 100
  says: the owner has sent over 100 transactions, so it can act
  for: [justification, notes]
- id: listing-tx
  tx: '0x0802726a9f2a9f4a5f94e2182a5aea27d7f93f48ee29b7ff2cfaaaf8300f9d6c'
  to: '0x4961de219e36f0dd09b3934aaa0cdecb8e2bf307'
  ok: 'true'
  says: the owner's call 0x33778b84 that listed the key succeeded
  for: [evidence-2]
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25f8a-6f27-738c-83f9-a5be1abcf876, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: what claim settled: bytecode recovers the co-signature with ecrecover into a stored signer map (one live key flagged), unsigned plan reverts Unauthorized, signed form stops at the signature check"
  claims: "2bcb1f58bf9357ad97a43e3c0fc0eb82ff1826c69a3bd581efba733a559dde0a"
- who: "skylenet:T-01a25f8a-6f27-738c-83f9-a5be1abcf876, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: execute (0x61461954) ecrecovers a co-signature checked against the one flagged key (plan-signer-flag=1); unsigned plans revert Unauthorized, signed form stops at the signature check"
  claims: "c05e7be796670ab115934576c6e1e045457967066bbf7e5add5771dbbf5a3d98"
related: []
---

## What happens

This contract runs swap plans through adapters for its owner. A plan from a caller the owner has not listed needs an ECDSA signature from a listed key; it then spends the contract's own tokens and pays an address the plan names. A quantum computer that recovers that key could send such plans.

## Evidence

- The [decompiled code](code/0xee01d23f431d89cda48dfd2138d8e526a0777f0cbc675b67d094212120f9eb59.sol) recovers a signature appended to the calldata with ECDSA and checks the signer against a stored list.
- The owner [listed the one signer key](https://etherscan.io/tx/0x0802726a9f2a9f4a5f94e2182a5aea27d7f93f48ee29b7ff2cfaaaf8300f9d6c) with a call that can also delist it.

## Reviewer notes

### Mechanism

execute() (0x61461954) takes a packed header (version, flags, token count, step count, input and output token, deadline, recipient), a token list and steps that name an adapter and a pool. Version 1 needs the caller to be flagged in the map at 0x64aa2f22...0356 (owner-only setter 0x9cae6eae), else Unauthorized(caller). Version 3 carries a suffix (block deadline, r, vs, marker 0x54525347); the EIP-712 digest covers the calldata before it, the caller, the deadline and the implementation address, and the signer must be flagged in the map at ...035b (owner-only setter 0x33778b84(address[],bool)). A valid signature skips the caller check. UUPS with scheduleUpgrade and a guardian.

### Checks

- eth_getCode at block 26,590,000: 162 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xc6118362b2a96e80919cb4102e0360be8e395901
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x3684e3a73b23019142339738c29b3b1558747481
- Sourcify/Blockscout for 0x4961de219e36f0dd09b3934aaa0cdecb8e2bf307: not verified
- Sourcify/Blockscout for 0xc6118362b2a96e80919cb4102e0360be8e395901: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out an ERC-1271 path: no isValidSignature selector in the implementation.
- No transaction up to the block called execute() or 0x272cc4b9; every transaction came from the owner.

### History

- 2026-12-10: answered for #1122 by skylenet: on a fork at block 26,590,000 a test key was listed by storage, 1,000 USDC given to the executor, and a version-3 plan signed by the test key sent by a stranger (0xbeef) through the UniV2 adapter 0x101: the executor paid 100 USDC (the adapter's payer is the executor) and 0xbeef, the plan's recipient, received 0.0708 WETH. The owner's call 0x33778b84([key], false) then made the same plan fail at the signature check. Plans leave a per-token reserve (0x02e36d4b, 5 USDC for USDC) untouched. Re-rated MEDIUM to LOW (step 2: one known operator closes the path by a setting); whose set to operator: the executor holds the owner's tokens.
- 2026-12-10: read for #1040 by skylenet: the stored list holds one key. The setter is PlanSignerSet(address,bool) (topic 0x805c01bf), emitted once, by the owner's call 0x33778b84 in block 26,585,978, for 0xd3ff34fb; its flag is 1 at keccak(key, 0x64aa2f22) at the block, and the key is an EOA with over 60,000 transactions. Event 0x8f0721fe is a per-token amount (USDC, DAI, WETH, ETH, USDT), not a signer. Narrowed to one question: who may send a co-signed call.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
- 2026-12-09: restricted() is true at the block, so the signed path is on; the implementation is UUPS with scheduleUpgrade and a guardian, so the fix is a scheduled upgrade: rated MEDIUM, funds-loss on the executor's own tokens.
