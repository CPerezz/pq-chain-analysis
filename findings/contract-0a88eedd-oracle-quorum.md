---
id: contract-0a88eedd-oracle-quorum
format: 2
title: Bridge vault releases deposits on one oracle's ECDSA signature
status: confirmed
severity: MEDIUM
justification: A quorum of one forgeable oracle key releases what the vault holds; fixing it needs a proxy upgrade.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x0a88eedd56eaa60f83a72fef77dee5b20c72f96e'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xe91c8b740d46f71cffe3e2b68873a8c8a688521b279ca532ba38c352a86d02a4.sol
  proxy_of: '0xa4e3a9651113047803eb447947ad750b0165c394'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x50060cdcc3ab1aa94cc363ae63f3fe6bb5d8c9b1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the release check to a post-quantum attestation with a larger oracle quorum before the vault takes deposits.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x0a88eedd56eaa60f83a72fef77dee5b20c72f96e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa4e3a9651113047803eb447947ad750b0165c394'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: quorum
  call: '0x0a88eedd56eaa60f83a72fef77dee5b20c72f96e'
  fn: quorum()(uint256)
  is: 1
  says: one signature suffices
  for:
  - what
  - evidence-1
  - justification
- id: oracle
  call: '0x0a88eedd56eaa60f83a72fef77dee5b20c72f96e'
  fn: oracles(uint256)(address)
  args:
  - 0
  is: '0xc3320ddb35129f36e4b56d371786dacd032aca20'
  says: the only oracle is 0xc3320ddb
  for:
  - what
  - evidence-1
- id: is-oracle
  call: '0x0a88eedd56eaa60f83a72fef77dee5b20c72f96e'
  fn: isOracle(address)(bool)
  args:
  - '0xc3320ddb35129f36e4b56d371786dacd032aca20'
  is: 'true'
  says: 0xc3320ddb is an oracle
  for:
  - what
  - evidence-1
- id: oracle-nonce
  nonce: '0xc3320ddb35129f36e4b56d371786dacd032aca20'
  is: 2
  says: the oracle account has sent transactions, so its public key is on chain
  for:
  - notes
- id: release
  bytecode: '0xa4e3a9651113047803eb447947ad750b0165c394'
  has: 632c19cfca
  says: the implementation dispatches the release function 0x2c19cfca
  for:
  - what
  - evidence-2
- id: typehash
  bytecode: '0xa4e3a9651113047803eb447947ad750b0165c394'
  has: 7f941084cc3920d7c576bfc402a72446ae9c15bd8207f41816e9ff2965da5062fe
  says: the release digest uses a fixed type hash
  for:
  - what
  - evidence-2
- id: recover
  bytecode: '0xa4e3a9651113047803eb447947ad750b0165c394'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the implementation recovers signers with ECDSA
  for:
  - what
  - evidence-2
- id: distinct-order
  bytecode: '0xa4e3a9651113047803eb447947ad750b0165c394'
  has: 826001600160a01b0316816001600160a01b03161180
  says: the counter requires each recovered oracle address to be strictly greater than the previous one, so a signer cannot count twice
  for:
  - notes
- id: oracle-map
  bytecode: '0xa4e3a9651113047803eb447947ad750b0165c394'
  has: 6005602052604090205460ff16
  says: each signer is looked up in the oracle mapping in slot 5 and must be flagged
  for:
  - notes
- id: quorum-slot
  bytecode: '0xa4e3a9651113047803eb447947ad750b0165c394'
  has: 5b6006548114611140575f5ffd
  says: the count is required to equal the quorum the getter reads from storage slot 6
  for:
  - notes
- id: deposit
  selector: '0xa4e3a9651113047803eb447947ad750b0165c394'
  fn: deposit(address,bytes32,uint256)
  says: users deposit tokens or ETH into the vault
  for:
  - what
  - justification
- id: admin-slot
  storage: '0x0a88eedd56eaa60f83a72fef77dee5b20c72f96e'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x50060cdcc3ab1aa94cc363ae63f3fe6bb5d8c9b1'
  says: the EIP-1967 admin slot holds the account that can upgrade the proxy
  for:
  - notes
- id: admin-owner
  call: '0x50060cdcc3ab1aa94cc363ae63f3fe6bb5d8c9b1'
  fn: owner()(address)
  is: '0x4690ad8a82ca94c15466526c5d05edf3ce9f229a'
  says: the proxy admin is owned by 0x4690ad8a, not by the oracle
  for:
  - justification
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: the counter at 0x1133 requires each recovered oracle address to increase strictly and the count to equal quorum in slot 6; quorum() is 1 and the one oracle is an account with nonce 2"
  claims: "66c78af20b75e963d5d927b02b9437107cb05533832da46922212b3621b702c0"
related: []
---

## What happens

This bridge vault takes deposits and pays them out when its oracles sign a release. At the block it needs one signature, from its single oracle key, checked with ECDSA. A quantum computer that recovers that key could release everything the vault holds.

## Evidence

- The [vault](https://etherscan.io/address/0x0a88eedd56eaa60f83a72fef77dee5b20c72f96e#code) reports a quorum of 1 and one oracle, a plain account.
- The [decompiled release function](code/0xe91c8b740d46f71cffe3e2b68873a8c8a688521b279ca532ba38c352a86d02a4.sol) pays out after counting oracle signatures over epoch, id, token, recipient and amount.

## Reviewer notes

### Mechanism

release 2c19cfca(bytes32 id, address token, address to, uint64 amount, bytes[] sigs) requires quorum != 0, not reentered, id not released, to not zero or self, amount > 0; digest = typehash 0x941084cc over epoch, id, token, to, amount; internal 0x1133 counts oracle signatures (OZ ECDSA, isOracle mapping) and requires each recovered address to be strictly greater than the last, so no signer counts twice, and the count to equal quorum (slot 6); then marks id released and pays ETH or the token. 2f58919d changes depositFee on the same quorum. initialize (creation tx 0xc9775f1f) set quorum 1, epoch 1 and oracle 0x4690ad8a, who is also the initial owner of ProxyAdmin 0x50060cdc; the oracle now read is 0xc3320ddb, so the list was changed since.

### Checks

- eth_getCode at block 26,590,000: 1,114 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xa4e3a9651113047803eb447947ad750b0165c394
- EIP-1967 admin slot at block 26,590,000: 0x50060cdcc3ab1aa94cc363ae63f3fe6bb5d8c9b1
- Sourcify/Blockscout for 0x0a88eedd56eaa60f83a72fef77dee5b20c72f96e: not verified
- Sourcify/Blockscout for 0xa4e3a9651113047803eb447947ad750b0165c394: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Holdings: none on Blockscout; the vault had no deposit up to the block.
- Ruled out an ERC-1271 path: no isValidSignature selector in the implementation.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
- 2026-12-09: the counter at 0x1133 read in the disassembly: it requires the recovered oracle addresses to increase strictly (0x11d0) and the count to equal quorum, storage slot 6 (0x1136); the question is answered and the entry confirmed at block 26,590,000.
- 2026-12-09: the admin-owner note corrected: the ProxyAdmin is owned by 0x4690ad8a, while the oracle now listed is 0xc3320ddb.
