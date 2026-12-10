---
id: contract-826dd08a-drand-bls-work-log
format: 2
title: An unused work-log implementation holds its own drand BLS key
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x826dd08a0076d0dff4b35779b2dacbda34b4d61c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 0
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: pairing
  bytecode: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  has: 600f
  says: the contract calls the BLS12-381 pairing-check precompile (address 0x0f)
  for:
  - what
  - evidence-1
  - justification
- id: drand-key
  call: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  fn: drandPublicKey()(bytes)
  is: "0x000000000000000000000000000000000d1fec758c921cc22b0e17e63aaf4bcb5ed66304de9cf809bd274ca73bab4af5a6e9c76a4bc09e76eae8991ef5ece45a0000000000000000000000000000000003cf0f2896adee7eb8b5f01fcad3912212c437e0073e911fb90022d3e760183c8c4b450b6a0a6c3ac6a5776a2d106451000000000000000000000000000000000e5db2b6bfbb01c867749cadffca88b36c24f3012ba09fc4d3022c5c37dce0f977d3adb5d183c7477c442b1f045152730000000000000000000000000000000001a714f2edb74119a2f2b0d5a7c75ba902d163700a61bc224ededd8e63aef7be1aaf8e93d7a9718b047ccddb3eb5d68b"
  says: the contract holds a 256-byte BLS12-381 G2 public key, drand's unchained format
  for:
  - what
  - evidence-2
- id: genesis
  call: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  fn: DRAND_GENESIS()(uint256)
  is: 1692803367
  says: the stored drand genesis time matches drand's public quicknet chain (genesis 2023-08-23T20:09:27Z)
  for:
  - evidence-2
- id: behind-proxy
  storage: "0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  says: the proxy 0xde9220f2 runs this contract's code
  for:
  - what
  - evidence-3
  - notes
- id: no-beacons
  logs: "0x826dd08a0076d0dff4b35779b2dacbda34b4d61c"
  topic: "0x66cbca5256d1a4b55a9aea77bf362184558355c1d6c6ff9a0aa0ebae163b9962"
  from: 26576388
  count: 0
  says: no round was ever posted to this address
  for:
  - what
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25e73-e6f5-77ac-8777-939d973e31fb, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pairing and drand-key show a drand check with its own key; behind-proxy and no-beacons show it is the proxy 0xde9220f2 code and unused; the use question stays open"
  claims: "e0ac767b91670cfc8b03b405d5a1317a76de5ce4b34b4ad6dba4fbb5429dddde"
related: []
---

## What happens

This contract is the code behind the proxy 0xde9220f2, but its own deployment stored drand's BLS12-381 key, so rounds can be posted to it directly. Nothing has posted one, and no game uses it. A drand round has one valid signature: a key holder can only post rounds early, not change them.

## Evidence

- [The contract](https://etherscan.io/address/0x826dd08a0076d0dff4b35779b2dacbda34b4d61c#code) calls the BLS12-381 pairing-check precompile (address 0x0f) to verify a posted beacon round.
- [It holds](https://etherscan.io/address/0x826dd08a0076d0dff4b35779b2dacbda34b4d61c#readContract) a BLS12-381 G2 public key and a genesis time matching drand's public quicknet chain.
- [The proxy 0xde9220f2](https://etherscan.io/address/0xde9220f29d5e598a3bdff4ed2dad95dc672a7a64) runs this contract's code.

## Reviewer notes

### Mechanism

Decompiled (heimdall 0.9.2; no verified source). It is the DineWorkLog implementation of the EIP-1967 proxy 0xde9220f2, created by the admin contract 0x4841eb2b; its constructor stored the drand key in its own storage (the proxy received a copy of those slots), while setup() (0x14F63914, a DineSetup never locked) and the genesis are constants in the code. postBeacon(uint64,bytes) checks no caller: it requires an unposted round and a valid signature, then stores sha256(signature). wire() is gated to the setup contract, whose owner could still add this address as a part. tickets, plan and runs are unset here and at the proxy. The contract makes no value-moving call.

### Checks

- eth_getCode at block 26,590,000: 24,546 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x826dd08a0076d0dff4b35779b2dacbda34b4d61c: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: the contract holds no ETH; Blockscout shows no transactions to it since it deployed
- At the block, the proxy 0xde9220f2 and this contract return the same key, setup and genesis, and no round was posted to either; the key here is in this contract's own storage (its creation transaction passes the key to its constructor), so it was set up on its own.

### Questions

- Will this implementation ever be wired into a game on its own (its setup's owner could add it as a part), or is it used only through the proxy 0xde9220f2? If only through the proxy, it is not affected here, and the drand issue belongs on the proxy's card.

### History

- 2026-12-10: checked by casparschwa (#1048): it is not standalone but the implementation of proxy 0xde9220f2; a removal as an unused implementation was refused by a refuter because its constructor set its own drand key, so it stays a candidate. Severity and justification cleared until the question is answered.
- 2026-12-09: reported by CPerezz:01a257fe. Created at block 26,576,388, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
