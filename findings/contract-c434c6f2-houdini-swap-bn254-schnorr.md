---
id: contract-c434c6f2-houdini-swap-bn254-schnorr
format: 2
title: PrivateDEX deposits rest on BN254 proofs an attacker could forge
status: candidate
severity: HIGH
justification: The proof library is fixed in code with no proxy; the owner only edits a whitelist, so only a redeploy
  fixes it.
category: classical-exposure
pattern: PQ-31
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc434c6f25ed88f5365465bd6ff9bf04d1d944500'
  code: decompiled
  code_url: code/0x2b4cbbd2b55836c723ccbf74afa1c7226a290990d47cca4ca85e1fed1743ac5e.sol
  copies: 1
  admin: '0x8a462a861e34939157c61d478e959dc18152fc2e'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Redeploy with a post-quantum ownership proof and ask depositors to withdraw from this contract.
evidence_level: bytecode
checks:
- id: same
  code: '0xc434c6f25ed88f5365465bd6ff9bf04d1d944500'
  is: contract
  bytes: 16408
  says: the address holds 16,408 bytes of code, the length of verified PrivateDEX 0xa88bead2
  for:
  - evidence-1
  - what
- id: lib
  bytecode: '0xc434c6f25ed88f5365465bd6ff9bf04d1d944500'
  has: 7304987ab8465ff6c5d4f803a5adc6638ea69316bd
  says: the CryptoCore library address is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: libsame
  code: '0x90d1cc5a022f8a372f70de307450034de2fe796e'
  is: contract
  bytes: 1987
  says: the verified twin's library has the same size as this address's library
  for:
  - evidence-1
- id: add
  bytecode: '0x04987ab8465ff6c5d4f803a5adc6638ea69316bd'
  has: 60066107cf195a01fa
  says: the library staticcalls ecAdd (precompile 6)
  for:
  - what
- id: mul
  bytecode: '0x04987ab8465ff6c5d4f803a5adc6638ea69316bd'
  has: 60076107cf195a01fa
  says: the library staticcalls ecMul (precompile 7)
  for:
  - what
- id: vp
  source: '0xa88bead2811b26b5d01c8dc8ba0db1b26516735a'
  file: solidity/libs/CryptoCore.sol
  lines:
  - 85
  - 89
  has: tmp = BN254.mul(D.A, p.z);
  says: VerifyProof requires R + e*B == z*A on BN254
  for:
  - evidence-2
  - what
- id: w-verify
  source: '0xa88bead2811b26b5d01c8dc8ba0db1b26516735a'
  file: solidity/PrivateDEX.sol
  line: 500
  has: CryptoCore.VerifyProof(D, p, messageHashed);
  says: WithdrawERC20 checks the proof
  for:
  - evidence-2
  - what
- id: w-pay
  source: '0xa88bead2811b26b5d01c8dc8ba0db1b26516735a'
  file: solidity/PrivateDEX.sol
  line: 502
  has: IERC20(addrContract).safeTransfer(addr, nTokens);
  says: then pays the tokens to the address named in the call
  for:
  - evidence-2
  - what
- id: sel-wl
  selector: '0xc434c6f25ed88f5365465bd6ff9bf04d1d944500'
  fn: AddContractToWhitelist(address)
  says: the owner's function manages the token whitelist
  for:
  - justification
- id: no-proxy
  storage: '0xc434c6f25ed88f5365465bd6ff9bf04d1d944500'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: owner
  call: '0xc434c6f25ed88f5365465bd6ff9bf04d1d944500'
  fn: owner()(address)
  is: '0x8a462a861e34939157c61d478e959dc18152fc2e'
  says: the owner is the deployer account
  for:
  - action
  - justification
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
reviews:
- who: r-c434c6f2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
  note: 'kept: PrivateDEX copy (unverified; bytecode matches the verified 0xa88bead2 but for its linked library,
    byte-identical too): withdrawals accept BN254 Schnorr proofs, so a quantum attacker who solves a deposit''s
    discrete log can forge one; the library address is fixed in code, no proxy, and the owner only edits the whitelist,
    so only a redeploy fixes it. Kept HIGH, PQ-11 (quantum-exposure rubric). Holds about 4 USD. Refuter agreed with
    no objection.'
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-31 fits: VerifyProof (CryptoCore.sol 75-90) checks a Schnorr equation with ecMul/ecAdd only, no pairing, before WithdrawERC20 pays; code and library match a88bead2"
  claims: "96fe0054d43ba25231a906c4c5b95c6489ac708e7b8f1e073b470ccd32e33a35"
related: []
---

## What happens

This PrivateDEX releases a token deposit to any address on a Schnorr-style proof over BN254 curve points, checked with the curve add and multiply precompiles. Whoever solves a deposit's discrete log can produce such a proof and withdraw that deposit.

## Evidence

- [Runtime code](https://etherscan.io/address/0xc434c6f25ed88f5365465bd6ff9bf04d1d944500#code) matches verified PrivateDEX 0xa88bead2 except the linked library, whose code is the same.
- [VerifyProof](https://etherscan.io/address/0xa88bead2811b26b5d01c8dc8ba0db1b26516735a#code) checks R + e*B == z*A on BN254 before WithdrawERC20 pays out.

## Reviewer notes

### Mechanism

The runtime code of this address is the same length as verified PrivateDEX 0xa88bead2 and differs only in the linked CryptoCore library address (0x04987ab8 here, 0x90d1cc5a there) and the metadata; both libraries have the same code (1,987 bytes, same keccak). In the verified source, WithdrawERC20 (PrivateDEX.sol lines 469-506) requires the deposit found by D.A.X, records the sha256 of the operation as used, calls CryptoCore.VerifyProof and transfers nTokens to the address named in the call. VerifyProof (CryptoCore.sol lines 75-90) requires R + e*D.B == z*D.A on BN254 G1, with ecMul (precompile 7) and ecAdd (precompile 6); the library's bytecode holds both staticcalls. A party that knows x with D.B = x*D.A can produce z for any R. The library address is a constant in the code, the EIP-1967 slot is empty, and the owner (an EOA, nonce 49) has whitelist functions only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a trusted-setup or SNARK verifier: VerifyProof uses only point add and multiply (CryptoCore.sol lines 75-90).
- Ruled out: an upgrade path: EIP-1967 slot empty; the library address is a constant in the runtime code; owner functions are whitelist-only in the verified twin (PrivateDEX.sol lines 117-125).

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: moved from PQ-11 to PQ-31 (category classical-exposure) when PQ-31 was widened to signatures over pairing-curve groups; HIGH kept (the fix is unchanged), wording no longer assumes a quantum computer.
