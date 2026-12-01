---
id: contract-b141f554-bitget-swap-router-signer
format: 2
title: Paused Bitget router trusts one ECDSA signer; its operator or owner can fix it
status: candidate
severity: LOW
justification: Forging needs the relayer key too; the router is paused and the operator or owner Safe controls it.
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb141f554188cf306fde443f6e991949636f80e49'
  code: decompiled
  code_url: code/0xaa18bd1ff2d2152bcf6540efba76808a1b2a2b6238d5818b751ee3d23166c759.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 170
impact: funds-loss
action: Keep the router paused, and have the vault revoke its USDT allowance to the router.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0xb141f554188cf306fde443f6e991949636f80e49'
  has: 60015afa
  says: the code calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: signer
  call: '0xb141f554188cf306fde443f6e991949636f80e49'
  fn: signer()(address)
  is: '0x28d50aee9e03365b32fd600bb6c2160ee10bc215'
  says: the stored signer
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x28d50aee9e03365b32fd600bb6c2160ee10bc215'
  is: empty
  says: the signer has no code
  for:
  - what
- id: paused
  call: '0xb141f554188cf306fde443f6e991949636f80e49'
  fn: paused()(bool)
  is: 'true'
  says: the router is paused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operator
  call: '0xb141f554188cf306fde443f6e991949636f80e49'
  fn: operator()(address)
  is: '0x5db8606f2927e7173b3cab5a4c512d9f00bbf193'
  says: the operator
  for:
  - evidence-1
- id: opnonce
  nonce: '0x5db8606f2927e7173b3cab5a4c512d9f00bbf193'
  min: 105
  says: the operator has sent transactions
  for:
  - notes
- id: unpauseop
  call: '0xb141f554188cf306fde443f6e991949636f80e49'
  from: '0x5db8606f2927e7173b3cab5a4c512d9f00bbf193'
  data: '0x3f4ba83a'
  is: 0x
  says: the operator can unpause
  for:
  - evidence-2
  - justification
- id: unpauseanyone
  call: '0xb141f554188cf306fde443f6e991949636f80e49'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x3f4ba83a'
  reverts: true
  says: another address cannot unpause
  for:
  - evidence-2
  - justification
- id: owner
  call: '0xb141f554188cf306fde443f6e991949636f80e49'
  fn: owner()(address)
  is: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  says: the owner
  for:
  - evidence-1
- id: threshold
  call: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner Safe needs 3 signatures
  for:
  - justification
- id: manageowner
  call: '0xb141f554188cf306fde443f6e991949636f80e49'
  from: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  is: 0x
  says: the owner can replace the signer
  data: '0x9203aa50000000000000000000000000000000000000000000000000000000000000dead'
  for:
  - notes
- id: manageanyone
  call: '0xb141f554188cf306fde443f6e991949636f80e49'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: nobody else can replace the signer
  data: '0x9203aa50000000000000000000000000000000000000000000000000000000000000dead'
  for:
  - notes
- id: vault
  call: '0xb141f554188cf306fde443f6e991949636f80e49'
  fn: vault()(address)
  is: '0x11235534a66a33c366b84933d5202c841539d1c9'
  says: the vault
  for:
  - action
- id: vaulttoken
  call: '0xb141f554188cf306fde443f6e991949636f80e49'
  fn: vaultToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the vault token is USDT
  for:
  - action
- id: allow
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: allowance(address,address)(uint256)
  args:
  - '0x11235534a66a33c366b84933d5202c841539d1c9'
  - '0xb141f554188cf306fde443f6e991949636f80e49'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the vault's USDT allowance to the router is unlimited
  for:
  - action
  - what
- id: vaultbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x11235534a66a33c366b84933d5202c841539d1c9'
  is: '586957'
  says: the vault holds 0.586957 USDT
  for:
  - what
- id: setopowner
  call: '0xb141f554188cf306fde443f6e991949636f80e49'
  from: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  data: '0xb3ab15fb000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: the owner Safe can replace the operator
  for:
  - justification
- id: setopanyone
  call: '0xb141f554188cf306fde443f6e991949636f80e49'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xb3ab15fb000000000000000000000000000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot replace the operator
  for:
  - justification
- id: relvault
  call: '0xb141f554188cf306fde443f6e991949636f80e49'
  fn: isRelayer(address)(bool)
  args:
  - '0x11235534a66a33c366b84933d5202c841539d1c9'
  is: 'true'
  says: the vault account is a relayer
  for:
  - justification
  - what
- id: reldead
  call: '0xb141f554188cf306fde443f6e991949636f80e49'
  fn: isRelayer(address)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  is: 'false'
  says: another address is not a relayer
  for:
  - what
- id: relsigner
  call: '0xb141f554188cf306fde443f6e991949636f80e49'
  fn: isRelayer(address)(bool)
  args:
  - '0x28d50aee9e03365b32fd600bb6c2160ee10bc215'
  is: 'false'
  says: the signer is not a relayer
  for:
  - what
- id: vaultcode
  code: '0x11235534a66a33c366b84933d5202c841539d1c9'
  is: empty
  says: the vault/relayer account has no code
  for:
  - what
- id: vaultnonce
  nonce: '0x11235534a66a33c366b84933d5202c841539d1c9'
  min: 132454
  says: the vault/relayer account has sent transactions, so its public key is exposed
  for:
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review22)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: r-b141f554-3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4), rewritten after PR #88''s verifier: the vault-funded order path checks
    the caller is a relayer before ecrecover, and the vault account is the only relayer found, so forging needs
    the vault''s key as well as the signer''s, reaching its 0.59 USDT while the router is paused; the operator or
    the owner Safe (setOperator) decides whether it runs and the Safe can replace the signer: LOW. Re-rated MEDIUM
    to LOW. Refuter agreed.'
related: []
---

## What happens

This router pays orders when an ECDSA signature recovers to its stored signer, an account with no code. Vault-funded orders also need a relayer caller; the relayer is the vault account, a plain account that has signed. Forging both keys reaches the vault's USDT, 0.59 USDT; the router is paused.

## Evidence

- The [router code](https://etherscan.io/address/0xb141f554188cf306fde443f6e991949636f80e49#code) calls the ecrecover precompile and stores signer, operator and owner.
- [paused](https://etherscan.io/address/0xb141f554188cf306fde443f6e991949636f80e49#readContract) is true; unpause reverts from any address other than the operator.

## Reviewer notes

### Mechanism

Unverified code; read from the decompiler and the disassembly. Every order function requires the Pausable flag clear and a reentrancy guard. User orders require the caller to be the order's user and pull that caller's own tokens. The vault-funded functions (decompiler: bd8049ea, f8e97905) first require isRelayer(msg.sender) (error 0x86db3e42), then call ecrecover and compare with the stored signer before pulling from the vault. The only relayer found is the vault EOA itself, so a quantum attacker needs its key as well as the signer's; with the vault key alone it could already move the vault's USDT. pause/unpause need the operator; the owner Safe (3 of 5) can set a new operator (setOperator 0xb3ab15fb) or a new signer (manageSigner).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: rating MEDIUM: one known operator already keeps the forgeable path off by a setting (the pause), and the owner Safe can replace the signer.
- Ruled out: funds in the router itself: it holds no ETH and 0.070874 USDT, which only the rescue path moves.
- Ruled out: a forged signer alone paying out of the vault: the vault-funded functions also require a relayer caller.

### Questions

- Which accounts hold the relayer role (isRelayer) besides the vault 0x11235534a66a33c366b84933d5202c841539d1c9, and which other tokens has the vault approved to the router? Needs this router's relayer-set events and the vault's Approval logs with this spender.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
