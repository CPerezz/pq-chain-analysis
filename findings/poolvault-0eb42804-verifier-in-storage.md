---
id: poolvault-0eb42804-verifier-in-storage
format: 2
title: 'This privacy pool vault releases deposits on quantum-forgeable proofs'
status: confirmed
severity: MEDIUM
justification: 'Groth16 on BN254 gates every payout, so a forged proof releases deposits; the 2-of-4 Safe can replace the verifiers.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x0eb42804bf897662af851370eaeadcdbec1b97ed"
  name: "PoolVault"
  project: 0xbow
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0eb42804bf897662af851370eaeadcdbec1b97ed#code
  proxy_of: "0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd563affc5cca233514426e725c2d0b12c516a3e6"
value:
  usd: 106
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Upgrade the vault to a post-quantum proof system and replace the BN254 Groth16 verifiers.'
evidence_level: source
checks:
- id: 'ragequit-getter'
  call: '0x0eb42804bf897662af851370eaeadcdbec1b97ed'
  fn: 'ragequitVerifier()(address)'
  is: '0x5a06582115953e2cabed8e6a0eeae35ba430118f'
  says: 'the vault keeps its ragequit verifier''s address in storage'
  for:
  - what
  - evidence-1
- id: 'ragequit-verify'
  source: '0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7'
  file: 'src/contracts/PoolVault.sol'
  line: 216
  has: '$.ragequitVerifier.verifyProof({_pA: _proof.pA, _pB: _proof.pB, _pC: _proof.pC, _pubSignals: _proof.pubSignals}),'
  says: 'ragequit pays out once the stored verifier accepts the proof'
  for:
  - what
  - evidence-1
  - justification
- id: 'payout'
  source: '0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7'
  file: 'src/contracts/PoolVault.sol'
  line: 234
  has: '_transferAsset(_asset, _value);'
  says: 'ragequit then transfers the asset'
  for:
  - what
- id: 'setter'
  source: '0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7'
  file: 'src/contracts/PoolVault.sol'
  line: 273
  has: 'function setRagequitVerifier(RagequitGroth16Verifier _ragequitVerifier) external checkAccess(UPGRADER_ROLE) {'
  says: 'the upgrader role replaces the verifier, and the setter accepts only a Groth16 verifier'
  for:
  - justification
  - notes
  - action
- id: 'transact-verifier'
  source: '0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7'
  file: 'src/abstracts/TransactVerifierRouter.sol'
  line: 94
  has: 'bytes memory _calldata = abi.encodePacked(_verifier.selector, _proof.pA, _proof.pB, _proof.pC);'
  says: 'transact verifiers are called with a Groth16 proof layout as well'
  for:
  - what
  - notes
  - action
- id: 'bn254-ragequit'
  bytecode: '0x5a06582115953e2cabed8e6a0eeae35ba430118f'
  has: '30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47'
  says: 'the ragequit verifier''s code embeds BN254''s base field modulus'
  for:
  - what
  - evidence-2
- id: 'bn254-transact'
  bytecode: '0x21347145497569b34efab7d73952208866520042'
  has: '30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47'
  says: 'the transact verifier''s code embeds BN254''s base field modulus'
  for:
  - what
  - notes
- id: 'upgrader-safe'
  call: '0x40a6bc296d87f71ab31ca3bfb50513441fbd5160'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3', '0xd563affc5cca233514426e725c2d0b12c516a3e6']
  is: true
  says: 'the vault''s access router gives UPGRADER_ROLE to the Safe that holds the admin slot'
  for:
  - admin
  - justification
  - action
- id: 'upgrader-moved'
  call: '0x40a6bc296d87f71ab31ca3bfb50513441fbd5160'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3', '0x12dbd6335d7f529f8922420ba9c15c9e7a324c92']
  is: false
  says: 'the deployer that first held UPGRADER_ROLE no longer does'
  for:
  - admin
  - notes
- id: 'safe-threshold'
  call: '0xd563affc5cca233514426e725c2d0b12c516a3e6'
  fn: 'getThreshold()(uint256)'
  is: 2
  says: 'two signers must act to run an upgrade'
  for:
  - justification
  - notes
- id: 'safe-owners'
  call: '0xd563affc5cca233514426e725c2d0b12c516a3e6'
  fn: 'getOwners()(address[])'
  is:
  - '0x12dbd6335d7f529f8922420ba9c15c9e7a324c92'
  - '0x652e36f8ea937c19417380dcdb48d6e4375d13da'
  - '0x98addcc75931795eb66c52ca954541c18535e3c0'
  - '0xe8a2cc5c2349615d947b9d9fe5d7f144730caf77'
  says: 'the Safe has four owners'
  for:
  - justification
  - notes
- id: 'upgrade-guard'
  source: '0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7'
  file: 'src/contracts/PoolVault.sol'
  line: 410
  has: 'function _authorizeUpgrade(address) internal override checkAccess(UPGRADER_ROLE) {}'
  says: 'an implementation upgrade is allowed only to UPGRADER_ROLE'
  for:
  - justification
  - action
- id: 'team'
  ref: 'https://github.com/0xbow-io/privacy-pools-v2-monorepo/blob/61fac03acd1fc306164ddc234f7fac4147d04493/packages/contracts/src/contracts/PoolVault.sol'
  says: 'the team 0xbow publishes the PoolVault contract for Privacy Pools V2 at this revision'
  for:
  - project
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b01a-70da-93c6-bf0cbb4c2557, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned checks identify the BN254 ragequit verifier; PoolVault.sol:206-234 verifies attacker-chosen public signals and pays the caller via lines 401-406, establishing pooled-funds exposure."
  claims: "61f503d29e6ed663e8cddf65ba76e18ddda830523b31e8233573ff80f730b2f2"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Ragequit verifies a stored BN254 Groth16 proof (PoolVault.sol:216) then transfers (234); hasRole shows the 2-of-4 Safe holds UPGRADER_ROLE, so a fix is a contract upgrade."
  claims: "6a7bcf1fa47a3a9c6929134903a1c89ec728b8e8a971bf2459bc68c04308d417"
related: []
---

## What happens

This vault holds a privacy pool's deposits and releases them on Groth16 proofs, checked by verifiers whose addresses it keeps in storage: a router for transfers and withdrawals, and one verifier for ragequit. Groth16 runs on BN254, so a quantum computer can forge a withdrawal of every deposit.

## Evidence

- [ragequit](https://etherscan.io/address/0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7#code) transfers the asset once the stored ragequit verifier accepts the proof.
- The stored [ragequit verifier](https://etherscan.io/address/0x5a06582115953e2cabed8e6a0eeae35ba430118f#code) is a Groth16 verifier whose code embeds BN254's field modulus.

## Reviewer notes

### Mechanism

transact (PoolVault.sol line 137) checks its proof through the TransactVerifierRouter, which reads the verifier for the circuit's shape from a storage mapping (TransactVerifierRouter.sol line 77 onwards) and then pays withdrawals (_transferAsset, line 186); ragequit (line 206) checks the stored ragequitVerifier (line 216) and transfers (line 234). setVerifier, setRagequitVerifier, setDepositVerifier, setAspRegistry, setKeystore and setMaxStateTreeSize (lines 257-292) and _authorizeUpgrade (line 410) all check UPGRADER_ROLE through the immutable ACCESS_ROUTER (Permissioned.sol: ACCESS_ROUTER.hasRole(_role, msg.sender)). Both the ragequit setter and the transact router's calldata fix the Groth16 proof layout (pA, pB, pC), so a post-quantum scheme needs a new implementation, which an upgrade puts behind the proxy.

### Checks

- eth_getCode at block 26,588,000: 141 bytes
- EIP-1967 implementation slot at block 26,588,000: 0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7
- EIP-1967 admin slot empty; the implementation has an upgrade function guarded by UPGRADER_ROLE; owner() at block 26,588,000: no answer
- ACCESS_ROUTER() at block 26,588,000: 0x40a6bc296d87f71ab31ca3bfb50513441fbd5160, an AccessControl with no role enumeration
- RoleGranted logs of the router from its deployment at block 25,884,228 to the pinned block: DEFAULT_ADMIN_ROLE and UPGRADER_ROLE granted to the deployer 0x12dbd6335d7f529f8922420ba9c15c9e7a324c92 at deployment, then granted to 0xd563affc5cca233514426e725c2d0b12c516a3e6 at block 26,248,732-733, and revoked from the deployer at block 26,248,847
- the Safe 0xd563affc5cca233514426e725c2d0b12c516a3e6: v1.4.1, threshold 2, four owners
- Sourcify/Blockscout for 0x0eb42804bf897662af851370eaeadcdbec1b97ed: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0x5f89cd5c3610c2ad870b1b33126d209fecdb69c7: verified, name PoolVault
- value at block 26,588,000: 0.07 ETH + 1 priced token = $106
- Found from XATU traces: the proxy's implementation calls the transact verifier 0x21347145 in 1,003 transactions from block 25,890,000.
- The setter (line 273) takes a concrete RagequitGroth16Verifier and the router packs a verifier selector with pA/pB/pC: no stored address can switch the scheme away from Groth16, so the fix is an implementation upgrade, which the 2-of-4 Safe can run through _authorizeUpgrade.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #309.
- 2026-12-09: LOW to CRITICAL under rubric step 4, as directed by the lead on #452: upgrade authority is not established. Remains a candidate pending that fact and a supported remedy.
- 2026-12-09: upgrade authority established: the router's role logs and hasRole show UPGRADER_ROLE moved to the 2-of-4 Safe 0xd563affc5cca233514426e725c2d0b12c516a3e6. CRITICAL to MEDIUM under rubric steps 2-3: a fix can be counted on, and it is a contract upgrade run by several parties.
