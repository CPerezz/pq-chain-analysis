---
id: contract-ddef181a-sp1-proof
format: 2
title: "Unverified bridge mints wrapped NFTs on SP1 proofs classical computing forges"
status: candidate
severity:
justification:
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd0d72e3b30e3527490d5526456d58d1ea32905e0"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: selector
  bytecode: '0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: proven-record
  call: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  fn: "proven(uint32)(address)"
  args: [31]
  is: "0xa98e7189cf57e4fb1b7a97289fbb68cc4ba9d6a5"
  says: token id 31's recorded recipient is an address, set by a proof
  for: [what, evidence-1]
- id: owner-of
  call: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  fn: "ownerOf(uint256)(address)"
  args: [31]
  is: "0xa98e7189cf57e4fb1b7a97289fbb68cc4ba9d6a5"
  says: claiming minted token 31 to the same recorded recipient
  for: [what, evidence-1]
- id: proven-log
  logs: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  topic: "0xab4892936b69275a0ac9be42d1b7b9e2fc2ccf2eb3e8553b2921c7310afa29c6"
  from: 26078750
  to: 26078750
  count: 2
  says: one successful proof call in block 26,078,750 recorded two token ids with their recipients
  for: [what, evidence-1]
- id: router
  call: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  fn: "ROUTER()(address)"
  is: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  says: the contract resolves its client through this router
  for: [what, evidence-2]
- id: client-id
  call: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  fn: "clientId()(string)"
  is: "cosmoshub-0"
  says: it asks the router for the client registered as cosmoshub-0
  for: [what, evidence-2]
- id: client-lookup
  call: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  fn: "getClient(string)(address)"
  args: ["cosmoshub-0"]
  is: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  says: the router answers with the SP1 ICS-07 cosmoshub-0 client
  for: [what, evidence-2]
- id: client-verifier
  call: "0x4bb8a05d5b40df7a3b97770e1943461b681b62e9"
  fn: "VERIFIER()(address)"
  is: "0x397a5f7f3dbd538f23de225b51f532c34448da9b"
  says: the client checks proofs with Succinct's SP1 verifier gateway
  for: [what, evidence-2]
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes the v6.1.0 selector to the v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what, evidence-2]
- id: getclient-in-code
  bytecode: '0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e'
  has: 7eb78932
  says: the code itself builds the router's getClient(string) selector to look the client up
  for: [notes]
- id: router-proxy
  storage: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x17fa3a98d0239a399927c7c3ccde142e08deb7b5"
  says: the router is a proxy, so its authority can replace its client registry logic
  for: [notes]
- id: router-authority
  call: "0x3af134307d5ee90faa2ba9cdba14ba66414cf1a7"
  fn: "authority()(address)"
  is: "0x3fa3f45ace1645614c80679aeece0a82a93c77ec"
  says: the router is governed by an AccessManager, not by this contract
  for: [notes]
- id: no-proxy
  storage: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [notes, evidence-2]
- id: no-proxy-admin
  storage: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [notes, evidence-2]
- id: no-beacon
  storage: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [notes, evidence-2]
- id: no-eip1822
  storage: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [notes, evidence-2]
- id: no-zos
  storage: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [notes, evidence-2]
- id: no-zos-admin
  storage: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [notes, evidence-2]
- id: no-upgrade
  selector: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgrade function of its own
  for: [notes, evidence-2]
- id: minted
  call: "0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e"
  fn: "totalSupply()(uint256)"
  is: 11
  says: 11 wrapped tokens exist at the block, minted on proven ids 28 to 38
  for: [notes, evidence-1]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An unverified bridge records a recipient for each token id an SP1 proof carries and mints that ERC-721 token to it. Its client, looked up from the router by name, checks proofs on the SP1 gateway, whose v6.1.0 route is Groth16 over BN254, which an attacker with that classical computing forges.

## Evidence

- Its [code](https://etherscan.io/address/0xddef181a0b9f5a090830f9ccbe5ffb0d2ba07a7e#code) records proven[tokenId] = recipient (two Proven events in block 26,078,750) and claimMany mints; proven(31) and ownerOf(31) are 0xa98e7189 at the block.
- ROUTER() is 0x3af13430, clientId() is "cosmoshub-0", and the router returns the client 0x4bb8a05d, whose VERIFIER() is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code) with route 0x4388a21c to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

The runtime code carries SP1's verifyProof selector (0x41493c60) and the router's getClient selector, and builds both calls; there is no verified source. At the block, ROUTER() = 0x3af1, clientId() = "cosmoshub-0", getClient("cosmoshub-0") = 0x4bb8a05d, its VERIFIER() = the gateway 0x397a5f7f, and routes(0x4388a21c) = (0xb69f2584, false), SP1's v6.1.0 Groth16 verifier over BN254. The recorded-recipient mint is on chain: Proven was emitted twice in block 26,078,750 by a successful call through the multicall contract 0xdb9b1e94, proven(31) = ownerOf(31) = 0xa98e7189 at the block, and totalSupply() = 11 (ids 28 to 38). claim and claimMany mint, and no burn is in the dispatch list.

Two things are open and decide the rating. The client is not cached at deploy: lightClient() resolves it with ROUTER.getClient(clientId) at call time (internal function 0x1162), with no CLIENT() getter or client constant, unlike BadBridge's verified source, which caches it at deploy. The router is a proxy (implementation 0x17fa3a98) governed by an AccessManager (authority() = 0x3fa3f45a) whose implementation carries migrateClient and addClient, so the router's operator may be able to register a different client for cosmoshub-0 and change the verification. If it can, the fix is a client migration or a new deployment (MEDIUM); if it cannot, the chain ends in the gateway route nobody can repoint (CRITICAL). That power is not established here, so no rating is proposed.

### Checks

- code at block 26,588,000: 14,052 bytes, not verified; the reads are bytecode and calls.
- proven(31) = ownerOf(31) = 0xa98e7189; Proven twice in block 26,078,750; totalSupply() = 11.
- ROUTER 0x3af13430, clientId "cosmoshub-0", getClient → 0x4bb8a05d, VERIFIER 0x397a5f7f, route (0xb69f2584, false); the v6.1.0 verifier embeds BN254's modulus.
- the router's implementation slot is 0x17fa3a98 and its authority is 0x3fa3f45a; this contract's own implementation, admin, beacon, EIP-1822 and ZeppelinOS slots are empty, with no upgradeTo selector.
- owner() = 0xd0d72e3b; the dispatch list has setRoyalty, setContractURI and ownership transfers, no client, router or verifier setter.
- value at the block: 0 wei and 0 priced tokens, $0.

### Questions

- Can the AccessManager behind the router replace the client registered as cosmoshub-0 (migrateClient)? Yes is MEDIUM, no is CRITICAL.
- Who is the contract's team? Unverified code, no label, and the collection is named "ReeceBadTestTwo".

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: verifier link proven at block 26,588,000 (ROUTER, clientId, getClient, VERIFIER, route, BN254) instead of the trace-only claim; the mint path is on chain (Proven in block 26,078,750, proven = ownerOf, 11 minted); wording moved to classical computing. Rating left open on the router's migrateClient power.
