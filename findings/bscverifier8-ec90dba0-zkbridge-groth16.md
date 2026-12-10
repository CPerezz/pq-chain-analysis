---
id: bscverifier8-ec90dba0-zkbridge-groth16
format: 2
title: 'zkBridge BSC 8-block verifier trusts a BN254 setup classical computing breaks'
status: confirmed
severity: MEDIUM
justification: 'Fake BSC blocks pass once the setup is broken; the updater''s 3-of-5 Safe can point it at a new verifier'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xec90dba094b6523c0e37bd559d3c7cf91e701310"
  name: "BscVerifier8"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xec90dba094b6523c0e37bd559d3c7cf91e701310#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Deploy a post-quantum BSC block verifier and have the updater owner set it in place of this one.'
evidence_level: source
primitive: bn254
checks:
- id: vk-fixed
  source: '0xec90dba094b6523c0e37bd559d3c7cf91e701310'
  file: contracts/block/bsc/verify/52338000/BscVerifier8.sol
  line: 166
  has: 'function verifyingKey() internal pure returns (VerifyingKey memory vk) {'
  says: the verifying key is fixed in the code
  for:
  - what
  - evidence-1
  - justification
- id: vk-used
  source: '0xec90dba094b6523c0e37bd559d3c7cf91e701310'
  file: contracts/block/bsc/verify/52338000/BscVerifier8.sol
  line: 191
  has: 'VerifyingKey memory vk = verifyingKey();'
  says: verifyProof loads that fixed key
  for:
  - what
  - evidence-1
- id: pair-call
  source: '0xec90dba094b6523c0e37bd559d3c7cf91e701310'
  file: contracts/block/bsc/verify/52338000/BscVerifier8.sol
  line: 217
  has: 'return Pairing.pairing('
  says: verifyProof returns the Groth16 pairing check against that key
  for:
  - what
  - evidence-1
- id: precompile-8
  source: '0xec90dba094b6523c0e37bd559d3c7cf91e701310'
  file: contracts/block/bsc/verify/52338000/BscVerifier8.sol
  line: 134
  has: 'success := staticcall(sub(gas(), 2000), 8, add(input, 0x20), mul(inputSize, 0x20), out, 0x20)'
  says: the pairing runs on the BN254 pairing precompile at address 8
  for:
  - what
  - evidence-2
  - justification
- id: bn254
  bytecode: '0xec90dba094b6523c0e37bd559d3c7cf91e701310'
  has: '30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47'
  says: the code embeds BN254's base field modulus
  for:
  - evidence-2
- id: slot-8
  call: '0x11732663d735db99569bd9fd19dc853fbea48696'
  fn: blockVerifier(uint256)(address)
  args:
  - 8
  is: '0xec90dba094b6523c0e37bd559d3c7cf91e701310'
  says: the BSC block updater uses this contract for 8-block proofs
  for:
  - what
  - evidence-3
  - notes
- id: updater-impl
  storage: '0x11732663d735db99569bd9fd19dc853fbea48696'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000be0b942df3e28cc0373f39be729a6a83f0d7e0c6'
  says: the updater proxy runs BscBlockUpdater 0xbe0b942d
  for:
  - notes
- id: import-open
  source: '0xbe0b942df3e28cc0373f39be729a6a83f0d7e0c6'
  file: contracts/block/bsc/BscBlockUpdaterNo.sol
  line: 84
  has: 'function importBlock(bytes calldata _proof) external {'
  says: anyone may submit BSC blocks with a proof
  for:
  - what
  - evidence-3
- id: import-verify
  source: '0xbe0b942df3e28cc0373f39be729a6a83f0d7e0c6'
  file: contracts/block/bsc/BscBlockUpdaterNo.sol
  line: 99
  has: 'require(circuitVerifier.verifyProof(proofData.a, proofData.b, proofData.c, compressInput), "invalid proof");'
  says: the updater stores the blocks once the selected verifier accepts the proof
  for:
  - what
  - evidence-3
- id: set-verifier
  source: '0xbe0b942df3e28cc0373f39be729a6a83f0d7e0c6'
  file: contracts/block/bsc/BscBlockUpdaterNo.sol
  line: 237
  has: 'function setVerifier(uint256 _blockSize, address _blockVerifier) external onlyOwner {'
  says: the updater's owner can replace this verifier
  for:
  - justification
  - action
- id: updater-owner
  call: '0x11732663d735db99569bd9fd19dc853fbea48696'
  fn: owner()(address)
  is: '0xa926f089e07a9fd7a1a9438b1bb801963807a6d7'
  says: the updater's owner is 0xa926f089
  for:
  - justification
  - notes
- id: owner-safe
  call: '0xa926f089e07a9fd7a1a9438b1bb801963807a6d7'
  fn: getThreshold()(uint256)
  is: 3
  says: that owner is a Safe with threshold 3
  for:
  - justification
  - notes
- id: updater-admin
  storage: '0x11732663d735db99569bd9fd19dc853fbea48696'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000e16d201ca134345601631d327a971a3741646b0d'
  says: the updater proxy has an admin that can upgrade it
  for:
  - justification
  - notes
- id: oracle-bsc
  call: '0x8ddf05f9a5c488b4973897e278b58895bf87cb24'
  fn: blockUpdaters(uint32)(address)
  args:
  - 30102
  is: '0x11732663d735db99569bd9fd19dc853fbea48696'
  says: the zkBridge LayerZero DVN checks BSC packets against this updater
  for:
  - what
  - notes
- id: endpoint-bsc
  call: '0xa8a4547be2ece6dde2dd91b4a5adfe4a043b21c7'
  fn: blockUpdaters(uint16)(address)
  args:
  - 3
  is: '0x11732663d735db99569bd9fd19dc853fbea48696'
  says: the zkBridge V1 endpoint routes BSC (chain id 3) to this updater
  for:
  - notes
- id: last-import
  tx: '0x8a55d35c3f8bb423dc3c37854269ce3893bdfdee594abd244249278f28eea4cf'
  to: '0x11732663d735db99569bd9fd19dc853fbea48696'
  ok: true
  says: an importBlock call to the updater that used this verifier succeeded
  for:
  - notes
- id: oracle-verify-path
  source: '0xdff54e8d2b31a197dc5859739e7177aa31fc3390'
  file: contracts/oracle/ZkBridgeOracleV2.sol
  line: 223
  has: 'blockUpdater.checkBlockConfirmation(_blockHash, _receiptHash);'
  says: the DVN's verification path asks this updater whether the BSC block and its receipt exist
  for:
  - what
  - evidence-3
  - justification
- id: blockverifier-1
  call: '0x11732663d735db99569bd9fd19dc853fbea48696'
  fn: blockVerifier(uint256)(address)
  args:
  - 1
  is: '0xbf9720de605b7c3886bc151976a5140b1ae8a3e0'
  says: the same updater uses the sibling 1-block verifier 0xbf9720de for 1-block proofs
  for:
  - notes

sources:
- who: "casparschwa:T-01a25d98-137a-768d-99b8-bb4cf039a682"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at block 26,588,000 and I re-read them independently: 4,380 bytes, no DELEGATECALL and only three STATICCALLs (precompiles 6, 7, 8), the four 1967/1822/beacon/ZOS slots zero, no upgrade selector, owner() and admin() revert, the BN254 modulus in the code, the four cited source lines, blockVerifier(8) here and blockVerifier(1) at the sibling, the 3-of-5 Safe, the DVN's checkBlockConfirmation call, the endpoint pointer, and the last import."
  claims: "84d794d2385af29c3201ab5383b5e28a7e1e5d5922cf214c988f5376252e5773"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at block 26,588,000 and I re-read them: the four proxy slots zero, no DELEGATECALL and only three STATICCALLs (precompiles 6, 7, 8), no upgrade selector, owner() and admin() reverting, the BN254 modulus in the code, the four cited verifier lines, blockVerifier(8) here and (1) at the sibling, the 3-of-5 Safe, the DVN's checkBlockConfirmation call and the last import."
  claims: "9607b55b12e5a17fcd40e5c07d56723a9e02d68221ce8d78519d7ef0f390f60c"
related: []
---

## What happens

Whoever can break BN254's trusted setup, an attacker with that classical computing, can make this verifier accept a false proof. The BSC block updater takes a proof from anyone and stores the blocks it proves, so fake BSC blocks are imported and their receipts trusted.

## Evidence

- [verifyProof](https://eth.blockscout.com/address/0xec90dba094b6523c0e37bd559d3c7cf91e701310?tab=contract) checks the proof with a pairing against a verifying key fixed in the code.
- [pairing](https://eth.blockscout.com/address/0xec90dba094b6523c0e37bd559d3c7cf91e701310?tab=contract) runs on the BN254 pairing precompile at address 8.
- The BSC updater's [importBlock](https://etherscan.io/address/0xbe0b942df3e28cc0373f39be729a6a83f0d7e0c6#code) is open to anyone and stores blocks once this verifier accepts their proof.

## Reviewer notes

### Mechanism

verifyProof(a,b,c,input) (line 179) range-checks the proof and one public input, builds vk_x with precompiles 6 and 7, and returns Pairing.pairing(-A, B, alfa1, beta2, vk_x, gamma2, C, delta2) (line 217) on precompile 8 (line 134) against verifyingKey() (lines 166-174). Whoever knows the setup trapdoor can prove any input. The BSC updater proxy 0x11732663 (impl BscBlockUpdater 0xbe0b942d) picks its verifier by block count (blockVerifier[blockSize], line 94); blockVerifier(8) is this contract, blockVerifier(1) the sibling 0xbf9720de. importBlock (line 84) is open to anyone and stores each receipt root once the proof verifies (line 99). The LayerZero DVN 0x8ddf05f9 (impl ZkBridgeOracleV2 0xdff54e8d, eid 30102) and the V1 endpoint (impl ZKBridge 0x6eab43ce, chain id 3) both resolve their blockUpdaters entry to this updater, and the DVN's _verify (line 223) asks it checkBlockConfirmation before a packet verifies. The verifier has no admin; the updater's owner is a 3-of-5 Safe (0xa926f089, threshold 3, five owners, Safe 1.3.0) that can set another verifier (setVerifier, line 237), the proxy admin 0xe16d201c can upgrade the updater, and the DVN's setBlockUpdater (line 409) can repoint it: MEDIUM, like the confirmed 1-block sibling.

### Checks

- Code at block 26,588,000: 4,380 bytes, no DELEGATECALL opcode (three STATICCALLs only, precompiles 6, 7 and 8), the four 1967/1822/beacon/ZOS slots zero, no upgrade selector, owner() and admin() revert, the BN254 modulus in the code; 0 ETH and no priced tokens, so a forged proof moves nothing from here but decides what the updater stores and the DVN accepts.
- The four cited BscVerifier8.sol lines and the three BscBlockUpdaterNo.sol lines re-read at the block, as the checks show.
- Use: traces to 26,588,000, the only caller is the updater, 64 verifyProof calls (22,886,003 to 25,498,494, tx 0x8a55d35c last); no importBlock since, but the slot stays set and importBlock stays open, so the path is live.
- Pattern: a pairing check of a Groth16 proof against its setup (not a setup-free discrete-log check, not a BLS signature).
- Ruled out: a signature fallback, this is a proof system with no ERC-1271 path; another root issue for this address, the 1-block sibling and the DVN card are different contracts.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-10: judgment written for issue #708; proposed MEDIUM.
- 2026-12-10: confirmed; project left empty because no verified source line and no call names the team, the product is zkBridge's.
- 2026-12-10: the circuit's own checks (validator signatures among them) do not change this finding: a trapdoor forges a proof the verifier accepts whatever the circuit tests.
