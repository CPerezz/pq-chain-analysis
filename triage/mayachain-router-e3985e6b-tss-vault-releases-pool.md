---
id: mayachain-router-e3985e6b-tss-vault-releases-pool
format: 2
title: MAYAChain router releases ERC-20 pool on one vault key
status: candidate
severity: MEDIUM
justification: One secp256k1 vault key authorises every ERC-20 release from the router; the fix needs a network move to PQ keys.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-11
block: 26610000
contract:
  address: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  name: "MAYAChain_Router"
  project: mayachain
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe3985e6b61b814f7cdb188766562ba71b446b46d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 398028
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move MAYAChain vault signing to post-quantum keys, or gate the router's spending on a post-quantum threshold proof.
evidence_level: source
checks:
- id: transferout-decrement
  source: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  file: MAYAChain_Router.sol
  line: 102
  has: "_vaultAllowance[msg.sender][asset] -= amount; // Reduce allowance"
  says: transferOut spends the caller's vault allowance, and nothing else gates the spend
  for:
  - evidence-1
  - justification
  - what
- id: transferout-fn
  source: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  file: MAYAChain_Router.sol
  line: 93
  has: function transferOut(address payable to, address asset, uint amount, string memory memo) public payable nonReentrant {
  says: any caller can call transferOut for any recipient
  for:
  - evidence-1
  - what
- id: deposit-credit
  source: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  file: MAYAChain_Router.sol
  line: 72
  has: "_vaultAllowance[vault][asset] += safeAmount; // Credit to chosen vault"
  says: deposits credit the chosen vault with the transferred amount
  for:
  - evidence-2
  - what
- id: managed-comment
  source: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  file: MAYAChain_Router.sol
  line: 16
  has: "// MAYAChain_Router is managed by MAYAChain Vaults"
  says: the router trusts MAYAChain's vault keys, and the verified source names the team
  for:
  - what
  - project
- id: vault-allowance
  call: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  fn: vaultAllowance(address,address)(uint256)
  args: ["0xfab1eb69ff4aec9b32456c8f154d65e0b7836732", "0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48"]
  is: 97264764756
  says: a vault key that signs today can spend 97,264 USDC of the pool
  for:
  - evidence-2
- id: vault-tx
  tx: "0x4f69f9ee6da571f6d3e1e44cacb6950d5765e4d692bbb330f7a0cbfbff581642"
  to: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  ok: true
  says: a vault key called transferOut on the router shortly before the block
  for:
  - evidence-3
- id: vault-nonce
  nonce: "0xfab1eb69ff4aec9b32456c8f154d65e0b7836732"
  min: 1
  says: the vault key that signs today has signed on chain
  for:
  - evidence-1
- id: vault-code
  code: "0xfab1eb69ff4aec9b32456c8f154d65e0b7836732"
  is: empty
  says: the vault is a plain key, so its authorisation is one secp256k1 signature
  for:
  - justification
- id: no-owner
  selector: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  fn: owner()
  absent: true
  says: the router has no owner function
  for:
  - admin
- id: no-transferownership
  selector: "0xe3985e6b61b814f7cdb188766562ba71b446b46d"
  fn: transferOwnership(address)
  absent: true
  says: the router has no way to change an owner
  for:
  - admin
sources:
- who: "skylenet:T-01a268c2-8e03-7394-b5ce-8eb9bf3152e4"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Users deposit ERC-20 into this router for MAYAChain swaps; the tokens stay in its pool until a Maya vault key calls transferOut, which spends the caller's deposit credit with no other check. Whoever holds that one secp256k1 key, or recovers it from public data, moves the pool to any address.

## Evidence

- [transferOut spends the vault allowance](https://etherscan.io/address/0xe3985e6b61b814f7cdb188766562ba71b446b46d#code) with no check beyond the caller's deposit credit.
- [A vault key that signs today holds live allowance](https://etherscan.io/address/0xe3985e6b61b814f7cdb188766562ba71b446b46d#code) over USDC and USDT in the pool.
- [A recent transfer out](https://etherscan.io/tx/0x4f69f9ee6da571f6d3e1e44cacb6950d5765e4d692bbb330f7a0cbfbff581642) came from that vault key shortly before the block.

## Reviewer notes

### Mechanism

deposit (line 63) pulls the asset from the depositor and credits _vaultAllowance[vault][asset] (line 72); ETH deposits are forwarded straight to the vault. transferOut (line 93) is callable by anyone: for ERC-20 it decrements _vaultAllowance[msg.sender][asset] (line 102) and transfers to any recipient (line 103); for ETH it sends msg.value with no allowance check at all. transferAllowance (line 80) and _adjustAllowances move credits between vaults. The file has no owner, admin or setter (owner() and transferOwnership() selectors absent from the code); its header says the router "is managed by MAYAChain Vaults" (line 16). Maya's vault keys are plain secp256k1 EOAs: key 0xfab1eb69ff4aec9b32456c8f154d65e0b7836732 (nonce 3,195, empty code) called transferOut at block 26,609,978 (tx 0x4f69f9ee…), and the Maya team's inbound_addresses names this router for the ETH chain, whose inbound vault is 0xa318a98d31af449f9fbfa55189ddecf26512c0a0. A quantum attacker who recovers a vault key from its on-chain signatures calls transferOut directly and drains whatever allowance the vaults hold. The pool holds $398k; key 0xfab1eb69…'s allowance covers USDC 97,264 and USDT 12,275 of it. The fix is on MAYAChain's side: the network would have to sign with post-quantum keys or release through a contract verifying a post-quantum threshold signature.

### Checks

- Header facts from the scaffold at block 26,610,000; holdings re-read by the scaffold (0.00 ETH + 4 priced tokens = $398,028).
- vaultAllowance read for key 0xfab1eb69… at the block: USDT 12,275,057,937, USDC 97,264,764,756; DAI and WBTC 0.
- The Maya team API (mayanode inbound_addresses) named the router and the inbound vault 0xa318a98d… while filing; that read is not pinned, so the card's checks rest on the verified source and the on-chain reads.
- Ruled out: the router itself has no pause, no admin and no signature check; the only gate on ERC-20 release is the caller's allowance.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26610000.
- 2026-12-12: judgment written from verified source and reads at the block.
