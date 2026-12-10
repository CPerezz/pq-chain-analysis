---
id: contract-b8361b6a-ecdsa-only-dispute-signature
format: 2
title: Floor's complaint and answer signatures are ECDSA-only
status: candidate
severity: MEDIUM
justification: A forged complaint or answer decides a dispute against a party; the proxy's admin can upgrade it.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb8361b6a007ce0ad31a8dbd70cc81037dd10419b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb8361b6a007ce0ad31a8dbd70cc81037dd10419b#code
  proxy_of: "0xdf54e4797996a43fd0c4607633f501e29e5f4413"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4841eb2b445e1ee2da4d88756f3a08f24f33376f"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the complaint and answer entries to check a signer's code and ask accounts through ERC-1271.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xb8361b6a007ce0ad31a8dbd70cc81037dd10419b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000df54e4797996a43fd0c4607633f501e29e5f4413'
  says: the proxy's EIP-1967 slot names the dispute contract 0xdf54e479
  for: [what]
- id: recover
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0841161358d579160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa15'
  says: the entries recover the filing party with ecrecover, s bound checked, full gas
  for: [what, evidence-1]
- id: answer-sel
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '630d16f18d'
  says: the dispatcher carries the answer entry 0x0d16f18d
  for: [what, evidence-2]
- id: complaint-sel
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '634ca3b384'
  says: and the complaint entry 0x4ca3b384
  for: [what, evidence-2]
- id: no-1271
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '1626ba7e'
  absent: true
  says: no ERC-1271 selector appears
  for: [what, justification]
- id: no-1271-shift
  bytecode: '0xdf54e4797996a43fd0c4607633f501e29e5f4413'
  has: '630b135d3f60e11b'
  absent: true
  says: nor is that selector built by a shift
  for: [what]
- id: admin
  storage: '0xb8361b6a007ce0ad31a8dbd70cc81037dd10419b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000004841eb2b445e1ee2da4d88756f3a08f24f33376f'
  says: the proxy's admin slot names 0x4841eb2b, which can upgrade it
  for: [justification, action]

sources:
- who: "skylenet:T-01a26175-b6fd-7519-8dd3-1d0c1687ffc0"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Floor decides disputes from a signed complaint and a signed answer. Each entry rebuilds an EIP-712 digest, recovers the filing party with ecrecover (pc 0x3566) and requires it to be a party named in the call. No path asks that account for code or ERC-1271, so a forged complaint decides the dispute.

## Evidence

- [The dispute contract](https://etherscan.io/address/0xb8361b6a007ce0ad31a8dbd70cc81037dd10419b#code) recovers the filing party with ecrecover at pc 0x3566 and never calls ERC-1271.
- [Its entries](https://etherscan.io/address/0xb8361b6a007ce0ad31a8dbd70cc81037dd10419b#writeContract) 0x0d16f18d and 0x4ca3b384 carry the answer and the complaint, each with a 65-byte signature.

## Reviewer notes

### Mechanism

The proxy 0xb8361b6a delegatecalls 0xdf54e479 (EIP-1967 slot). The answer entry 0x0d16f18d and the complaint entry 0x4ca3b384 take an order id, a struct of parties, a deadline and a 65-byte signature. Each rebuilds the EIP-712 digest from the contract's domain, chain id and address, checks the deadline and the s bound, and recovers v, r, s at 0x3566; the recovered address is compared with the party named in the call. Both entries also read the order book at 0xac027c90 through 0xc7e85f94. No branch reads the signer's code size or calls ERC-1271.

### Checks

- Header facts at block 26,590,000; row 434 of the post-snapshot proxy rows (#524), family 0x6f18a142.
- The proxy is upgradeable by the admin contract 0x4841eb2b; the implementation 0xdf54e479 is unverified.
- eth_getCode at block 26,590,000: proxy 794 bytes, implementation 15,751 bytes
- Sourcify/Blockscout for 0xb8361b6a and 0xdf54e479: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### Questions

Whether the signature must come from the party filing the complaint or answer, or from its counterparty: the comparison target is an address in the call and the entry names are unresolved. If it is the counterparty's earlier signature, the card is PQ-15 instead.

### History

- 2026-12-10: judged from the runtime bytecode at block 26,590,000 (task #561).
