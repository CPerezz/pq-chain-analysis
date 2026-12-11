---
id: bunnyinbox-02b8d132-operator-bls-bn254
format: 2
title: "BunnyInbox accepts EigenDA certificates on BN254 quorums quantum can forge"
status: candidate
severity: MEDIUM
justification: "A forged operator quorum makes any certificate pass this inbox; its proxy admin can repoint or upgrade it."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x02b8d1329b653d6f53a8420c8ddbbbb5518f51b2"
  name: "BunnyInbox"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x02b8d1329b653d6f53a8420c8ddbbbb5518f51b2#code
  proxy_of: "0x59888ea06a54bdc7d495c24513ed5b7a58ed7804"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x92e0e0b15e3e99b32c9ed9ad284f939553c7b7d6"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Verify a post-quantum aggregate certificate instead of the BN254 quorum check, through an upgrade or a new deployment."
evidence_level: source
checks:
- id: fallback
  source: '0x59888ea06a54bdc7d495c24513ed5b7a58ed7804'
  file: src/integrations/cert/BunnyInbox.sol
  line: 44
  has: fallback() external {
  says: the fallback is open to any caller
  for:
  - what
  - evidence-1
- id: call
  source: '0x59888ea06a54bdc7d495c24513ed5b7a58ed7804'
  file: src/integrations/cert/BunnyInbox.sol
  line: 56
  has: verifier.checkDACertReverts(cert);
  says: it reverts unless the verifier accepts the certificate
  for:
  - what
  - evidence-1
- id: verifier
  storage: '0x02b8d1329b653d6f53a8420c8ddbbbb5518f51b2'
  slot: '0x0'
  is: '0x00000000000000000000a4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b0001'
  says: slot 0 holds the verifier 0xa4f38615 (with the initializer bytes)
  for:
  - what
  - evidence-2
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Anyone can send a raw EigenDA certificate to this inbox's fallback; it decodes the certificate and reverts unless the verifier 0xa4f38615 accepts it, which rests on EigenDA operators' BN254 BLS quorum. Forged operator keys make a certificate for data nobody holds pass.

## Evidence

- The [fallback](https://etherscan.io/address/0x59888ea06a54bdc7d495c24513ed5b7a58ed7804#code) calls verifier.checkDACertReverts on the decoded certificate.
- Its [verifier](https://etherscan.io/address/0xa4f38615e6a1846ccd7ff08e8179cbdac8f5ff3b#code) is stored in slot 0.

## Reviewer notes

### Mechanism

fallback (BunnyInbox.sol line 44) strips a 4-byte prefix, RLP-decodes an EigenDACertV3 and calls checkDACertReverts on the stored verifier (line 56), EigenDA certificate verifier 0xa4f38615, which calls EigenDA's ServiceManager checkSignatures. A transaction to this inbox succeeds only for a certificate the verifier accepts, which is what an off-chain derivation pipeline can read; the contract stores nothing.

### Checks

- Path state: live: XATU's traces show it calling the verifier 12,592 times in the 200,000 blocks to 24,875,098 (read from XATU, not a check).
- The inbox sits behind a proxy whose admin (header) can upgrade it.
- eth_getCode at block 26,590,000: 2,739 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x59888ea06a54bdc7d495c24513ed5b7a58ed7804
- EIP-1967 admin slot at block 26,590,000: 0x92e0e0b15e3e99b32c9ed9ad284f939553c7b7d6
- Sourcify/Blockscout for 0x02b8d1329b653d6f53a8420c8ddbbbb5518f51b2: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x59888ea06a54bdc7d495c24513ed5b7a58ed7804: verified, name BunnyInbox
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### Questions

- Which rollup derives its batches from transactions to this inbox, and what does its bridge hold?

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26590000.
