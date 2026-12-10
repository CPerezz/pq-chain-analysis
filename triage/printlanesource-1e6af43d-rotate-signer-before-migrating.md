---
id: printlanesource-1e6af43d-rotate-signer-before-migrating
format: 2
title: Pyth price source rejects prints if Pyth's key takes code unreplaced
status: candidate
severity: INFORMATIONAL
justification: Breaks only if Pyth's signing key moves to real code before Pyth lists a replacement in its verifier.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x1e6af43d1f3ad8a38a9efc06021f48058df60616"
  name: "PrintLaneSource"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e6af43d1f3ad8a38a9efc06021f48058df60616#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Pyth lists a replacement signing key in its verifier before its current key takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x1e6af43d1f3ad8a38a9efc06021f48058df60616'
  file: src/propamm/libraries/PythProCheck.sol
  line: 144
  has: pop(staticcall(gas(), 1, m, 0x80, 0, 0x20))
  says: a print's signer is recovered by the ecrecover precompile only
  for: [evidence-1, what]
- id: rule
  source: '0x1e6af43d1f3ad8a38a9efc06021f48058df60616'
  file: src/propamm/libraries/PythProCheck.sol
  line: 179
  has: if (signer == pin && pin != address(0)) return true;
  says: the pinned key passes, and any other signer is asked of Pyth's verifier
  for: [evidence-1, what]
- id: isvalid
  source: '0x1e6af43d1f3ad8a38a9efc06021f48058df60616'
  file: src/propamm/libraries/PythProCheck.sol
  line: 181
  has: mstore(0, shl(224, 0xd5f50582)) // isValidSigner(address)
  says: the verifier is asked isValidSigner for a signer that is not the pin
  for: [what, action]
- id: post
  source: '0x1e6af43d1f3ad8a38a9efc06021f48058df60616'
  file: src/propamm/PrintLaneSource.sol
  line: 108
  has: if (!pinOnly && !PythProCheck.signerOk(s, address(0), VERIFIER)) revert BadPullSigner();
  says: a posted print is kept only when its signer passes that rule
  for: [what]
- id: pinimmut
  source: '0x1e6af43d1f3ad8a38a9efc06021f48058df60616'
  file: src/propamm/PythProBase.sol
  line: 32
  has: address internal immutable PIN;
  says: the pinned key is fixed at deployment
  for: [what]
- id: config
  call: '0x1e6af43d1f3ad8a38a9efc06021f48058df60616'
  fn: config()(address,address,address,uint256,uint256)
  is: ['0x000000000035d750d1f69a9849e8a976f25c01ef', '0xacea761c27a909d4d3895128ebe6370fde2df481', '0x26fb61a864c758ae9fba027a96010480658385b9', '2077357410', '3000']
  says: the front, Pyth's verifier, the pinned key and the pin's end (2035)
  for: [action, what]
- id: pin-listed
  call: '0xacea761c27a909d4d3895128ebe6370fde2df481'
  fn: isValidSigner(address)(bool)
  args: ['0x26fb61a864c758ae9fba027a96010480658385b9']
  is: 'true'
  says: Pyth's verifier lists the pinned key at the block
  for: [action]
- id: pin-eoa
  code: '0x26fb61a864c758ae9fba027a96010480658385b9'
  is: empty
  says: the pinned key has no code at the block
  for: [what]
sources:
- who: "fradamt-agent:01a25d0c-d6be (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: [pythlazer-acea761c-wormhole-receiver]
---

## What happens

This price source keeps a Pyth Pro print only if its ECDSA signer is a pinned Pyth key or a key Pyth's verifier lists. If Pyth's key takes real code, prints it signs fail; prints from a replacement key Pyth lists still pass. An EIP-7702 delegation keeps working.

## Evidence

- [signerOk](https://etherscan.io/address/0x1e6af43d1f3ad8a38a9efc06021f48058df60616#code) accepts the ecrecover result if it is the pin, or else asks Pyth's verifier isValidSigner.

## Reviewer notes

### Mechanism

PythProCheck.check recovers the print's signer with the ecrecover precompile (144). post (PrintLaneSource.sol 103-130) keeps a print only when signerOk passes (108): the signer is the pin (immutable, PythProBase.sol 32, valid until 2035 by config), or Pyth's verifier 0xacea761c answers isValidSigner true (178-187). Under EIP-8151 a key with real code recovers no address, so neither branch passes for it; a key Pyth newly lists in the verifier passes the second branch. Fills read the kept print through the front; nothing here holds funds.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.
- Ruled out: an ERC-1271 path for a signer with code: the check calls the ecrecover precompile only.
- Ruled out: a fixed-signer card: the pin is fixed, but any key Pyth's verifier lists also passes, so Pyth can replace its key there.
- Not read here: the verifier's own setter for listed keys; it is Pyth's contract, already a card of its own.

### History

- 2026-12-09: flagged by the post-snapshot scan (#465).
- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000 and judged from verified source.
