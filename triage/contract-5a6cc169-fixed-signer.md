---
id: contract-5a6cc169-fixed-signer
format: 2
title: This ETH forwarder stops if its signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key takes real code; the operator's direct call still needs that signature.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep signer 0xda58...817b free of real code while the forwarder runs; replacing it needs a new deployment.
evidence_level: bytecode
checks:
- id: signer
  call: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  fn: SIGNER()(address)
  is: "0xda584a4d9c95b0e9b44fbf8222e67a5b3753817b"
  says: SIGNER() is 0xda584a4d9c95b0e9b44fbf8222e67a5b3753817b
  for:
  - what
  - evidence-1
  - action
- id: operator
  call: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  fn: OPERATOR()(address)
  is: "0xa18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa"
  says: OPERATOR() is 0xa18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa
  for:
  - what
- id: executor
  call: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  fn: EXECUTOR()(address)
  is: "0x3ae8109188fcd6b628ab72f9df27b1288999a1b6"
  says: EXECUTOR() is 0x3ae8109188fcd6b628ab72f9df27b1288999a1b6
  for:
  - what
- id: entry
  bytecode: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  has: "6a9b6957"
  says: the dispatcher has the 0x6a9b6957 entry point; the other three are the getters
  for:
  - what
  - notes
- id: prec
  bytecode: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  has: "60015afa"
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
  - notes
- id: embedded
  bytecode: "0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54"
  has: "000000000000000000000000da584a4d9c95b0e9b44fbf8222e67a5b3753817b"
  says: the runtime embeds the SIGNER address, so it is fixed in code
  for:
  - what
  - evidence-2
sources:
- who: "skylenet:01a26141-773e-73fc-8448-f1b9387575c2"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A forwarder with one entry point: it sends the ETH it receives to a fixed EXECUTOR, but only when its OPERATOR calls it with a payload signed by its fixed SIGNER. Under EIP-8151 the recovery returns no address once the signer's account has real code, so the forwarder stops.

## Evidence

- SIGNER() is 0xda584a4d9c95b0e9b44fbf8222e67a5b3753817b at block 26,590,000 ([contract](https://etherscan.io/address/0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54#code)).
- The runtime embeds that address and calls the ecrecover precompile with all remaining gas ([bytecode](https://etherscan.io/address/0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54#code)).

## Reviewer notes

### Mechanism

One function, selector 0x6a9b6957. It requires msg.sender to be OPERATOR() (0xa18f...e7aa), reads the signature from calldata, calls ecrecover and requires the recovered address to equal SIGNER() (0xda58...817b), then sends the ETH it holds to EXECUTOR() (0x3ae8...a1b6). The three addresses are constants in the runtime, so no function changes them and no other function moves funds.

### Checks

- eth_getCode at block 26,590,000: 1,104 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x5a6cc169a7b6134ca05f63b6ce0ecab145fd5f54: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- read the runtime as bytecode (heimdall 0.9.2 decompilation and a disassembly): the ecrecover call, the comparison with the embedded SIGNER and the absence of any setter
- ruled out: an ERC-1271 path (no 0x1626ba7e in the runtime) and a second function that moves funds (the dispatcher has 0x6a9b6957 and the three getters 0x582abd12 SIGNER, 0x630dc7cb EXECUTOR, 0x983d2737 OPERATOR)

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
