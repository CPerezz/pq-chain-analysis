---
id: contract-f4a5c6dd-fixed-signer
format: 2
title: This taker contract's signatures stop if its fixed owner key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner key takes real code; the owner keeps its direct withdraw.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1dca3952c1fec91c2fafb2e2209e55150af80d05"
value:
  usd: 9
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep owner 0x1dca...0d05 free of real code while this contract's signatures are needed; an EIP-7702 delegation still signs.
evidence_level: bytecode
checks:
- id: sel1271
  selector: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers ERC-1271 signature checks
  for:
  - what
  - evidence-1
- id: ec
  bytecode: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  has: 9060015afa
  says: it calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  has: 7f0000000000000000000000001dca3952c1fec91c2fafb2e2209e55150af80d051614
  says: the recovered address is compared with the immutable 0x1dca3952c1fec91c2fafb2e2209e55150af80d05
  for:
  - what
  - evidence-1
  - justification
  - action
- id: text
  bytecode: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  has: 54657874696c652054616b657220436f6e74726f6c
  says: the code carries the text "Textile Taker Control"
  for:
  - what
- id: owner
  call: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  fn: owner()(address)
  is: "0x1dca3952c1fec91c2fafb2e2209e55150af80d05"
  says: owner() is the same address
  for:
  - evidence-2
  - whose
- id: own-gate
  bytecode: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  has: 7f0000000000000000000000001dca3952c1fec91c2fafb2e2209e55150af80d058381169033829003
  says: the withdraw path requires CALLER to be that address
  for:
  - justification
  - whose
  - evidence-2
- id: withdraw
  selector: "0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f"
  fn: withdraw(address,uint256)
  says: the contract has a withdraw function
  for:
  - justification
  - whose
- id: owner-code
  code: "0x1dca3952c1fec91c2fafb2e2209e55150af80d05"
  is: empty
  says: the owner key's account has no code
  for:
  - evidence-2
  - action
- id: owner-nonce
  nonce: "0x1dca3952c1fec91c2fafb2e2209e55150af80d05"
  is: 384
  says: the owner key has sent 384 transactions
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
sources:
- who: "parithosh:01a257b2-5f1e (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified contract, whose code carries the text "Textile Taker Control", answers ERC-1271 signature checks: a signature must recover to its owner, an address fixed in its code. If that key's account takes real code, its signatures stop counting; the owner keeps its direct withdraw.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f#code) recovers the signature with ecrecover and compares the result with the fixed owner 0x1dca...0d05.
- That [key](https://etherscan.io/address/0x1dca3952c1fec91c2fafb2e2209e55150af80d05) has no code and has sent 384 transactions; withdraw requires it as the caller.

## Reviewer notes

### Mechanism

isValidSignature (0x1626ba7e) recovers the signer through the precompile with all remaining gas (0x161d) and compares it with the immutable 0x1dca3952c1fec91c2fafb2e2209e55150af80d05 (0x165b), returning the magic value only on a match. The same immutable is returned by owner() and gates withdraw(address,uint256) and the function at 0x1f354fb5 by CALLER (0x07ee, 0x0b3a). The contract also holds Uniswap v4 PoolManager and USDC as immutables and has unlockCallback and takerControl(bytes32,uint256). There is no setter for the owner: replacing it needs a new contract.

### Checks

- eth_getCode at block 26,590,000: 7,021 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x1dca3952c1fec91c2fafb2e2209e55150af80d05
- Sourcify/Blockscout for 0xf4a5c6dd21546ee0795ccbf52f9114f5f7a5ea9f: not verified
- value at block 26,590,000: 0.00 ETH + 1 priced token = $9
- Ruled out: an ERC-1271 fallback to the owner's code (the recovered address is compared directly); a fixed gas amount (the recovery forwards GAS).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the bytecode (task #533, rows 101-200 of the post-snapshot rows of #527).

### Questions

- What the ERC-1271 answer is used for (the code carries a Textile wallet-control sign-in text) was not read.
