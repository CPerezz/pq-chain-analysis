---
id: contract-8ef0488a-ecdsa-only-token-permit
format: 2
title: Rent's paymaster takes ERC-2612 permits only through ecrecover
status: candidate
severity: MEDIUM
justification: A forged permit approves the paymaster for a holder's tokens; the proxy's admin can upgrade it.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x8ef0488a8494f2e368f7ad723913d2fce3810a57"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8ef0488a8494f2e368f7ad723913d2fce3810a57#code
  proxy_of: "0x3ee692457b2e45d685ea473c249feeb0ade90454"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the paymaster to check a permit through ERC-1271 for accounts with code, and tell holders to revoke approvals.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x8ef0488a8494f2e368f7ad723913d2fce3810a57'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003ee692457b2e45d685ea473c249feeb0ade90454'
  says: the proxy's EIP-1967 slot names the paymaster 0x3ee69245
  for: [what]
- id: recover
  bytecode: '0x3ee692457b2e45d685ea473c249feeb0ade90454'
  has: '7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a084116123eb579160209360809260ff5f9560405194855216868401526040830152606082015282805260015afa15'
  says: the paymaster recovers a permit signer with ecrecover, s bound checked, full gas
  for: [what, evidence-1]
- id: permit-typehash
  bytecode: '0x3ee692457b2e45d685ea473c249feeb0ade90454'
  has: '6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the digest is the ERC-2612 Permit(owner,spender,value,nonce,deadline) hash
  for: [what, evidence-1]
- id: paymaster-sel
  bytecode: '0x3ee692457b2e45d685ea473c249feeb0ade90454'
  has: '6352b7512c'
  says: the dispatcher carries validatePaymasterUserOp 0x52b7512c
  for: [what]
- id: no-1271
  bytecode: '0x3ee692457b2e45d685ea473c249feeb0ade90454'
  has: '1626ba7e'
  absent: true
  says: no ERC-1271 selector appears
  for: [what, justification]
- id: no-1271-shift
  bytecode: '0x3ee692457b2e45d685ea473c249feeb0ade90454'
  has: '630b135d3f60e11b'
  absent: true
  says: nor is that selector built by a shift
  for: [what]
- id: admin
  storage: '0x8ef0488a8494f2e368f7ad723913d2fce3810a57'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000042166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  says: the proxy's admin slot names 0x42166ee1, which can upgrade it
  for: [justification, action]

sources:
- who: "skylenet:T-01a26175-b6fd-7519-8dd3-1d0c1687ffc0"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Rent's paymaster checks an ERC-2612 permit itself: it rebuilds the token's permit digest, recovers the owner with ecrecover (pc 0x23c4) and compares it with the owner named in the call. No path asks that account for code or ERC-1271, so a forged permit approves the paymaster for the holder's tokens.

## Evidence

- [The paymaster](https://etherscan.io/address/0x8ef0488a8494f2e368f7ad723913d2fce3810a57#code) rebuilds the ERC-2612 permit digest and recovers the owner with ecrecover at pc 0x23c4.
- [Its token](https://etherscan.io/address/0x8ef0488a8494f2e368f7ad723913d2fce3810a57#writeContract) is moved with transferFrom, and the permit is the approval the code checks.

## Reviewer notes

### Mechanism

The proxy 0xdcd16569 delegatecalls 0x3ee69245 (EIP-1967 slot). The permit helper builds keccak256 of the Permit typehash 0x6e71edae with the token's DOMAIN_SEPARATOR (staticcall 0x3644e515) and the owner, spender, value, nonce and deadline from calldata, then recovers v, r, s with the OZ ECDSA tryRecover at 0x23c4. At 0x1558 the recovered address is compared with the owner from the call and the call reverts on a mismatch. The paymaster also carries validatePaymasterUserOp (0x52b7512c), rent (0x82996d9f), REFUND (0xa352313c), DELIVER (0x57a1ec0d), CLAIM (0x73d74876), MIN_DEPOSIT (0xe1e158a5) and FEE_BPS (0xbf333f2c). No branch reads the signer's code size or calls ERC-1271.

### Checks

- Header facts at block 26,590,000; row 459 of the post-snapshot proxy rows (#524), family 0x97cc6846.
- The proxy is upgradeable by the admin contract 0x42166ee1; the implementation 0x3ee69245 is unverified.
- eth_getCode at block 26,590,000: proxy 794 bytes, implementation 9,260 bytes
- Sourcify/Blockscout for 0xdcd16569 and 0x3ee69245: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### Questions

Which entry point calls the permit check: the dispatcher carries validatePaymasterUserOp, but the bytecode read does not settle whether the permit runs inside it, which would also make PQ-23 apply.

### History

- 2026-12-10: judged from the runtime bytecode at block 26,590,000 (task #561).
