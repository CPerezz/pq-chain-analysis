---
id: contract-4961de21-operator-signature
format: 2
title: Adapter executor accepts calls co-signed by listed keys checked with ECDSA
status: candidate
severity: MEDIUM
justification: A forged listed key co-signs a call the executor runs; the fix is a scheduled upgrade with a guardian, so MEDIUM.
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
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the adapter's signature check to a post-quantum scheme before a listed key is used in a live call.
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
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract runs calls through adapters for its owner. A call may carry a signature over the call and its sender, recovered with ECDSA, that must come from a key on a stored list. A quantum computer that recovers a listed key could authorise calls; what they can move is not established.

## Evidence

- The [decompiled code](code/0xee01d23f431d89cda48dfd2138d8e526a0777f0cbc675b67d094212120f9eb59.sol) reads a marked signature at the end of calldata, recovers it with ECDSA and checks the signer against a stored list.

## Reviewer notes

### Mechanism

Calldata suffix: 4-byte marker 0x54525347, a block deadline and a compact signature (r, vs). The digest hashes the calldata before the suffix together with CALLER (internal 0x2cce); the recovered address must have a flag in the mapping at 0x64aa2f22... Reached from execute() (0x61461954) and 0x272cc4b9. UUPS with scheduleUpgrade and a guardian. Holds about 20 dollars of tokens at the time of reading (0.004 ETH, 0.004 WETH, 5 DAI, 5 USDC, 5 USDT).

### Checks

- eth_getCode at block 26,590,000: 162 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xc6118362b2a96e80919cb4102e0360be8e395901
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x3684e3a73b23019142339738c29b3b1558747481
- Sourcify/Blockscout for 0x4961de219e36f0dd09b3934aaa0cdecb8e2bf307: not verified
- Sourcify/Blockscout for 0xc6118362b2a96e80919cb4102e0360be8e395901: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out an ERC-1271 path: no isValidSignature selector in the implementation.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.

### Questions

- Which keys are on the stored list the recovered signer must appear in? The setter 0x4340f44b emits Event_8f0721fe for a pair of addresses, and the flags live in the namespaced mapping 0x64aa2f22, so the holders are read from the setter's logs, not yet done.
- 2026-12-09: at block 26,590,000 restricted() is true, so the signed path is on; the implementation is UUPS with scheduleUpgrade and a guardian, so the fix is a scheduled upgrade — rated MEDIUM, funds-loss on the executor's own tokens. The signer list is still unread.
