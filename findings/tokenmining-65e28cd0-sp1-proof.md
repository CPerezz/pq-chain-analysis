---
id: tokenmining-65e28cd0-sp1-proof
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
  address: "0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c"
  name: "TokenMining"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c#code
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
  call: '0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c'
  fn: proofRequired()(bool)
  is: false
  says: proof enforcement is not enabled
  for: [what, notes]
- id: shadow-verifier-change
  source: '0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c'
  file: TokenMining.sol
  lines: [886, 906]
  has: _pushEpoch(newVerifier, newVkey, guestSourceHash, uint64(block.timestamp));
  says: the verifier changes immediately while proofs are optional
  for: [what, action, notes]
- id: verifier-superadmin
  source: '0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c'
  file: TokenMining.sol
  lines: [886, 891]
  has: ') external onlySuperAdmin {'
  says: only the super-admin proposes a new verifier
  for: [what, action, notes]
- id: vkey-timelock
  source: '0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c'
  file: TokenMining.sol
  line: 388
  has: 'uint256 public constant VKEY_TIMELOCK = 14 days;'
  says: once proofs are required a verifier change waits 14 days
  for: [notes]
- id: proofless-roots
  source: '0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c'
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
  source: '0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c'
  file: TokenMining.sol
  line: 1075
  has: IZkVerifier(v).verifyProof(k, publicValues, proofBytes);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: selector
  bytecode: '0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: verifier
  call: '0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c'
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
  call: '0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c'
  fn: token()(address)
  is: '0x1a4fab4a67ab03d84f78cd365a734790535c6c1e'
  says: the contract pays its mining reward in this token
  for: [notes]
- id: reward-balance
  call: '0x1a4fab4a67ab03d84f78cd365a734790535c6c1e'
  fn: balanceOf(address)(uint256)
  args: ['0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c']
  is: '20815038878736309128127090'
  says: COINU held by the contract, in raw token units; not in tools/tokens.json, so it prices as $0
  for: [notes]
- id: roots-admin-only
  source: '0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c'
  file: TokenMining.sol
  lines: [1009, 1017]
  has: ') external onlyAdmin {'
  says: only the admin submits a root with a proof
  for: [what, justification, notes]
- id: attach-anyone
  source: '0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c'
  file: TokenMining.sol
  lines: [1033, 1040]
  has: ') external {'
  says: anyone may attach a proof to a root the admin already posted, which changes no root
  for: [justification, notes]
- id: payout
  source: '0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c'
  file: TokenMining.sol
  line: 1286
  has: 'if (!token.transfer(to, amount)) revert TransferFailed();'
  says: claims are paid from the contract's own token balance
  for: [whose, notes]
- id: admin-is
  call: '0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c'
  fn: admin()(address)
  is: '0x004801097c4eeadda41d710c390bb97448220d81'
  says: the admin, the only account that posts roots
  for: [notes]
- id: admin-eoa
  code: '0x004801097c4eeadda41d710c390bb97448220d81'
  is: empty
  says: the admin is an account with no code, one key
  for: [notes]
- id: superadmin-is
  call: '0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c'
  fn: superAdmin()(address)
  is: '0x61e073ea6df9130e5cc92b3833f0ee3d1f59c0ec'
  says: the super-admin, the only account that proposes a verifier
  for: [notes]
- id: superadmin-eoa
  code: '0x61e073ea6df9130e5cc92b3833f0ee3d1f59c0ec'
  is: empty
  says: the super-admin is an account with no code, one key
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a1f881, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source confirms verifyProof (1075) to a BN254 Groth16 verifier, proofRequired false, admin-only roots (1009, 1169), super-admin immediate verifier change (886-906); LOW fits and no duplicate is filed."
  claims: "a5f71f108e3ad38154cc197d1ea828bf1011df991de1ca693d93041f5368801c"
related: []
---

## What happens

TokenMining pays mining rewards in COINU from its own balance, on Merkle roots only its admin posts. An SP1 proof checked by a Groth16 verifier on BN254, which a quantum computer could forge, can back each root, but proofs are optional today and the admin needs none.

## Evidence

- [TokenMining](https://etherscan.io/address/0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c#code) calls SP1's verifyProof (verified source).
- Its verifier is SP1's [v6.1.0 Groth16 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) over BN254.

## Reviewer notes

### Mechanism

Roots enter only through the admin: submitMerkleRoot without a proof while proofRequired is false (1169-1172), or submitMerkleRootWithProof (1009-1017), which binds the block, root, claim data and evidence into the public values and calls verifyProof (1075). Anyone may attach a proof to an admin's root later (1033-1040); that changes no root, and claims pay COINU from the contract's balance against the root (1286) whether or not a proof is attached. So a forged proof lets no one but the admin move rewards, and the admin can already post roots without one. While proofs are optional the super-admin replaces the verifier at once (886-906); once they are required a change waits 14 days (388). One known operator can fix it (LOW). This is a separate deployment of the code behind tokenmining-14a86bc2-sp1-proof, with the same admin and super-admin and its own COINU token and balance.

### Checks

- eth_getCode at block 26,588,000: 23,678 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,588,000: 0x004801097c4eeadda41d710c390bb97448220d81
- Sourcify/Blockscout for 0x65e28cd031a63dfeb4acd9f921938afb6fabfc2c: verified, name TokenMining
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Value: the contract pays rewards from its own COINU balance (reward-token, reward-balance, payout); COINU is unpriced in tools/tokens.json, so usd stays 0.
- admin() and superAdmin() (0x61e073ea6df9130e5cc92b3833f0ee3d1f59c0ec) read on the node at the block are the same two accounts, both without code, as in tokenmining-14a86bc2-sp1-proof.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read in full by CPerezz:01a1f881 for #668, from the verified source and the node. Rated LOW (steps 1 and 2) as its five siblings are: only the admin posts roots, so a forged proof gives an outsider nothing, and the super-admin can switch the verifier. Basis held on the lead's ruling on #455.
