---
id: bescwrappedeth-94b89226-minter-key
format: 2
title: Wrapped BESC mints from one backend EOA a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: One backend EOA minted recently; fixed in the code, and the token cannot be upgraded, so a new deployment is needed.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b"
  name: "BESCWrappedETH"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b#code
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
  txs_90d:
  last:
impact: funds-loss
action: Deploy a new wBESC whose mint is a contract that verifies post-quantum signatures, and migrate holders.
evidence_level: source
primitive: ecrecover
checks:
- id: mint-backend
  source: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  file: BESCWrappedETH.sol
  lines: [604, 605]
  has: 'require(msg.sender == backend, "Only backend can mint");'
  says: mint is limited to the backend address
  for: [what, justification, evidence-1]
- id: backend-fixed
  source: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  file: BESCWrappedETH.sol
  line: 553
  has: backend = _backend;
  says: the constructor fixes the backend and no setter changes it
  for: [what, justification, action]
- id: backend-getter
  source: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  file: BESCWrappedETH.sol
  line: 467
  has: address public backend;
  says: backend is a public address
  for: [what]
- id: backend
  call: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  fn: backend()(address)
  is: '0x57118d83e76dee7db5c6b71da12b2cd625ebab9d'
  says: the backend is 0x57118d83e76dee7db5c6b71da12b2cd625ebab9d
  for: [what, justification, evidence-2]
- id: backend-code
  code: '0x57118d83e76dee7db5c6b71da12b2cd625ebab9d'
  is: delegation
  says: the backend is an EOA with a 23-byte EIP-7702 delegation, not a contract
  for: [what, justification]
- id: supply
  call: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  fn: totalSupply()(uint256)
  is: '17646510701825'
  says: 17,646.510701825 wBESC are outstanding
  for: [what, evidence-3]
- id: mint-tx
  tx: '0xaf1f8bfca4c1e30c9fc961ff1418c6e82bf0c1d78fc610d5451e572c25950972'
  to: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  ok: true
  says: a mint transaction to wBESC succeeded at block 26,514,486
  for: [evidence-2, what]
- id: mint-log
  logs: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x000000000000000000000000926cc674001206761f0c08b7b8448543a41854fe']
  from: 26514486
  to: 26514486
  min: 1
  says: wBESC minted to 0x926cc674001206761f0c08b7b8448543a41854fe in that block
  for: [evidence-2, what]
- id: no-impl
  storage: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [upgradeable, notes]
- id: no-upgrade
  selector: '0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b'
  fn: upgradeTo(address)
  absent: true
  says: the token has no upgradeTo function
  for: [upgradeable, action]
sources:
- who: "skylenet:T-01a26390-9365-75ba-89e4-13210dced431, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Wrapped BESC mints only for its backend, fixed in its code. That backend is an EOA with a 23-byte EIP-7702 delegation, and it called the token directly to mint recently. A quantum attacker who derives its key mints wBESC without limit; the token cannot be upgraded, so the fix is a new deployment.

## Evidence

- [mint](https://etherscan.io/address/0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b#code) requires `msg.sender == backend`, and the constructor fixes that address.
- [This transaction](https://etherscan.io/tx/0xaf1f8bfca4c1e30c9fc961ff1418c6e82bf0c1d78fc610d5451e572c25950972) called the token directly and minted 32.786168695 wBESC.
- [wBESC](https://etherscan.io/token/0x94b8922660df3aaf0a01e2f89fb2d113e5749c0b) has 17,646.510701825 tokens outstanding; no USD value is stated.

## Reviewer notes

### Mechanism

Wrapped BESC is a plain ERC20 at 0x94b89226. mint(to,amount) (BESCWrappedETH lines 604-610) requires msg.sender == backend and mints without a cap. The constructor sets backend at line 553; there is no setter, and the token is not a proxy and has no upgrade function. At the block, backend() is 0x57118d83e76dee7db5c6b71da12b2cd625ebab9d, an EOA whose account carries a 23-byte EIP-7702 delegation (0xef0100...), not a contract; the delegation does not gate a transaction the account sends itself. The mint transaction 0xaf1f8bfc was sent by that address to the token and emitted a Transfer from the zero address to 0x926cc674. The burn path charges a 0.1% bridge fee, so the token is a bridge wrapper. A quantum attacker who derives the backend key mints wBESC without limit; the only fix is a new deployment and a holder migration.

### Checks

- Header facts read at block 26,590,000: no proxy, no upgrade function, name BESCWrappedETH.
- Ruled out: a contract backend. backend() answers 0x57118d83 and eth_getCode there is a 23-byte EIP-7702 delegation, not contract code.
- Ruled out: a setter or an upgrade. The source sets backend only in the constructor, and the runtime code has no upgradeTo selector and no DELEGATECALL.
- The value is left at what the contract holds, $0; its supply is 17,646.510701825 wBESC, but the only Uniswap pair has zero reserves at the block, so no USD price is established.

### Questions

- What is wBESC's market value at the block? Its Uniswap pair 0x25938c4017c38ac3129a51814dea1f980a56c1aa has zero reserves, so the card states no USD value.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26,590,000; judgment written from the verified source, the backend call and code, and the mint transaction.
