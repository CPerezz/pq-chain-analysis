---
id: contract-f98c9a51-groth16-unshield
format: 2
title: A shielded pool built from Railgun code pays out on forgeable BN254 proofs
status: confirmed
severity: MEDIUM
justification: A forged proof could take what users shield here; the deployer's key can upgrade the proof check.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf98c9a515381e568c131484f9620b916accb8634"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf98c9a515381e568c131484f9620b916accb8634#code
  proxy_of: "0x4335734785662ee8ddb4f03db3b49e41359ef978"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x70860b0cebe37ff131b07ef7c44ca81bf88828a4"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade to a post-quantum (hash-based) proof verifier before users shield funds in this pool.
evidence_level: bytecode
checks:
- id: pairing
  bytecode: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  has: 6103008560086107d05a03fa
  says: 'the implementation makes a 768-byte staticcall to the BN254 pairing precompile (address 8), as Railgun''s Snark library does'
  for:
  - what
  - evidence-1
  - justification
- id: transact
  selector: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  fn: transact((((uint256,uint256),(uint256[2],uint256[2]),(uint256,uint256)),bytes32,bytes32[],bytes32[],(uint16,uint72,uint8,uint64,address,bytes32,(bytes32[4],bytes32,bytes32,bytes,bytes)[]),(bytes32,(uint8,address,uint256),uint120))[])
  says: 'the implementation has Railgun''s transact entry point'
  for:
  - what
  - evidence-1
- id: shield
  selector: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  fn: shield(((bytes32,(uint8,address,uint256),uint120),(bytes32[3],bytes32))[])
  says: 'the implementation has Railgun''s shield entry point, through which users deposit tokens'
  for:
  - what
  - whose
- id: payout
  bytecode: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  has: 5b6040516001600160a01b0383166024820152604481018290526118b490849063a9059cbb
  says: 'the payout helper builds an ERC-20 transfer(to, amount)'
  for:
  - what
  - notes
- id: payoutcall
  bytecode: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  has: 6135c46001600160a01b03841685356001600160781b038516613beb56
  says: 'the unshield step pays the note''s address through that payout helper'
  for:
  - what
  - notes
- id: verifycall
  bytecode: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  has: 5b610ea883612125565b610ee057
  says: 'validateTransaction calls verify and fails on false'
  for:
  - notes
- id: snarkfail
  bytecode: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  has: 7224b73b30b634b21029b730b93590283937b7b360691b
  says: 'the failure reason "Invalid Snark Proof" is in the code'
  for:
  - notes
- id: nullify
  bytecode: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  has: 5261696c67756e4c6f6769633a204e6f746520616c7265616479207370656e74
  says: 'the code refuses a note already spent'
  for:
  - notes
- id: ecmul
  bytecode: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  has: 60076107d05a03fa
  says: 'the proof check also uses BN254 precompile 7 (ecMul)'
  for:
  - notes
  - justification
- id: ecadd
  bytecode: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  has: 60066107d05a03fa
  says: 'the proof check also uses BN254 precompile 6 (ecAdd)'
  for:
  - notes
  - justification
- id: novk
  selector: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  fn: 'setVerificationKey(uint256,uint256,(string,(uint256,uint256),(uint256[2],uint256[2]),(uint256[2],uint256[2]),(uint256[2],uint256[2]),(uint256,uint256)[]))'
  absent: true
  says: 'Railgun''s setVerificationKey selector is not in the implementation'
  for:
  - notes
- id: noinit
  selector: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  fn: 'initializeRailgunLogic(address,uint120,uint120,uint256,address)'
  absent: true
  says: 'Railgun''s initializer selector is not in the implementation'
  for:
  - notes
- id: nofee
  selector: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  fn: 'changeFee(uint120,uint120,uint256)'
  absent: true
  says: 'Railgun''s changeFee selector is not in the implementation'
  for:
  - notes
- id: vksetter
  bytecode: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  has: 63edbeee6a14610627
  says: 'the dispatcher routes selector 0xedbeee6a to a handler'
  for:
  - notes
- id: vkbody
  bytecode: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  has: 5b6120ca61319a565b600083815260c760209081526040808320858452909152902081906120ef82826154f0565b9050507f6d4b13fd901b098482ff2cbe18be3129899d855426c5bf97d935b0d782361c7d
  says: 'that handler checks the owner, writes the key mapping at slot 0xc7 and logs an event, as Railgun''s setVerificationKey does'
  for:
  - notes
- id: batch
  bytecode: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  has: 633e4ad0f9146103c8
  says: 'a batch key setter 0x3e4ad0f9 is in the dispatcher'
  for:
  - notes
- id: onlyowner
  bytecode: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  has: 5b6033546001600160a01b0316331461164657
  says: 'the owner check compares the caller with storage slot 0x33'
  for:
  - notes
- id: vkread
  bytecode: '0x4335734785662ee8ddb4f03db3b49e41359ef978'
  has: e8565b600084815260c76020908152604080832084845290
  says: 'verify reads its key from the same slot-0xc7 mapping the setters write'
  for:
  - notes
- id: logicowner
  storage: '0xf98c9a515381e568c131484f9620b916accb8634'
  slot: '0x33'
  is: '0x000000000000000000000000eabe1870ab613504e7d9d765c163873586bb6330'
  says: 'the pool logic''s owner, who alone can set keys, is the Delegator'
  for:
  - notes
- id: noshield
  logs: '0xf98c9a515381e568c131484f9620b916accb8634'
  topic: '0x2025c1612f29bb75ef81ea58d241e936f839eac95b4da5413501033f310ca46d'
  from: 26505864
  count: 0
  says: 'nobody has shielded into the pool'
  for:
  - evidence-2
  - notes
- id: notransact
  logs: '0xf98c9a515381e568c131484f9620b916accb8634'
  topic: '0x250741d2c10e007d6c090630f7968aae94758afb7371fdc11c3df5fcf93de111'
  from: 26505864
  count: 0
  says: 'nobody has transacted or unshielded'
  for:
  - evidence-2
  - notes
- id: vkset
  call: '0xf98c9a515381e568c131484f9620b916accb8634'
  fn: 'getVerificationKey(uint256,uint256)(uint256,uint256,uint256)'
  args:
  - 1
  - 2
  is:
  - '32'
  - '512'
  - '20491192805390485299153009773594534940189261866228447918068658471970481763042'
  says: 'the stored key for 1 nullifier and 2 commitments has a nonzero alpha1.x (third word): the key is set'
  for:
  - what
  - evidence-1
- id: empty
  call: '0xf98c9a515381e568c131484f9620b916accb8634'
  fn: 'nextLeafIndex()(uint256)'
  is: '0'
  says: 'no commitment has been inserted yet: nobody has shielded into this pool'
  for:
  - evidence-2
  - notes
- id: paused
  storage: '0xf98c9a515381e568c131484f9620b916accb8634'
  slot: '0x8dea8703c3cf94703383ce38a9c894669dccd4ca8e65ddb43267aa0248711450'
  is: '0x0'
  says: 'the proxy''s paused flag (keccak256(''eip1967.proxy.paused'') - 1) is false'
  for:
  - evidence-2
  - what
- id: pupgrade
  source: '0xf98c9a515381e568c131484f9620b916accb8634'
  file: contracts/proxy/Proxy.sol
  line: 140
  has: 'function upgrade(address _newImplementation) external onlyOwner {'
  says: 'only the address in the proxy''s admin slot can upgrade it'
  for:
  - action
  - evidence-3
  - justification
- id: pa
  source: '0x70860b0cebe37ff131b07ef7c44ca81bf88828a4'
  file: contracts/proxy/ProxyAdmin.sol
  line: 40
  has: 'function upgrade(PausableUpgradableProxy _proxy, address _newImplementation) external onlyOwner {'
  says: 'the ProxyAdmin''s owner can upgrade the proxy'
  for:
  - action
  - evidence-3
  - justification
- id: paowner
  call: '0x70860b0cebe37ff131b07ef7c44ca81bf88828a4'
  fn: 'owner()(address)'
  is: '0xeabe1870ab613504e7d9d765c163873586bb6330'
  says: 'the ProxyAdmin''s owner is Railgun''s Delegator contract deployed with this pool'
  for:
  - evidence-3
- id: delowner
  call: '0xeabe1870ab613504e7d9d765c163873586bb6330'
  fn: 'owner()(address)'
  is: '0x91e1fd262f89be7887294791625608c9f5b818eb'
  says: 'the Delegator''s owner is the account that deployed this pool'
  for:
  - evidence-3
  - justification
- id: eoa
  code: '0x91e1fd262f89be7887294791625608c9f5b818eb'
  is: empty
  says: 'that owner has no code: one ECDSA key controls the upgrade'
  for:
  - evidence-3
  - justification
- id: delexec
  source: '0xeabe1870ab613504e7d9d765c163873586bb6330'
  file: contracts/governance/Delegator.sol
  line: 161
  has: 'return _contract.call{ value: _value }(_data);'
  says: 'the Delegator forwards any call from its owner'
  for:
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: pairing, verifycall, payout and payoutcall show the proof-gated unshield; pupgrade, pa, paowner, delowner and eoa the upgrade path; noshield the unused pool"
  claims: "5d114695e8384ba5d2604e3158ddab1dce781022fe12be72ef175b3f690e9955"
related:
- contract-a3d296ef-groth16-unshield
---

## What happens

It runs a modified copy of Railgun's shielded-pool code: users shield tokens into it and a transfer or unshield is accepted when a Groth16 proof over BN254 verifies. With the setup's secret, which a quantum computer could recover, a forged proof could unshield others' deposits. It holds none yet.

## Evidence

- [The implementation](https://etherscan.io/address/0x4335734785662ee8ddb4f03db3b49e41359ef978#code) has Railgun's shield and transact functions and checks each proof with the BN254 pairing precompile.
- [The pool](https://etherscan.io/address/0xf98c9a515381e568c131484f9620b916accb8634) is not paused and holds no deposits yet.
- [The proxy's](https://etherscan.io/address/0xf98c9a515381e568c131484f9620b916accb8634#code) admin is a ProxyAdmin owned by a Delegator, which one externally owned account owns.

## Reviewer notes

### Mechanism

PausableUpgradableProxy 0xf98c9a515381e568c131484f9620b916accb8634 (verified, Railgun's Proxy.sol) delegates to the unverified implementation 0x4335734785662ee8ddb4f03db3b49e41359ef978, a modified build of Railgun's pool code: it shares 38 of Railgun's 41 selectors (shield, transact, validateTransaction, verify, getVerificationKey, fees, treasury, blocklist), lacks Railgun's setVerificationKey, initializeRailgunLogic and changeFee selectors, has the same bodies under unpublished selectors (0xedbeee6a key setter, 0x27b688e1 initializer, 0x74992727 fee setter), adds a batch key setter (0x3e4ad0f9) and second entry points for shield and transact, and renames every custom event. Read from the bytecode: transact calls validateTransaction, which runs verify (BN254 precompiles 6, 7 and a 768-byte pairing at 8) and fails with "Invalid Snark Proof"; transact then marks the nullifiers spent and, for an unshield, transfers the tokens to the note's address and the fee to the treasury. With the trapdoor a forged proof spends notes it does not own. The key setters are owner-only (slot 0x33, the Delegator 0xeabe1870ab613504e7d9d765c163873586bb6330) and store only a Groth16 key checked with those BN254 precompiles, so they cannot install a post-quantum verifier. The fix is an implementation upgrade: Proxy.upgrade is callable only by the admin slot, the ProxyAdmin, owned by the Delegator, owned by one EOA, which deployed the whole set.

### Checks

- Header facts: this address (the proxy users call) at block 26,590,000; implementation unverified; admin the ProxyAdmin.
- The implementation is not verified; its transact path was read from its bytecode (disassembly) and compared with Railgun's verified implementation 0xd662c4b1. It lacks Railgun's current Action event. The two copies share one metadata hash and differ only in six selectors, the event topics and two linked library addresses.
- Ruled out: a pool with users today: nextLeafIndex is 0, and no Shield or Transact event was ever logged. An address nobody uses is filed like any other.
- Who runs it: not established. Its verified files carry only Railgun's authorship tags from the copied code, and its bytecode names no team.
- A sibling deployment by another EOA with the same layout is 0xa3d296efb79c25d463c9161c8441e31b0e393d8e.

### History

- 2026-12-10: checked by casparschwa (#1048): the payout path and key setters read from the bytecode; the pool is unused; who runs it stays not established. MEDIUM kept (step 3: an implementation upgrade). Confirmed.
- 2026-12-09: created at block 26,505,864 (task #465: deployed after the study's snapshot). Judgment written: a Railgun pool copy behind a proxy that one EOA can upgrade; MEDIUM as the fix is an implementation upgrade.
