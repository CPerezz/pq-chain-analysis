---
id: tokenmining-955bed06-sp1-proof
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
  address: "0x955bed06ef4f8e5d212e787cb013c1792140370c"
  name: "TokenMining"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x955bed06ef4f8e5d212e787cb013c1792140370c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdc5d0503b5dc246cdd8d50e7418f44b1f5dd00a5"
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
  call: '0x955bed06ef4f8e5d212e787cb013c1792140370c'
  fn: proofRequired()(bool)
  is: false
  says: proof enforcement is not enabled
  for: [what, notes]
- id: shadow-verifier-change
  source: '0x955bed06ef4f8e5d212e787cb013c1792140370c'
  file: TokenMining.sol
  lines: [869, 887]
  has: _pushEpoch(newVerifier, newVkey, guestSourceHash, uint64(block.timestamp));
  says: the super-admin changes the verifier immediately while proofs are optional
  for: [what, action, notes]
- id: proofless-roots
  source: '0x955bed06ef4f8e5d212e787cb013c1792140370c'
  file: TokenMining.sol
  lines: [1099, 1102]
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
- id: verifier
  call: '0x955bed06ef4f8e5d212e787cb013c1792140370c'
  fn: verifier()(address)
  is: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  says: the stored verifier is SP1's v6.1.0 Groth16 verifier
  for: [what, evidence-2]
- id: verify-1046
  source: '0x955bed06ef4f8e5d212e787cb013c1792140370c'
  file: TokenMining.sol
  line: 1046
  has: IZkVerifier(v).verifyProof(k, publicValues, proofBytes);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: selector
  bytecode: '0x955bed06ef4f8e5d212e787cb013c1792140370c'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: epoch
  source: '0x955bed06ef4f8e5d212e787cb013c1792140370c'
  file: TokenMining.sol
  lines: [913, 921]
  has: if (pendingVkeyEta == 0 || block.timestamp < pendingVkeyEta) return;
  says: a scheduled verifier change applies after its delay
  for: [what, notes]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: reward-token
  call: '0x955bed06ef4f8e5d212e787cb013c1792140370c'
  fn: token()(address)
  is: '0x240dbb78818592e5b13179b75354f798719eff70'
  says: the contract pays its mining reward in this token
  for: [notes]
- id: reward-balance
  call: '0x240dbb78818592e5b13179b75354f798719eff70'
  fn: balanceOf(address)(uint256)
  args: ['0x955bed06ef4f8e5d212e787cb013c1792140370c']
  is: '20760989010989011378571445'
  says: BTCu held by the contract, in raw token units; not in tools/tokens.json, so it prices as $0
  for: [notes]
- id: roots-admin-only
  source: '0x955bed06ef4f8e5d212e787cb013c1792140370c'
  file: TokenMining.sol
  lines: [987, 994]
  has: ') external onlyAdmin {'
  says: only the admin submits a root with a proof
  for: [what, justification, notes]
- id: attach-anyone
  source: '0x955bed06ef4f8e5d212e787cb013c1792140370c'
  file: TokenMining.sol
  lines: [1006, 1012]
  has: ') external {'
  says: anyone may attach a proof to a root the admin already posted, which changes no root
  for: [justification, notes]
- id: payout
  source: '0x955bed06ef4f8e5d212e787cb013c1792140370c'
  file: TokenMining.sol
  line: 1216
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
  claims: "ff52d0302697a8e5592ee1dd90c4d145212d2d986f90333c6f0d8052d8b75da0"
- who: "skylenet:T-01a25b7d-4c67-75ec-b1c1-ed04ce5b3a90, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: every check re-ran ok at block 26588000: proofRequired()=false, verifier()=SP1 v6.1.0 Groth16 on BN254, root submission admin-only, claims pay from the contract's own balance"
  claims: "172caf7acc88803f88f19497061d260932a312e18d6ce63e1d715da3edca2fd3"
related: []
---

## What happens

TokenMining pays mining rewards in BTCu from its own balance, on Merkle roots only its admin posts. An SP1 proof checked by a Groth16 verifier on BN254, which a quantum computer could forge, can back each root, but proofs are optional today and the admin needs none.

## Evidence

- [TokenMining](https://etherscan.io/address/0x955bed06ef4f8e5d212e787cb013c1792140370c#code) calls SP1's verifyProof (verified source).
- Its verifier is SP1's [v6.1.0 Groth16 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) over BN254.

## Reviewer notes

### Mechanism

Roots enter only through the admin: submitMerkleRoot without a proof while proofRequired is false (1099-1102), or submitMerkleRootWithProof (987-994), which binds the block, root, claim data and evidence into the public values and calls verifyProof (1046). Anyone may attach a proof to an admin's root later (1006-1012); that changes no root, and claims pay BTCu from the contract's balance against the root (1216) whether or not a proof is attached. So a forged proof lets no one but the admin move rewards, and the admin can already post roots without one. While proofs are optional the super-admin replaces the verifier at once (869-887); once they are required a change waits 14 days. One known operator can fix it (LOW).

### Checks

- eth_getCode at block 26,588,000: 22,885 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- admin() at block 26,588,000: 0xdc5d0503b5dc246cdd8d50e7418f44b1f5dd00a5
- Sourcify/Blockscout for 0x955bed06ef4f8e5d212e787cb013c1792140370c: verified, name TokenMining
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Value: the contract pays rewards from its own BTCu balance (reward-token, reward-balance, payout); BTCu is unpriced in tools/tokens.json, so usd stays 0.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: basis set to escrow (was held): the contract's ~20.76M BTCu is unpriced by tools/tokens.json, so usd stays 0.
- 2026-12-09: proofRequired() is false at the block; the claims that every root needs a proof and that the verifier changes only after a delay were corrected.
- 2026-12-09: basis set to held (was escrow), on the lead's ruling on #455: rewards are paid by token.transfer from this contract's own balance, which is what is held here.
- 2026-12-09: rated LOW (steps 1 and 2): only the admin posts roots, so a forged proof gives an outsider nothing, and the super-admin can switch the verifier.
