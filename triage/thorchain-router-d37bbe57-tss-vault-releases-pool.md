---
id: thorchain-router-d37bbe57-tss-vault-releases-pool
format: 2
title: THORChain router releases ERC-20 pool on one vault key
status: candidate
severity: MEDIUM
justification: One secp256k1 vault key authorises every ERC-20 release from the router; the fix needs a network move to PQ keys.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-11
block: 26610000
contract:
  address: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  name: "THORChain_Router"
  project: thorchain
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 6649933
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move THORChain vault signing to post-quantum keys, or gate the router's spending on a post-quantum threshold proof.
evidence_level: source
checks:
- id: transferout-decrement
  source: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  file: THORChain_Router.sol
  line: 116
  has: "_vaultAllowance[msg.sender][asset] -= amount; // Reduce allowance"
  says: transferOut spends the caller's vault allowance, and nothing else gates the spend
  for:
  - evidence-1
  - justification
  - what
- id: transferout-fn
  source: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  file: THORChain_Router.sol
  line: 107
  has: function transferOut(address payable to, address asset, uint amount, string memory memo) public payable nonReentrant {
  says: any caller can call transferOut for any recipient
  for:
  - evidence-1
  - what
- id: deposit-credit
  source: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  file: THORChain_Router.sol
  line: 85
  has: "_vaultAllowance[vault][asset] += safeAmount; // Credit to chosen vault"
  says: deposits credit the chosen vault with the transferred amount
  for:
  - evidence-2
  - what
- id: managed-comment
  source: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  file: THORChain_Router.sol
  line: 21
  has: "// THORChain_Router is managed by THORChain Vaults"
  says: the router trusts THORChain's vault keys
  for:
  - what
- id: vault-allowance
  call: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  fn: vaultAllowance(address,address)(uint256)
  args: ["0x3ddae0f14c1d6432226eb1ac0398ef8c0e0176dd", "0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48"]
  is: 599188013974
  says: the current vault key can spend 599,188 USDC of the pool
  for:
  - evidence-2
- id: vault-tx
  tx: "0x2d2b6aa046e48121cb0b365fcf966207cc3b30efc8526f79dbc4debffde96158"
  to: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  ok: true
  says: the current vault key moved tokens out of the router shortly before the block
  for:
  - evidence-3
- id: vault-nonce
  nonce: "0x3ddae0f14c1d6432226eb1ac0398ef8c0e0176dd"
  min: 1
  says: the current ETH vault key has signed on chain
  for:
  - evidence-1
- id: vault-code
  code: "0x3ddae0f14c1d6432226eb1ac0398ef8c0e0176dd"
  is: empty
  says: the vault is a plain key, so its authorisation is one secp256k1 signature
  for:
  - justification
- id: no-owner
  selector: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  fn: owner()
  absent: true
  says: the router has no owner function
  for:
  - admin
- id: no-transferownership
  selector: "0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146"
  fn: transferOwnership(address)
  absent: true
  says: the router has no way to change an owner
  for:
  - admin
- id: thornode-router
  ref: https://gitlab.com/thorchain/thornode/-/blob/1b6ae3ba2610c2cdb03fabe6b031f2f940e68fd9/x/thorchain/router_upgrade_info.go
  says: thornode names this address as the Ethereum router of the THORChain network
  for:
  - project
sources:
- who: "skylenet:T-01a268c2-8e03-7394-b5ce-8eb9bf3152e4"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Users deposit ERC-20 into this router for THORChain swaps; the tokens stay in its pool until a THORChain vault key calls transferOut, which spends the caller's deposit credit with no other check. Whoever holds that one secp256k1 key, or recovers it from public data, moves the pool to any address.

## Evidence

- [transferOut spends the vault allowance](https://etherscan.io/address/0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146#code) with no check beyond the caller's deposit credit.
- [The current vault key holds live allowance](https://etherscan.io/address/0xd37bbe5744d730a1d98d8dc97c42f0ca46ad7146#code) over USDC, USDT, DAI and WBTC in the pool.
- [A recent transfer out](https://etherscan.io/tx/0x2d2b6aa046e48121cb0b365fcf966207cc3b30efc8526f79dbc4debffde96158) came from the same vault key shortly before the block.

## Reviewer notes

### Mechanism

deposit (line 71) pulls the asset from the depositor and credits _vaultAllowance[vault][asset] (line 85); ETH deposits are forwarded straight to the vault. transferOut (line 107) is callable by anyone: for ERC-20 it decrements _vaultAllowance[msg.sender][asset] (line 116) and transfers to any recipient (line 117); for ETH it sends msg.value with no allowance check at all. returnVaultAssets (line 145) and _adjustAllowances (lines 175-178) move credits between vaults. The file has no owner, admin or setter (owner() and transferOwnership() selectors absent from the code); its header says the router "is managed by THORChain Vaults" (line 21). THORChain's vault keys are plain secp256k1 EOAs: the current ETH inbound vault 0x3ddae0f14c1d6432226eb1ac0398ef8c0e0176dd (nonce 11,221, empty code) called transferOut at block 26,498,917 (tx 0x2d2b6aa0…). A quantum attacker who recovers that key from its thousands of on-chain signatures calls transferOut directly and drains whatever allowance the vaults hold. The pool holds $6.65M; the current key's allowance covers about $1.25M of it (USDC 599,188, USDT 140,226, DAI 77,999, WBTC 5.83; RUNE and WETH allowances are 0) — the rest sits under older vault keys that churned out. The fix is on THORChain's side: the network would have to sign with post-quantum keys or release through a contract verifying a post-quantum threshold signature.

### Checks

- Header facts from the scaffold at block 26,610,000; holdings re-read by the scaffold (0.00 ETH + 15 priced tokens = $6,649,933).
- vaultAllowance read for the current vault at the block: USDT 140,226,339,318, USDC 599,188,013,974, DAI 77,998,580,691,942,097,228,697, WBTC 583,453,185; RUNE and WETH 0.
- The THORChain team API (thornode inbound_addresses) was unreachable while filing; the current vault and its live use rest on the transferOut transaction and the allowance reads instead.
- Ruled out: the router itself has no pause, no admin and no signature check; the only gate on ERC-20 release is the caller's allowance.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26610000.
- 2026-12-12: judgment written from verified source and reads at the block.
