---
id: contract-a3d296ef-groth16-unshield
format: 2
title: A Railgun shielded-pool copy would pay out on quantum-forgeable proofs
status: candidate
severity: MEDIUM
justification: A forged proof could take what users shield here; the deployer's key can upgrade the proof check.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa3d296efb79c25d463c9161c8441e31b0e393d8e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa3d296efb79c25d463c9161c8441e31b0e393d8e#code
  proxy_of: "0xf39686e5146f41c5303dd73a17b8e8eb90f10acb"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x08a449d9ac6ab28e953af395b17061283bf6b473"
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
  bytecode: '0xf39686e5146f41c5303dd73a17b8e8eb90f10acb'
  has: 6103008560086107d05a03fa
  says: 'the implementation makes a 768-byte staticcall to the BN254 pairing precompile (address 8), as Railgun''s Snark library does'
  for:
  - what
  - evidence-1
  - justification
- id: transact
  selector: '0xf39686e5146f41c5303dd73a17b8e8eb90f10acb'
  fn: transact((((uint256,uint256),(uint256[2],uint256[2]),(uint256,uint256)),bytes32,bytes32[],bytes32[],(uint16,uint72,uint8,uint64,address,bytes32,(bytes32[4],bytes32,bytes32,bytes,bytes)[]),(bytes32,(uint8,address,uint256),uint120))[])
  says: 'the implementation has Railgun''s transact entry point'
  for:
  - what
  - evidence-1
- id: shield
  selector: '0xf39686e5146f41c5303dd73a17b8e8eb90f10acb'
  fn: shield(((bytes32,(uint8,address,uint256),uint120),(bytes32[3],bytes32))[])
  says: 'the implementation has Railgun''s shield entry point, through which users deposit tokens'
  for:
  - what
  - whose
- id: tokenout
  selector: '0xf39686e5146f41c5303dd73a17b8e8eb90f10acb'
  fn: transfer(address,uint256)
  says: 'the implementation''s code holds the ERC-20 transfer selector, which an unshield uses to pay tokens out'
  for:
  - what
- id: vkset
  call: '0xa3d296efb79c25d463c9161c8441e31b0e393d8e'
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
  call: '0xa3d296efb79c25d463c9161c8441e31b0e393d8e'
  fn: 'nextLeafIndex()(uint256)'
  is: '0'
  says: 'no commitment has been inserted yet: nobody has shielded into this pool'
  for:
  - evidence-2
  - notes
- id: paused
  storage: '0xa3d296efb79c25d463c9161c8441e31b0e393d8e'
  slot: '0x8dea8703c3cf94703383ce38a9c894669dccd4ca8e65ddb43267aa0248711450'
  is: '0x0'
  says: 'the proxy''s paused flag (keccak256(''eip1967.proxy.paused'') - 1) is false'
  for:
  - evidence-2
  - what
- id: pupgrade
  source: '0xa3d296efb79c25d463c9161c8441e31b0e393d8e'
  file: contracts/proxy/Proxy.sol
  line: 140
  has: 'function upgrade(address _newImplementation) external onlyOwner {'
  says: 'only the address in the proxy''s admin slot can upgrade it'
  for:
  - action
  - evidence-3
  - justification
- id: pa
  source: '0x08a449d9ac6ab28e953af395b17061283bf6b473'
  file: contracts/proxy/ProxyAdmin.sol
  line: 40
  has: 'function upgrade(PausableUpgradableProxy _proxy, address _newImplementation) external onlyOwner {'
  says: 'the ProxyAdmin''s owner can upgrade the proxy'
  for:
  - action
  - evidence-3
  - justification
- id: paowner
  call: '0x08a449d9ac6ab28e953af395b17061283bf6b473'
  fn: 'owner()(address)'
  is: '0xb34391f118537ee62d8b41a9f4ac428cc50129f2'
  says: 'the ProxyAdmin''s owner is Railgun''s Delegator contract deployed with this pool'
  for:
  - evidence-3
- id: delowner
  call: '0xb34391f118537ee62d8b41a9f4ac428cc50129f2'
  fn: 'owner()(address)'
  is: '0xdb395b198677c55355874c18b4215753c5f5de37'
  says: 'the Delegator''s owner is the account that deployed this pool'
  for:
  - evidence-3
  - justification
- id: eoa
  code: '0xdb395b198677c55355874c18b4215753c5f5de37'
  is: empty
  says: 'that owner has no code: one ECDSA key controls the upgrade'
  for:
  - evidence-3
  - justification
- id: delexec
  source: '0xb34391f118537ee62d8b41a9f4ac428cc50129f2'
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
reviews: []
related: []
---

## What happens

This address runs a copy of Railgun's shielded pool: users shield tokens into it and a transfer or unshield is accepted when a Groth16 proof over BN254 verifies. With the setup's secret, which a quantum computer could recover, a forged proof could unshield others' deposits. It holds none yet.

## Evidence

- [The implementation](https://etherscan.io/address/0xf39686e5146f41c5303dd73a17b8e8eb90f10acb#code) has Railgun's shield and transact functions and checks each proof with the BN254 pairing precompile.
- [The pool](https://etherscan.io/address/0xa3d296efb79c25d463c9161c8441e31b0e393d8e) is not paused and holds no deposits yet.
- [The proxy's](https://etherscan.io/address/0xa3d296efb79c25d463c9161c8441e31b0e393d8e#code) admin is a ProxyAdmin owned by a Delegator, which one externally owned account owns.

## Reviewer notes

### Mechanism

PausableUpgradableProxy 0xa3d296efb79c25d463c9161c8441e31b0e393d8e (verified, Railgun's Proxy.sol) delegates to the unverified implementation 0xf39686e5146f41c5303dd73a17b8e8eb90f10acb, whose selectors are Railgun's RailgunSmartWallet (shield, transact, validateTransaction, verify, getVerificationKey, setVerificationKey, treasury, fees, blocklist). Its pairing call is byte-for-byte the one in Railgun's Snark.sol (staticcall to precompile 8 with a 768-byte input, sub(gas(), 2000)). The verifying key for 1 nullifier and 2 commitments is set, with the same alpha1.x prefix as Railgun's live pool. In Railgun's code, transact validates each transaction's SNARK and pays an unshield with an ERC-20 transfer to the note's address; with the trapdoor a forged proof spends notes it does not own. The fix is an implementation upgrade: Proxy.upgrade is callable only by the admin slot, the ProxyAdmin 0x08a449d9ac6ab28e953af395b17061283bf6b473, owned by the Delegator 0xb34391f118537ee62d8b41a9f4ac428cc50129f2, owned by the EOA 0xdb395b198677c55355874c18b4215753c5f5de37, which deployed the whole set. setVerificationKey only swaps one BN254 key for another, which fixes nothing.

### Checks

- Header facts: this address (the proxy users call) at block 26,590,000; implementation unverified; admin the ProxyAdmin.
- The implementation's code differs from Railgun's verified implementation 0xd662c4b1 (other metadata and constants), so its behaviour is inferred from its selectors and its pairing code, not read from source.
- Ruled out: a pool with users today: nextLeafIndex is 0 and no token was ever transferred to it.
- A sibling deployment by another EOA with the same layout is 0xf98c9a515381e568c131484f9620b916accb8634.

### Questions

- Who runs this deployment and whether it will be used was not established.
- That the implementation's transact pays unshields as Railgun's does is inferred from its selectors, not read from verified source.

### History

- 2026-12-09: created at block 26,505,819 (task #465: deployed after the study's snapshot). Judgment written: a Railgun pool copy behind a proxy that one EOA can upgrade; MEDIUM as the fix is an implementation upgrade.
