---
id: contract-06b2e39b-fixed-signer
format: 2
title: This swap router checks benchmark attestations against a fixed attestor key
status: candidate
severity:
justification:
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x06b2e39bff129fe54fc08eb4076d3404fc340604#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: bytecode
checks:
- id: getter
  call: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  fn: GUARDIAN()(address)
  is: "0x03db85dca97bf47ab4f8dc23d360a700d9a882e9"
  says: GUARDIAN is 0x03db85dca97bf47ab4f8dc23d360a700d9a882e9
  for:
  - what
  - evidence-1
- id: entry
  bytecode: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  has: "23a69e75"
  says: the dispatcher has the 0x23a69e75 entry point
  for:
  - what
- id: prec
  bytecode: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
- id: guardian-caller
  bytecode: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  has: "7f00000000000000000000000003db85dca97bf47ab4f8dc23d360a700d9a882e91633811480"
  says: the guardian constant is compared with CALLER
  for: [evidence-1, what]
- id: attestor
  call: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  fn: "BENCHMARK_ATTESTOR()(address)"
  is: "0x45183c1809583b41f1dde514ad9b6d1b8d2cca0a"
  says: BENCHMARK_ATTESTOR() is 0x4518...ca0a
  for: [evidence-2, what]
- id: attestor-push
  bytecode: "0x06b2e39bff129fe54fc08eb4076d3404fc340604"
  has: "7f00000000000000000000000045183c1809583b41f1dde514ad9b6d1b8d2cca0a6001600160a01b0316"
  says: the attestor constant is pushed and masked beside the attestation hash
  for: [evidence-2]
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A swap router across several venues. Its guardian acts only by direct calls (pause, unpause, settings); no signature is compared with it. The ecrecover in the runtime serves benchmark attestations, checked against the fixed BENCHMARK_ATTESTOR. Whether a swap needs an attestation is not read.

## Evidence

- GUARDIAN() 0x03db...82e9 is compared only with CALLER in the runtime ([bytecode](https://etherscan.io/address/0x06b2e39bff129fe54fc08eb4076d3404fc340604#code)).
- BENCHMARK_ATTESTOR() is 0x4518...ca0a, an immutable pushed next to the attestation digest ([bytecode](https://etherscan.io/address/0x06b2e39bff129fe54fc08eb4076d3404fc340604#code)).

## Reviewer notes

### Mechanism

Every use of the guardian constant compares it with CALLER (for example pc 0x8ff, 0xbe1, 0x1601). The attestor constant is pushed beside a keccak of the attestation fields before the routine that calls ecrecover (pc 0x1006, ecrecover at 0x444a). At pc 0x2e86 and 0x3017 the code skips that routine when an input is zero or the attestor is unset, which suggests the attestation is optional and sets a surplus fee only. This was not followed to the end.

### Checks

- eth_getCode at block 26,590,000: 23,460 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x06b2e39bff129fe54fc08eb4076d3404fc340604: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Second reading at block 26,590,000: the guardian is a caller gate, not a signer; the signing key is the benchmark attestor.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: second reading (#1506): the guardian is a caller gate; the signer is the benchmark attestor; question narrowed.

### Questions

- Is the recovered address compared with BENCHMARK_ATTESTOR, and does a swap without an attestation still run (an empty attestation skipping the check, pc 0x2e86 and 0x3017)? If yes, an attestor with code only loses the surplus fee path.
