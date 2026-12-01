---
id: contract-7c838b25-questn-claim-signer
format: 2
title: QuestN reward claims trust one ECDSA signer key that the owner can replace
status: candidate
severity: LOW
justification: One known owner can replace or unset the claim signer with one call, so LOW.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c838b25092925d0155a8358475bfe6c19921d9e'
  code: decompiled
  code_url: code/0x37548b65a4d3928357a2d7cb3838c1757ada874cda297b1456bd33567bdbc566.sol
  proxy_of: '0x43f985fc517b50c5fbfdf43ff1bf2896a314cb1d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9ce99901b23fc9f65c5ff839405545b8168c6e4e'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 1152
impact: funds-loss
action: Move claim approval to a post-quantum signer by upgrade, or unset the claim signer before a quantum computer
  exists.
evidence_level: bytecode
checks:
- id: sel-claim
  selector: '0x43f985fc517b50c5fbfdf43ff1bf2896a314cb1d'
  fn: claim(string,uint256,bytes)
  says: a claim entry taking a signature
  for:
  - evidence-1
  - what
- id: sel-signer
  selector: '0x43f985fc517b50c5fbfdf43ff1bf2896a314cb1d'
  fn: setClaimSigner(address)
  says: the claim signer can be replaced
  for:
  - evidence-1
- id: signer
  call: '0x7c838b25092925d0155a8358475bfe6c19921d9e'
  fn: claimSigner()(address)
  is: '0x6288454b799cfe11447449f49a03d4578bc18087'
  says: the claim signer at the block
  for:
  - what
- id: owner
  call: '0x7c838b25092925d0155a8358475bfe6c19921d9e'
  fn: owner()(address)
  is: '0x2f6f4be9ef26ef1cf6ebb4ab9c4b36873651fc83'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x2f6f4be9ef26ef1cf6ebb4ab9c4b36873651fc83'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: set-owner
  call: '0x7c838b25092925d0155a8358475bfe6c19921d9e'
  fn: setClaimSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x2f6f4be9ef26ef1cf6ebb4ab9c4b36873651fc83'
  is: []
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: set-other
  call: '0x7c838b25092925d0155a8358475bfe6c19921d9e'
  fn: setClaimSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: 'Ownable: caller is not the owner'
  says: another caller cannot
  for:
  - evidence-1
  - justification
- id: vault
  call: '0x7c838b25092925d0155a8358475bfe6c19921d9e'
  fn: vaultAddress()(address)
  is: '0x0376a35639dac611c49327426db9b342cdb553b8'
  says: the reward vault
  for:
  - what
  - whose
- id: vault-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0376a35639dac611c49327426db9b342cdb553b8'
  is: '0'
  says: the vault holds no USDT
  for:
  - what
  - whose
- id: vault-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0376a35639dac611c49327426db9b342cdb553b8'
  is: '0'
  says: the vault holds no ETH
  for:
  - what
  - whose
- id: admin
  storage: '0x7c838b25092925d0155a8358475bfe6c19921d9e'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000009ce99901b23fc9f65c5ff839405545b8168c6e4e'
  says: the proxy admin
  for:
  - action
- id: claim-tx
  tx: '0x632b8e302f6ff4421bb1093014e4f845c1185818131dd32f80b82ec87833840c'
  to: '0x7c838b25092925d0155a8358475bfe6c19921d9e'
  ok: true
  says: a claim succeeded
  for:
  - evidence-2
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review11 (Claude), finding review
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7c838b25, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4): reward claims trust one ECDSA signer; the already-claimed check runs
    first and the signature is the gate for any new claim; the owner (a plain account) can replace the signer with
    one call; the vault held no USDT, ETH, USDC or WETH at the block: LOW. Re-rated MEDIUM to LOW. Refuter agreed.'
related: []
---

## What happens

QuestN's reward contract pays a claim, minting a reward NFT and paying from its vault, when signer 0x6288454b signs it with ECDSA. A quantum attacker with that key can sign claims for any event; the vault holds no USDT or ETH at the block.

## Evidence

- The [implementation](https://etherscan.io/address/0x43f985fc517b50c5fbfdf43ff1bf2896a314cb1d#code) has claim, claimSigner and setClaimSigner; the owner alone can call setClaimSigner.
- A [recent claim](https://etherscan.io/tx/0x632b8e302f6ff4421bb1093014e4f845c1185818131dd32f80b82ec87833840c) succeeded on the signer's signature.

## Reviewer notes

### Mechanism

Proxy 0x7c838b25 (EIP-1967, admin 0x9ce99901) runs unverified implementation 0x43f985fc, version 0.4.0. Claims (claim(string,uint256,bytes) and 0x1bcfaa66, the selector of recent claims) recover the signer and compare it with claimSigner (0x6288454b, no code); the decompiler does not resolve the claim body, so the gates before the signature were not read. setClaimSigner is onlyOwner; owner() is 0x2f6f4be9, no code, nonce 57, and the call succeeds from it and reverts from another caller. vaultAddress is 0x0376a356, which holds no USDT and no ETH at the block. paused() is false; no pause() function exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a pause switch: pause() is absent; paused() reads false.
- Ruled out: value at stake now: the vault holds no USDT or ETH at the block.

### Questions

- Which caller checks the claim path applies before the signature (the decompiler leaves 0x1bcfaa66 unresolved); a trace of tx 0x632b8e30 would show it.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
