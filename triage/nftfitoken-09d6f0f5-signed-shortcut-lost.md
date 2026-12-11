---
id: nftfitoken-09d6f0f5-signed-shortcut-lost
format: 2
title: NFTfi holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c"
  name: "NFTfiToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders that move their accounts to real code to approve spenders with a direct approve call.
evidence_level: source
checks:
- id: code
  code: '0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c'
  is: contract
  bytes: 4297
  says: the address runs a contract of 4,297 bytes
  for:
  - notes
- id: token-name
  call: '0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c'
  fn: name()(string)
  is: 'NFTfi'
  says: the token's name on chain is NFTfi
  for:
  - what
  - notes
- id: supply
  call: '0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c'
  fn: totalSupply()(uint256)
  is: '2000000000000000000000000000'
  says: the token has a supply of 2 billion NFTFI (18 decimals), whose approvals belong to its holders
  for:
  - whose
  - notes
- id: no-mint
  selector: '0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c'
  fn: mint(address,uint256)
  absent: true
  says: the code has no mint function
  for:
  - notes
- id: no-owner
  selector: '0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - notes
- id: permit-sel
  selector: '0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - what
- id: no-1271
  bytecode: '0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-oz
  bytecode: '0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c'
  has: 0b135d3f
  absent: true
  says: the shifted ERC-1271 selector is absent too
  for:
  - what
- id: src-name
  source: '0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c'
  file: contracts/NFTfiToken.sol
  line: 15
  has: contract NFTfiToken is ERC20Permit
  says: the verified source names the contract and makes it an ERC20Permit token
  for:
  - what
  - notes
- id: src-permit
  source: '0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 64
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with OpenZeppelin ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: src-approve
  source: '0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-ok
  call: '0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000bb0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ca5dc3f9618edbc9a09f24f17d344839e5c8bc4a971c23f5c8e45dcb5c02c2033008094e657fdbcc672f67a608a74d158d5bdd5a527378cf3ce70361069a86c16'
  is: 0x
  says: a permit signed by the owner's own key (a throwaway key, owner 0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a) is accepted
  for:
  - evidence-1
  - what
- id: permit-wrong-owner
  call: '0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  - '99999999999'
  - '28'
  - '0xa5dc3f9618edbc9a09f24f17d344839e5c8bc4a971c23f5c8e45dcb5c02c2033'
  - '0x008094e657fdbcc672f67a608a74d158d5bdd5a527378cf3ce70361069a86c16'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature for another owner is refused: permit compares the recovered address with the owner'
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '1'
  from: '0x00000000000000000000000000000000000000aa'
  is: 'true'
  says: a holder can approve directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: "skylenet:T-01a262f8"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related:
- simpleerc20-28b43365-signed-shortcut-lost
---

## What happens

The NFTfi token lets a holder approve a spender by a signed permit or by a direct approve call. Permit accepts only an ECDSA signature that recovers the owner named in the call; it never asks an account with code. A holder whose account takes real code loses permit but keeps approve.

## Evidence

- In the [verified source](https://etherscan.io/address/0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c#code), permit recovers the signer with ECDSA and requires it to equal the owner; a call accepts the owner's own signature and refuses it for another owner.
- The same [source](https://etherscan.io/address/0x09d6f0f5a21f5be4f59e209747e2d07f50bc694c#code) has approve, which sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Verified OpenZeppelin 4.9-style ERC20 with ERC20Permit (name NFTfi, symbol NFTFI, 18 decimals, supply 2 billion NFTFI). permit (0xd505accf) checks the deadline, hashes the EIP-2612 struct under the domain separator, recovers the signer with ECDSA.recover and requires it to equal owner, else reverts 'ERC20Permit: invalid signature'. A permit signed by a throwaway key for its own address succeeds in an eth_call at the block; the same signature for another owner reverts. approve (0x095ea7b3) sets the caller's allowance with no signature and returns true. Under EIP-8151 the recovery fails for an owner with real code, so permit reverts for it while approve still works; an EIP-7702 delegation still recovers.

### Checks

- Found in XATU canonical_execution_contracts with a runtime code hash of the parent card's family; eth_getCode at block 26,438,999: 4,297 bytes, keccak 0x2ddc854b…, permit and approve selectors present, as in that family. The hash differs from the parent's.
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; no owner, mint or other admin selector; the supply was minted once in the constructor and nobody can mint more.
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0 (the scaffold's reading).
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x0b135d3f occurs in the runtime code.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile with the remaining gas.
- Ruled out: a signature another party holds and the contract rechecks later: a permit is used at once and only sets an allowance the holder can also set directly.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-11: judgment written from the parent card's code family, every fact re-read at this address.
