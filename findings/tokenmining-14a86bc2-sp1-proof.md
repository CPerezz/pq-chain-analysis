---
id: tokenmining-14a86bc2-sp1-proof
format: 2
title: TokenMining accepts mining roots on SP1 proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: 'A forged proof helps only the admin, who alone posts reward roots and needs no proof for them today.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x14a86bc2e7a98855f60d5d36730365296161137b"
  name: "TokenMining"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x14a86bc2e7a98855f60d5d36730365296161137b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x004801097c4eeadda41d710c390bb97448220d81"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Before requiring proofs, switch the verifier to a post-quantum proof system with proposeVerifierAndVkey.'
evidence_level: source
checks:
- id: proof-optional
  call: '0x14a86bc2e7a98855f60d5d36730365296161137b'
  fn: proofRequired()(bool)
  is: false
  says: proof enforcement is not enabled
  for: [what, notes]
- id: shadow-verifier-change
  source: '0x14a86bc2e7a98855f60d5d36730365296161137b'
  file: TokenMining.sol
  lines: [888, 906]
  has: _pushEpoch(newVerifier, newVkey, guestSourceHash, uint64(block.timestamp));
  says: the super-admin changes the verifier immediately while proofs are optional
  for: [what, action, notes]
- id: proofless-roots
  source: '0x14a86bc2e7a98855f60d5d36730365296161137b'
  file: TokenMining.sol
  lines: [1169, 1172]
  has: function submitMerkleRoot(uint256 blockNum, bytes32 root) external onlyAdmin {
  says: the admin can submit roots without proofs while proof enforcement is disabled
  for: [what, justification, notes]
- id: groth16-verification
  source: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  file: SP1VerifierGroth16.sol
  line: 80
  has: this.verifyProof(proof, inputs);
  says: the v6.1.0 verifier checks the Groth16 proof against the public inputs
  for: [what, evidence-2, notes]
- id: verify-1075
  source: '0x14a86bc2e7a98855f60d5d36730365296161137b'
  file: TokenMining.sol
  line: 1075
  has: IZkVerifier(v).verifyProof(k, publicValues, proofBytes);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: selector
  bytecode: '0x14a86bc2e7a98855f60d5d36730365296161137b'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: verifier
  call: '0x14a86bc2e7a98855f60d5d36730365296161137b'
  fn: verifier()(address)
  is: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  says: the stored verifier is SP1's v6.1.0 Groth16 verifier
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: reward-token
  call: '0x14a86bc2e7a98855f60d5d36730365296161137b'
  fn: token()(address)
  is: '0xc68ba7c2bf5c562d16065bc5150aa6564292d47b'
  says: the contract pays its mining reward in this token
  for: [notes]
- id: reward-balance
  call: '0xc68ba7c2bf5c562d16065bc5150aa6564292d47b'
  fn: balanceOf(address)(uint256)
  args: ['0x14a86bc2e7a98855f60d5d36730365296161137b']
  is: '20862501824551160872865276'
  says: COINU held by the contract, in raw token units; not in tools/tokens.json, so it prices as $0
  for: [notes]
- id: roots-admin-only
  source: '0x14a86bc2e7a98855f60d5d36730365296161137b'
  file: TokenMining.sol
  lines: [1009, 1017]
  has: ') external onlyAdmin {'
  says: only the admin submits a root with a proof
  for: [what, justification, notes]
- id: attach-anyone
  source: '0x14a86bc2e7a98855f60d5d36730365296161137b'
  file: TokenMining.sol
  lines: [1033, 1040]
  has: ') external {'
  says: anyone may attach a proof to a root the admin already posted, which changes no root
  for: [justification, notes]
- id: payout
  source: '0x14a86bc2e7a98855f60d5d36730365296161137b'
  file: TokenMining.sol
  line: 1286
  has: 'if (!token.transfer(to, amount)) revert TransferFailed();'
  says: claims are paid from the contract's own token balance
  for: [whose, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: reward-token/reward-balance: rewards are paid by token.transfer from the contract's own balance (TokenMining.sol); its COINU/BTCu is unpriced, so escrow 0 USD"
  claims: "1b27b748054dee32ac41de58b3b57d91cfa2a943d3dd6ae31f6c3d9eab287371"
- who: "skylenet:T-01a25b7d-4c67-75ec-b1c1-ed04ce5b3a90, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: proofRequired() false at the block; roots enter only via admin, with or without proof; verifier() is SP1 v6.1.0 Groth16 on BN254; claims pay from own balance \u2014 all claims settled"
  claims: "c96b493ea71a2525962689f518dfbb576ef7893e9bdf1b2f798689c249364ace"
related: []
---

## What happens

TokenMining pays mining rewards in COINU from its own balance, on Merkle roots only its admin posts. An SP1 proof checked by a Groth16 verifier on BN254, which a quantum computer could forge, can back each root, but proofs are optional today and the admin needs none.

## Evidence

- [TokenMining](https://etherscan.io/address/0x14a86bc2e7a98855f60d5d36730365296161137b#code) calls SP1's verifyProof (verified source).
- Its verifier is SP1's [v6.1.0 Groth16 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) over BN254.

## Reviewer notes

### Mechanism

Roots enter only through the admin: submitMerkleRoot without a proof while proofRequired is false (1169-1172), or submitMerkleRootWithProof (1009-1017), which binds the block, root, claim data and evidence into the public values and calls verifyProof (1075). Anyone may attach a proof to an admin's root later (1033-1040); that changes no root, and claims pay COINU from the contract's balance against the root (1286) whether or not a proof is attached. So a forged proof lets no one but the admin move rewards, and the admin can already post roots without one. While proofs are optional the super-admin replaces the verifier at once (888-906); once they are required a change waits 14 days. One known operator can fix it (LOW).

### Checks

- eth_getCode at block 26,588,000: 23,678 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,588,000: 0x004801097c4eeadda41d710c390bb97448220d81
- Sourcify/Blockscout for 0x14a86bc2e7a98855f60d5d36730365296161137b: verified, name TokenMining
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Value: the contract pays rewards from its own COINU balance (reward-token, reward-balance, payout); COINU is unpriced in tools/tokens.json, so usd stays 0.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: basis set to escrow (was held): the contract's ~20.86M COINU is unpriced by tools/tokens.json, so usd stays 0.
- 2026-12-09: proofRequired() is false at the block; the claims that every root needs a proof and that the verifier changes only after a delay were corrected.
- 2026-12-09: basis set to held (was escrow), on the lead's ruling on #455: rewards are paid by token.transfer from this contract's own balance, which is what is held here.
- 2026-12-09: rated LOW (steps 1 and 2): only the admin posts roots, so a forged proof gives an outsider nothing, and the super-admin can switch the verifier.
