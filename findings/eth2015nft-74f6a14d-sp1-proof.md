---
id: eth2015nft-74f6a14d-sp1-proof
format: 2
title: ETH2015NFT mints on SP1 work proofs a quantum computer could forge
status: confirmed
severity: LOW
justification: 'A forged proof mints or levels cards without work; the proof-free path stays open and the owner can close the SP1 one.'
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x74f6a14d8ed1bfd77c116518d216f3989e1c01eb"
  name: "ETH2015NFT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x74f6a14d8ed1bfd77c116518d216f3989e1c01eb#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x22e6fed9a9b8faabb8429afa85d02cfea63b5c04"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Close the SP1 path with disableZK before a quantum threat; mint and levelUp with Ethash pages keep working.'
evidence_level: source
checks:
- id: zk-enabled
  call: '0x74f6a14d8ed1bfd77c116518d216f3989e1c01eb'
  fn: zkDisabled()(bool)
  is: false
  says: the owner has not disabled the proof path
  for: [what, notes]
- id: groth16-verification
  source: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  file: SP1VerifierGroth16.sol
  line: 80
  has: this.verifyProof(proof, inputs);
  says: the v6.1.0 verifier checks the Groth16 proof against the public inputs
  for: [what, evidence-2, notes]
- id: gateway-routing
  source: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  file: SP1VerifierGateway.sol
  line: 33
  has: ISP1Verifier(route.verifier).verifyProof(programVKey, publicValues, proofBytes);
  says: the gateway enforces the verifier selected by the proof prefix
  for: [what, evidence-2]
- id: verify-252
  source: '0x74f6a14d8ed1bfd77c116518d216f3989e1c01eb'
  file: ETH2015NFT.sol
  line: 252
  has: zkVerifier.verifyProof(zkProgramVKey, publicValues, proof);
  says: the contract checks an SP1 proof with verifyProof
  for: [what, evidence-1]
- id: gateway-in-code
  bytecode: '0x74f6a14d8ed1bfd77c116518d216f3989e1c01eb'
  has: 397a5f7f3dbd538f23de225b51f532c34448da9b
  says: the code holds the address of Succinct's SP1 verifier gateway
  for: [what, evidence-2]
- id: immutable-gateway
  source: '0x74f6a14d8ed1bfd77c116518d216f3989e1c01eb'
  file: ETH2015NFT.sol
  line: 31
  has: ISP1Verifier public immutable zkVerifier;
  says: the SP1 verifier is fixed at deployment
  for: [what, notes]
- id: zk-switch
  source: '0x74f6a14d8ed1bfd77c116518d216f3989e1c01eb'
  file: ETH2015NFT.sol
  line: 251
  has: if (zkDisabled) revert ZKDisabled();
  says: the SP1 path can be disabled
  for: [what, justification, action, notes]
- id: route
  call: '0x397a5f7f3dbd538f23de225b51f532c34448da9b'
  fn: routes(bytes4)(address,bool)
  args: ['0x4388a21c']
  is: ['0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2', false]
  says: the gateway routes v6.1.0 proofs to the v6.1.0 Groth16 verifier, unfrozen
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: disable-zk
  source: '0x74f6a14d8ed1bfd77c116518d216f3989e1c01eb'
  file: ETH2015NFT.sol
  lines: [188, 191]
  has: 'zkDisabled = true;'
  says: the owner can close the SP1 path for good, once
  for: [justification, action, notes]
- id: pages-mint
  source: '0x74f6a14d8ed1bfd77c116518d216f3989e1c01eb'
  file: ETH2015NFT.sol
  line: 305
  has: '(bytes32 mixDigest, bytes32 result) = _work(record, challenge, nonce, pages, order, dagProof);'
  says: mint checks the Ethash pages without SP1
  for: [justification, action, notes]
- id: pages-level
  source: '0x74f6a14d8ed1bfd77c116518d216f3989e1c01eb'
  file: ETH2015NFT.sol
  line: 329
  has: '(bytes32 mixDigest, bytes32 result) = _work(record, challenge, nonce, pages, order, dagProof);'
  says: levelUp checks the Ethash pages without SP1
  for: [justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-cd08-7525-ac55-8cf75701e02b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ETH2015NFT.sol:249-255,309-320 gates minting on SP1 proofs; the checked live gateway route reaches BN254 Groth16, and disableZK at 188-192 can close that path."
  claims: "cf4873cb831a85fa287d021d90b2e3e7cdb6cd8011e9c73c2e0459d75f484c46"
- who: "skylenet:T-01a25b7d-4c67-75ec-b1c1-ed04ce5b3a90, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all checks ok: _zkWork (ETH2015NFT.sol:252) calls the immutable SP1 gateway, whose unfrozen v6.1.0 route reaches a BN254 Groth16 verifier; zkDisabled false, disableZK closes it once"
  claims: "6d12c0c06e1f4d30da59f21d73680e9328bba3ac227e1c335a45cf71ab36fe91"
related: []
---

## What happens

ETH2015NFT mints and levels up cards on proof of Ethash work, and one way to show it is an SP1 proof checked by Succinct's gateway, whose v6.1.0 route runs Groth16 on BN254. A quantum computer could forge such a proof and mint without work. The gateway is fixed; a switch can disable the SP1 path.

## Evidence

- [ETH2015NFT](https://etherscan.io/address/0x74f6a14d8ed1bfd77c116518d216f3989e1c01eb#code) calls SP1's verifyProof (verified source).
- Its verifier is the [SP1 gateway](https://etherscan.io/address/0x397a5f7f3dbd538f23de225b51f532c34448da9b#code), whose v6.1.0 route goes to a Groth16 verifier over BN254.

## Reviewer notes

### Mechanism

mintZK and levelUpZK (309-340) replace the Ethash pages with an SP1 proof: _zkWork (249-257) reverts once zkDisabled is set (251), calls the immutable gateway (252), then binds the statement to the challenge, dataset and difficulty. A forged proof mints a card to any recipient, or levels one up, without the work. mint and levelUp check the pages directly (305, 329), so closing the SP1 path leaves minting open. The owner closes it with disableZK, once and for good (188-191); zkDisabled is false at the block. One known operator: LOW.

### Checks

- eth_getCode at block 26,588,000: 15,930 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,588,000: 0x22e6fed9a9b8faabb8429afa85d02cfea63b5c04
- Sourcify/Blockscout for 0x74f6a14d8ed1bfd77c116518d216f3989e1c01eb: verified, name ETH2015NFT
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: rated LOW (step 2): the owner can close the SP1 path, and the pages path does the same act without it.
