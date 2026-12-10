---
id: printlanesource-c2b17110-fixed-signer
format: 2
title: This Pyth price source rejects prints if Pyth's key takes code unreplaced
status: candidate
severity: INFORMATIONAL
justification: Breaks only if Pyth's signing key moves to real code before Pyth lists a replacement in its verifier.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xc2b1711041926c5184031dc04a019d9071d05fd6"
  name: "PrintLaneSource"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc2b1711041926c5184031dc04a019d9071d05fd6#code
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
  source: '0xc2b1711041926c5184031dc04a019d9071d05fd6'
  file: src/propamm/libraries/PythProCheck.sol
  line: 144
  has: pop(staticcall(gas(), 1, m, 0x80, 0, 0x20))
  says: a print's signer is recovered by the ecrecover precompile only
  for: [evidence-1, what]
- id: rule
  source: '0xc2b1711041926c5184031dc04a019d9071d05fd6'
  file: src/propamm/libraries/PythProCheck.sol
  line: 179
  has: if (signer == pin && pin != address(0)) return true;
  says: the pinned key passes, and any other signer is asked of Pyth's verifier
  for: [evidence-1, what]
- id: isvalid
  source: '0xc2b1711041926c5184031dc04a019d9071d05fd6'
  file: src/propamm/libraries/PythProCheck.sol
  line: 181
  has: mstore(0, shl(224, 0xd5f50582)) // isValidSigner(address)
  says: the verifier is asked isValidSigner for a signer that is not the pin
  for: [what, action]
- id: post
  source: '0xc2b1711041926c5184031dc04a019d9071d05fd6'
  file: src/propamm/PrintLaneSource.sol
  line: 108
  has: if (!pinOnly && !PythProCheck.signerOk(s, address(0), VERIFIER)) revert BadPullSigner();
  says: a posted print is kept only when its signer passes that rule
  for: [what]
- id: pinimmut
  source: '0xc2b1711041926c5184031dc04a019d9071d05fd6'
  file: src/propamm/PythProBase.sol
  line: 32
  has: address internal immutable PIN;
  says: the pinned key is fixed at deployment
  for: [what]
- id: entry
  selector: "0xc2b1711041926c5184031dc04a019d9071d05fd6"
  fn: post(bytes,bool)
  says: the print-posting entry point is in the runtime
  for: [what, evidence-2]
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: [printlanesource-1e6af43d-rotate-signer-before-migrating, printlanesource-badee271-fixed-signer]
---

## What happens

A posted Pyth price record is kept only when its signer is the pinned Pyth key or one Pyth's verifier accepts. The signature is checked with ecrecover and the pin is fixed, so under EIP-8151 the recovery returns nothing once that key has real code and prints stop until Pyth lists a replacement.

## Evidence

- A print's signer comes from the ecrecover precompile and passes on the pin or through the verifier ([PythProCheck.sol:144](https://etherscan.io/address/0xc2b1711041926c5184031dc04a019d9071d05fd6#code)).
- The pinned key is an immutable set at deployment ([PythProBase.sol:32](https://etherscan.io/address/0xc2b1711041926c5184031dc04a019d9071d05fd6#code)).

## Reviewer notes

### Mechanism

post(bytes,bool) (0xde015fde) calls PythProCheck.check, which recovers the signer with the ecrecover precompile (PythProCheck.sol:144) and returns it. PrintLaneSource.sol:108 then requires either the pinned key signed it or PythProCheck.signerOk asks the verifier's isValidSigner (PythProCheck.sol:179-181). The pin is the immutable PIN (PythProBase.sol:32); the same code is filed on 0x1e6af43d and 0xbadee271.

### Checks

- eth_getCode at block 26,590,000: 3,477 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- verified source read from Sourcify at the block: src/propamm/PrintLaneSource.sol, PythProBase.sol, libraries/PythProCheck.sol
- config() at the block returns front 0x35d750d1, verifier 0xacea761c, pin 0x26fb61a8, pin end 2077357410, lead 3000
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- ruled out: an ERC-1271 path (no 0x1626ba7e in the runtime)

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
