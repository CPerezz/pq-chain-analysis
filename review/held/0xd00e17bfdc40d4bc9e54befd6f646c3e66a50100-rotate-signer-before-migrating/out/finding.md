---
id: contract-d00e17bf-sender-gas-limits
format: 2
title: Relayed token transfers can run out of gas once signature checks cost more
status: candidate
severity: LOW
justification: A real relayed transfer fails under EIP-8151 with nobody migrating; whoever sends it sets its gas
  limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100'
  code: bytecode
  code_url: https://etherscan.io/address/0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3546
impact: liveness
action: Re-estimate the gas limit of relayed transfers under EIP-8151 pricing before activation, and keep a margin
  above it.
evidence_level: executed
checks:
- id: today
  replay: '0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6'
  run: today
  ok: true
  says: the relayed transfer to this contract succeeds as sent under today's rules
  for:
  - evidence-1
  - justification
  - what
- id: e8151
  replay: '0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6'
  run: eip8151
  ok: false
  says: the same transaction reverts under EIP-8151 with no account migrating
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deleg
  replay: '0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6'
  run: eip8151_signer_delegated
  ok: false
  says: it also reverts when the signer holds an EIP-7702 delegation, so the failure is not about the signer's code
  for:
  - evidence-1
- id: allgas
  bytecode: '0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100'
  has: 6020600160805f60015afa
  says: one recovery is a STATICCALL to precompile 0x01 given all remaining gas (GAS)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ozrec
  bytecode: '0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100'
  has: 60019060a0016020604051602081039080840390855afa
  says: the other recovery is a STATICCALL to precompile 0x01 given all remaining gas
  for:
  - evidence-2
  - what
- id: erc1271
  bytecode: '0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100'
  has: 843b61267d57
  says: when the signer has code (EXTCODESIZE non-zero) the check jumps to the ERC-1271 branch
  for:
  - evidence-2
  - what
- id: magic
  bytecode: '0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100'
  has: 631626ba7e
  says: that branch calls isValidSignature(bytes32,bytes), selector 0x1626ba7e
  for:
  - evidence-2
  - what
- id: sender
  code: '0x174ff6574df40ea717b5b23f0b4a4adcee8347b7'
  is: empty
  says: the account that sent the relayed transaction, and set its gas limit, is a plain key account
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Relayers submit users' signed token transfers here; the contract checks each signature with ECDSA, or by ERC-1271 when the signer has real code. A real relayed USDC transfer that succeeds today fails under EIP-8151 with nobody migrating; the check is given all remaining gas.

## Evidence

- This [relayed USDC transfer](https://etherscan.io/tx/0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6) succeeds today and reverts when replayed under EIP-8151, also with an EIP-7702 delegation at the signer.
- The [contract code](https://etherscan.io/address/0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100#code) calls the recovery precompile with all remaining gas, and asks ERC-1271 when the signer has real code.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Selector 0x2f917b1c takes a signed request (signer, relayer, inner call, nonce, deadline, signature) and checks the signature with a routine shaped like OpenZeppelin's SignatureChecker: ECDSA tryRecover through the precompile at 0x01 with all gas (offset 0x2a54); if it errs or does not match the signer named in the request, a second routine runs (offset 0x25e8): signer zero fails, EXTCODESIZE(signer) non-zero jumps to an ERC-1271 isValidSignature(bytes32,bytes) call (0x1626ba7e), otherwise ecrecover again with all gas (offset 0x2664). The inner call then moves the signer's tokens (the replayed transaction moves USDC from the signer 0x1134fd2d... to 0x86954fae...). In the replayed transaction the sender 0x174ff657... set a gas limit of 96,471; it used 89,991 today. Under EIP-8151 the replay uses 96,259 and reverts, the same with an EIP-7702 delegation at the signer, which points to the higher recovery price meeting a tight limit rather than to the signer's code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The old claim of a stored signer key to rotate: the recovered address is compared with the signer named in the request (the replay's signer 0x1134fd2d... is the request's first field), not a stored key, and a signer with real code is asked through ERC-1271 (EXTCODESIZE branch at 0x25fd), so no migration notice applies to it.
- Ruled out: A fixed gas amount: both recoveries pass GAS to the STATICCALL, so the code fixes no gas amount.
- Ruled out: Another signature check in the transaction: the inner call is this contract's own function, which moves USDC with a transfer whose log is the only other event; USDC checks no signature there.
- Ruled out: This address holds nothing at the block (value 0), so no funds are locked by the failure; relayed transfers stop until the limit is raised.

### Questions

- Does transaction 0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6 succeed under EIP-8151 with a higher gas limit (run eip8151_more_gas)? The dossier lists no such run; that a higher limit fixes it rests on the recovery being given all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
