---
id: contract-315899c4-operator-signature
format: 2
title: Account takes a signed time window from one ECDSA key held in a registry
status: confirmed
severity: LOW
justification: A forged registry key sets buyFrom's year-long window; the key is unset today and one role sets another, so LOW.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x315899c416b0c8ecff2aa36831b8f4e4c838a0a4'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xddf60c9da1696450b9a3992ff639aa673093aaae92e29731059bcfcd8f909ccf.sol
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have a CONFIG_MANAGER_ROLE holder set a post-quantum key, or retire the signed window, before any key is set.
evidence_level: bytecode
checks:
- id: lib-call
  bytecode: '0x315899c416b0c8ecff2aa36831b8f4e4c838a0a4'
  has: a9714e0c00000000000000000000000000000000000000000000000000000000
  says: the account builds a call to library function 0xa9714e0c
  for:
  - what
  - evidence-2
- id: lib-addr
  bytecode: '0x315899c416b0c8ecff2aa36831b8f4e4c838a0a4'
  has: 73b391851b863fc1c90dae91696076896f81596f7d
  says: the library address is a constant in the account code
  for:
  - what
  - evidence-2
- id: lib-fn
  bytecode: '0xb391851b863fc1c90dae91696076896f81596f7d'
  has: 63a9714e0c
  says: the library dispatches function 0xa9714e0c
  for:
  - what
  - evidence-1
- id: registry
  bytecode: '0xb391851b863fc1c90dae91696076896f81596f7d'
  has: 6f0f5fcd35885bfe4c700042ce7cb39554
  says: the library calls a fixed registry address
  for:
  - what
  - evidence-1
  - justification
- id: key
  bytecode: '0xb391851b863fc1c90dae91696076896f81596f7d'
  has: 7f42cfb1d770ab564d12981722bc0b87960b916fdd6fa0c54a5335ba8302c46b60
  says: the library asks the registry for the address under one fixed key
  for:
  - what
  - evidence-1
  - justification
- id: getaddress
  bytecode: '0xb391851b863fc1c90dae91696076896f81596f7d'
  has: 7f21f8a721
  says: the registry call is getAddress(bytes32)
  for:
  - what
  - evidence-1
- id: recover
  bytecode: '0xb391851b863fc1c90dae91696076896f81596f7d'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the library holds the ECDSA signature bound of its recovery code
  for:
  - what
  - evidence-1
- id: window
  bytecode: '0xb391851b863fc1c90dae91696076896f81596f7d'
  has: 7f17e3e73c9899a2a21e7ae5b2fc286a77d4903c0979f27baf0730ce5db138e412
  says: the library writes a namespaced storage slot of the account
  for:
  - what
  - justification
- id: registry-code
  code: '0x000000000f5fcd35885bfe4c700042ce7cb39554'
  is: contract
  says: the registry is a deployed contract
  for:
  - what
- id: registry-src
  source: '0x08a3f3761e42c7a5abaa1748dcbc86c7d4651d9f'
  file: BittyV1Guard.sol
  line: 253
  has: function getAddress(bytes32 key) external view override returns (address)
  says: the registry's implementation is verified as BittyV1Guard with a keyed getAddress
  for:
  - notes
- id: registry-key
  call: '0x000000000f5fcd35885bfe4c700042ce7cb39554'
  fn: getAddress(bytes32)(address)
  args:
  - '0x42cfb1d770ab564d12981722bc0b87960b916fdd6fa0c54a5335ba8302c46b60'
  is: '0x0000000000000000000000000000000000000000'
  says: the registry returns no address for the key, so no signature can match it
  for:
  - notes
  - justification
- id: setter-role
  source: '0x08a3f3761e42c7a5abaa1748dcbc86c7d4651d9f'
  file: BittyV1Guard.sol
  line: 257
  has: function setAddress(bytes32 key, address value) external override onlyRole(CONFIG_MANAGER_ROLE)
  says: one role holder sets the key
  for:
  - justification
  - action
- id: buyfrom-window
  bytecode: '0xb391851b863fc1c90dae91696076896f81596f7d'
  has: 6301e13380
  says: buyFrom extends the window by 31,536,000 seconds, a year
  for:
  - what
  - notes
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyFrom extends the window by a year for a token fee, the registry returns no address for the key so the signed path is dormant, and one CONFIG_MANAGER_ROLE holder sets the key"
  claims: "6b480286249447c0d0e8f7252ba75fe8fe9d05fc2c611766bb8638e66e1fccf7"
related: []
---

## What happens

This account takes a signed start and end time and writes it into its storage after an ECDSA recovery. The signer must equal the address a registry returns for one fixed key. buyFrom reads the window as a year-long subscription. A quantum computer could set it for free; the key is unset today.

## Evidence

- The [decompiled library](code/0xddf60c9da1696450b9a3992ff639aa673093aaae92e29731059bcfcd8f909ccf.sol) recovers an ECDSA signer and compares it with the registry's getAddress for one key before writing the window.
- The [account code](https://etherscan.io/address/0x315899c416b0c8ecff2aa36831b8f4e4c838a0a4#code) calls that library function from one of its public functions.

## Reviewer notes

### Mechanism

Account selector 0x27ebc623(uint64,uint64,bytes) reads an address from its storage (internal 0x39da) and delegatecalls library 0xb391851b a9714e0c(address,uint64,uint64,bytes). The library checks the two times against each other and the current time, builds an EIP-712 digest (typehash 0x33b134b5) over the three values, calls registry 0x000000000f5fcd35 getAddress(0x42cfb1d7...), recovers the signer with OZ ECDSA and compares; on success it writes uint64 values into slots 0x17e3e73c...e400/e412. buyFrom (0x691a3f64) in the same library reads the top 64 bits of slot ...e400 as a time gate. Read from decompiled code and disassembly only.

### Checks

- eth_getCode at block 26,590,000: 24,569 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x315899c416b0c8ecff2aa36831b8f4e4c838a0a4: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Registry 0x000000000f5fcd35 is a ParkERC1967Proxy whose implementation 0x08a3f376 is verified as BittyV1Guard; its keys are keccak256 strings such as "bitty.owner"; 0x42cfb1d7 did not match the names tried.
- Ruled out an ERC-1271 path: no isValidSignature selector in the library.
- No transaction called 0x27ebc623 on this account up to the block (Blockscout).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
- 2026-12-09: the questions answered at block 26,590,000: buyFrom checks the window and extends it by a year while taking a token fee, the registry returns no address for the key so the signed path is dormant, and one CONFIG_MANAGER_ROLE holder sets the key (BittyV1Guard.sol:257). Rated LOW, liveness, and confirmed.
