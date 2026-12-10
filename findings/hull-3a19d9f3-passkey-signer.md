---
id: hull-3a19d9f3-passkey-signer
format: 2
title: 'Token and NFT vault with a passkey signer a quantum attacker could forge'
status: confirmed
severity: LOW
justification: 'Forging the P-256 passkey alone moves nothing: any withdrawal needs a second of the three signers.'
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3a19d9f32ca3324db0fe9228cba8a2479a32a53a"
  name: "Hull"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb47e03c9b3634af85403d877dabee8a65525d982#code
  proxy_of: "0xb47e03c9b3634af85403d877dabee8a65525d982"
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Rotate the passkey and the owner wallet to contract signers that check post-quantum signatures, using two current keys.'
evidence_level: source
checks:
- id: impl
  call: '0x213ae75f2c2595ce81b58d07574caac16fa35777'
  fn: 'IMPLEMENTATION()(address)'
  is: '0xb47e03c9b3634af85403d877dabee8a65525d982'
  says: 'HullFactory clones every hull from this implementation'
  for:
  - proxy_of
  - name
- id: clone
  bytecode: '0x3a19d9f32ca3324db0fe9228cba8a2479a32a53a'
  has: '73b47e03c9b3634af85403d877dabee8a65525d9825af4'
  says: 'the hull is a minimal clone that delegates every call to the Hull implementation'
  for:
  - proxy_of
  - what
- id: ishull
  call: '0x213ae75f2c2595ce81b58d07574caac16fa35777'
  fn: 'isHull(address)(bool)'
  args:
  - '0x3a19d9f32ca3324db0fe9228cba8a2479a32a53a'
  is: True
  says: 'HullFactory created this hull'
  for:
  - evidence-2
  - what
- id: s-name
  source: '0x213ae75f2c2595ce81b58d07574caac16fa35777'
  file: 'src/Hull.sol'
  line: 42
  has: 'contract Hull is EIP712, Receiver {'
  says: 'the verified implementation source is the Hull contract'
  for:
  - name
- id: s-signers
  source: '0x213ae75f2c2595ce81b58d07574caac16fa35777'
  file: 'src/Hull.sol'
  lines:
  - 24
  - 27
  has: 'B (slot 1) - the owner''s second key: a passkey (P-256, verified as a WebAuthn assertion)'
  says: 'the three signers are the owner wallet, a passkey or second wallet, and the operator'
  for:
  - what
  - evidence-1
- id: s-rules
  source: '0x213ae75f2c2595ce81b58d07574caac16fa35777'
  file: 'src/Hull.sol'
  line: 30
  has: 'Two signatures queue an operation. It becomes executable after `exitDelay`, whichever'
  says: 'any two signers queue an operation, which runs after the exit delay'
  for:
  - what
  - evidence-1
  - justification
- id: s-pairs
  source: '0x213ae75f2c2595ce81b58d07574caac16fa35777'
  file: 'src/Hull.sol'
  lines:
  - 511
  - 512
  has: 'if (approvers != (_A | _B) && approvers != (_A | _C) && approvers != (_B | _C)) {'
  says: 'queueing accepts any pair of signers, the passkey with either other signer included'
  for:
  - justification
  - evidence-1
- id: s-all
  source: '0x213ae75f2c2595ce81b58d07574caac16fa35777'
  file: 'src/Hull.sol'
  line: 36
  has: 'Three signatures execute immediately and ignore locks (`expedite`)'
  says: 'three signatures move funds at once'
  for:
  - what
- id: s-noadmin
  source: '0x213ae75f2c2595ce81b58d07574caac16fa35777'
  file: 'src/Hull.sol'
  line: 38
  has: 'No single signer can change any state. There is no admin and no upgrade path.'
  says: 'the hull has no admin and cannot be upgraded'
  for:
  - upgradeable
  - admin
  - justification
- id: s-passkey
  source: '0x213ae75f2c2595ce81b58d07574caac16fa35777'
  file: 'src/Hull.sol'
  line: 580
  has: 'if (y != 0) return WebAuthn.verify(abi.encode(digest), true, WebAuthn.tryDecodeAuth(sig), signerBx, y);'
  says: 'signer B with a non-zero y is checked as a P-256 WebAuthn signature over the operation'
  for:
  - evidence-1
  - what
- id: s-p256
  source: '0x213ae75f2c2595ce81b58d07574caac16fa35777'
  file: 'lib/solady/src/utils/WebAuthn.sol'
  line: 143
  has: 'if (result) result = P256.verifySignature(messageHash, auth.r, auth.s, x, y);'
  says: 'the WebAuthn check ends in a P-256 signature verification'
  for:
  - notes
- id: s-rip
  source: '0x213ae75f2c2595ce81b58d07574caac16fa35777'
  file: 'lib/solady/src/utils/P256.sol'
  line: 30
  has: 'address internal constant RIP_PRECOMPILE = 0x0000000000000000000000000000000000000100;'
  says: 'P-256 verification calls the precompile at 0x100'
  for:
  - notes
- id: s-ecdsa
  source: '0x213ae75f2c2595ce81b58d07574caac16fa35777'
  file: 'src/Hull.sol'
  line: 589
  has: 'if (ECDSA.tryRecoverCalldata(digest, sig) == signer) return true;'
  says: 'signers A and C pass with a plain ECDSA signature by their own key, even when the address has code'
  for:
  - evidence-3
  - what
- id: s-rotate
  source: '0x213ae75f2c2595ce81b58d07574caac16fa35777'
  file: 'src/Hull.sol'
  lines:
  - 599
  - 601
  has: 'else if (op.id == 1) _setSigners(signerA, op.x, op.y, signerC);'
  says: 'a queued RotateSigner operation replaces signer A, B or C'
  for:
  - action
  - justification
- id: s-walletb
  source: '0x213ae75f2c2595ce81b58d07574caac16fa35777'
  file: 'src/Hull.sol'
  line: 166
  has: 'signer is stored as its address in `signerBx` with `signerBy` zero'
  says: 'signer B may be a wallet address instead of a passkey'
  for:
  - action
- id: bx
  call: '0x3a19d9f32ca3324db0fe9228cba8a2479a32a53a'
  fn: 'signerBx()(bytes32)'
  is: '0xd1f97f3e5b84b8688ec30ecd2ede00b9746639bbee9a2181c0ee082b0c18452f'
  says: 'signer B x coordinate is set'
  for:
  - evidence-2
  - what
- id: by
  call: '0x3a19d9f32ca3324db0fe9228cba8a2479a32a53a'
  fn: 'signerBy()(bytes32)'
  is: '0x05e7b6b84763dc06ecdf74418502c9c9245d988ab4c2fb5dec4322fba005630a'
  says: 'signer B y coordinate is non-zero, so signer B is a passkey'
  for:
  - evidence-2
  - what
  - justification
- id: signera
  call: '0x3a19d9f32ca3324db0fe9228cba8a2479a32a53a'
  fn: 'signerA()(address)'
  is: '0xb32bd383a8565d8f8ed0db0dff4e9f1f7a6dcd49'
  says: 'signer A, the owner wallet'
  for:
  - evidence-3
- id: a-code
  code: '0xb32bd383a8565d8f8ed0db0dff4e9f1f7a6dcd49'
  is: delegation
  says: 'signer A is an EIP-7702 account, controlled by its own ECDSA key'
  for:
  - evidence-3
- id: signerc
  call: '0x3a19d9f32ca3324db0fe9228cba8a2479a32a53a'
  fn: 'signerC()(address)'
  is: '0xa6ff25ff1dd2ef22754f90ad91bdfa265ec6ad14'
  says: 'signer C, the operator, is the factory passkey-hull operator'
  for:
  - notes
- id: op
  call: '0x213ae75f2c2595ce81b58d07574caac16fa35777'
  fn: 'OPERATOR_SIGNER()(address)'
  is: '0xa6ff25ff1dd2ef22754f90ad91bdfa265ec6ad14'
  says: 'the operator HullFactory gives hulls whose signer B is a passkey'
  for:
  - notes
- id: delay
  call: '0x3a19d9f32ca3324db0fe9228cba8a2479a32a53a'
  fn: 'exitDelay()(uint32)'
  is: '3600'
  says: 'the exit delay'
  for:
  - notes
- id: created
  tx: '0xe06ea78850b16cb846697036bab0221e9b7229f0d3a87e125f606d33d4384330'
  ok: True
  says: 'the transaction that created the hull succeeded'
  for:
  - evidence-2
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Hull queue() takes any two of three signatures (Hull.sol line 30, 511), the passkey checked by WebAuthn P-256; no admin or upgrade; a forged passkey alone moves nothing: LOW per #209"
  claims: "1c04ed8c7e86a8c7489a57c47a45b5500063ee778276334a8b6824bcd6b6f6ba"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0xb47e03c9, verified on Sourcify or Blockscout (#1114)"
  claims: "da542166e192a3bc0151d83fba3cca16dd3cfe504d3c0ee6ce195c821ec051dd"
related: []
---

## What happens

This hull holds a user's ETH, tokens and NFTs under three signers: the owner's wallet, a passkey and an operator. Any two queue a withdrawal that runs after a delay; all three move funds at once. A quantum attacker who derives the passkey's key needs only one more signer.

## Evidence

- The [hull code](https://eth.blockscout.com/address/0x213ae75f2c2595ce81b58d07574caac16fa35777?tab=contract) checks signer B as a P-256 WebAuthn passkey, and any two of the three signers queue an operation.
- The [creating transaction](https://etherscan.io/tx/0xe06ea78850b16cb846697036bab0221e9b7229f0d3a87e125f606d33d4384330) set a passkey as this hull's signer B; both of its coordinates are still set.
- Its signer A, [the owner's wallet](https://etherscan.io/address/0xb32bd383a8565d8f8ed0db0dff4e9f1f7a6dcd49), is an EIP-7702 account; the hull accepts that account's own ECDSA signature.

## Reviewer notes

### Mechanism

The address is a 44-byte clone of Hull 0xb47e03c9b3634af85403d877dabee8a65525d982, which HullFactory 0x213ae75f2c2595ce81b58d07574caac16fa35777 deploys in its constructor; the factory's verified source includes src/Hull.sol. Signers: A 0xb32bd383a8565d8f8ed0db0dff4e9f1f7a6dcd49 (an EIP-7702 account), B the passkey (0xd1f97f3e5b84b868..., 0x05e7b6b84763dc06...), C 0xa6ff25ff1dd2ef22754f90ad91bdfa265ec6ad14 (the factory's operator for passkey hulls, a contract answering ERC-1271). queue() takes any two signatures and sets an eta of now plus exitDelay (one hour here); execute() then runs it. expedite() takes all three and ignores locks. Either owner key may revoke a queued operation before its eta. Signer B passes through solady WebAuthn.verify, which ends in P256.verifySignature (precompile 0x100). Signers A and C pass with a raw ECDSA signature by their own key even when the address has code, else through ERC-1271. A queued RotateSigner (any two signers) replaces one signer; signer B may become a wallet address. No admin, no upgrade.

### Checks

- Value at block 26,590,000: $0. Blockscout lists 0 transactions sent to the hull.
- The factory created 10 hulls (blocks 26,495,624 to 26,531,807): 7 with a passkey signer B, 3 with a wallet signer B. Earlier versions of the same design came from three other factories of the same deployer.
- Not checked: whether the passkey point is on the curve.

### History

- 2026-12-09: filed for task #465: hull created at block 26,495,666, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: re-rated from MEDIUM to LOW by the lead's ruling on #209 (classical-exposure, step 3): a classical attacker who derives the passkey still needs a second signer of three, so nothing can be taken through the passkey alone.
- 2026-12-09: the team is not established from verified source or the chain; contract.project stays empty (lead's ruling on #209).
- 2026-12-09: confirmed for #710 by a participant other than the finder (parithosh:01a257ba-645f).
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
