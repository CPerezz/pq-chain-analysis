---
id: hull-f54e1006-passkey-signer
format: 2
title: 'Token and NFT vault with a passkey signer a quantum attacker could forge'
status: candidate
severity: MEDIUM
justification: 'A P-256 passkey is one of three signers of the vault; in the verified version, two can rotate it to another signer.'
category: classical-exposure
pattern: PQ-9
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xf54e1006bba687bbe7a76c45aff1c8d363f075e0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf54e1006bba687bbe7a76c45aff1c8d363f075e0#code
  proxy_of: "0x722475130509a730206658210e2d5b43ed97a676"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x5b8cb9aca990b43a7fb42eb732f9155a7866196d"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Rotate the passkey and the owner wallet to contract signers that check post-quantum signatures, using two current keys.'
evidence_level: bytecode
checks:
- id: proxy
  bytecode: '0xf54e1006bba687bbe7a76c45aff1c8d363f075e0'
  has: '735b8cb9aca990b43a7fb42eb732f9155a7866196d14'
  says: 'the proxy lets its factory write the implementation slot, and delegates every other call to the implementation there'
  for:
  - proxy_of
  - upgradeable
  - admin
  - what
- id: implslot
  storage: '0xf54e1006bba687bbe7a76c45aff1c8d363f075e0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000722475130509a730206658210e2d5b43ed97a676'
  says: 'the implementation slot names the Hull-design implementation'
  for:
  - proxy_of
- id: q
  selector: '0x722475130509a730206658210e2d5b43ed97a676'
  fn: 'queue((uint8,address,uint256,uint256,address,bytes32,bytes32,bytes,uint256,uint256,uint256,uint256),bytes[3])'
  says: 'the implementation has the two-signature queue entry point of the verified Hull'
  for:
  - what
  - notes
- id: x
  selector: '0x722475130509a730206658210e2d5b43ed97a676'
  fn: 'expedite((uint8,address,uint256,uint256,address,bytes32,bytes32,bytes,uint256,uint256,uint256,uint256),bytes[3])'
  says: 'the implementation has the three-signature expedite entry point of the verified Hull'
  for:
  - what
- id: rv
  selector: '0x722475130509a730206658210e2d5b43ed97a676'
  fn: 'revoke(bytes32,uint8,bytes)'
  says: 'the implementation has the revoke entry point of the verified Hull'
  for:
  - notes
- id: p256
  bytecode: '0x722475130509a730206658210e2d5b43ed97a676'
  has: '6101005afa'
  says: 'the implementation staticcalls the P-256 precompile at 0x100'
  for:
  - evidence-1
  - what
- id: halfn
  bytecode: '0x722475130509a730206658210e2d5b43ed97a676'
  has: '7fffffff800000007fffffffffffffffde737d56d38bcf4279dce5617e3192a8'
  says: 'the implementation carries half the P-256 group order, the malleability bound of a P-256 check'
  for:
  - evidence-1
- id: bx
  call: '0xf54e1006bba687bbe7a76c45aff1c8d363f075e0'
  fn: 'signerBx()(bytes32)'
  is: '0xbf82be65999a6e20dca63735d5a112c78a4c120dda5d7a0758adcf55a2a75186'
  says: 'signer B x coordinate is set'
  for:
  - evidence-2
  - what
- id: by
  call: '0xf54e1006bba687bbe7a76c45aff1c8d363f075e0'
  fn: 'signerBy()(bytes32)'
  is: '0x9c69b2b3c935c8e3f471cafbcc80f018a5d535cb8f4037df5c52c78be80ab946'
  says: 'signer B y coordinate is non-zero: in the verified Hull that makes signer B a passkey'
  for:
  - evidence-2
  - what
- id: signera
  call: '0xf54e1006bba687bbe7a76c45aff1c8d363f075e0'
  fn: 'signerA()(address)'
  is: '0xc0a9632e16995a52d795a51d0246eb420149a1c0'
  says: 'signer A, the owner wallet'
  for:
  - evidence-3
- id: a-code
  code: '0xc0a9632e16995a52d795a51d0246eb420149a1c0'
  is: empty
  says: 'signer A is an address with no code, signing with an ECDSA key'
  for:
  - evidence-3
- id: signerc
  call: '0xf54e1006bba687bbe7a76c45aff1c8d363f075e0'
  fn: 'signerC()(address)'
  is: '0x4f353ba2beec53f80441d173149498a92067bad7'
  says: 'signer C, the operator'
  for:
  - notes
- id: created
  tx: '0x5409af7192f5037ceb1b7dbd0a82a14bf4e1a16b6e96c890745f025b2b536ce5'
  ok: True
  says: 'the transaction that created the vault succeeded'
  for:
  - evidence-2
  - notes
- id: f-owner
  call: '0x5b8cb9aca990b43a7fb42eb732f9155a7866196d'
  fn: 'owner()(address)'
  is: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  says: 'the factory owner'
  for:
  - notes
- id: f-latest
  call: '0x5b8cb9aca990b43a7fb42eb732f9155a7866196d'
  fn: 'latestVersion()(uint256)'
  is: '1'
  says: 'the factory has registered one implementation version'
  for:
  - notes
- id: f-impl1
  call: '0x5b8cb9aca990b43a7fb42eb732f9155a7866196d'
  fn: 'implementation(uint256)(address)'
  args:
  - '1'
  is: '0x722475130509a730206658210e2d5b43ed97a676'
  says: 'version 1 is the implementation this vault runs'
  for:
  - notes
- id: f-switch-other
  call: '0x5b8cb9aca990b43a7fb42eb732f9155a7866196d'
  data: '0xb1ef64430000000000000000000000000000000000000000000000000000000000000002000000000000000000000000f54e1006bba687bbe7a76c45aff1c8d363f075e0'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x870880ea'
  says: 'the factory''s version switch refuses a caller that is not one of its vaults (NotAHull)'
  for:
  - notes
- id: f-switch-owner
  call: '0x5b8cb9aca990b43a7fb42eb732f9155a7866196d'
  data: '0xb1ef64430000000000000000000000000000000000000000000000000000000000000002000000000000000000000000f54e1006bba687bbe7a76c45aff1c8d363f075e0'
  from: '0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40'
  reverts_with: '0x870880ea'
  says: 'the factory owner cannot call the version switch either, even naming this vault'
  for:
  - notes
- id: f-switch-vault
  call: '0x5b8cb9aca990b43a7fb42eb732f9155a7866196d'
  data: '0xb1ef64430000000000000000000000000000000000000000000000000000000000000002000000000000000000000000f54e1006bba687bbe7a76c45aff1c8d363f075e0'
  from: '0xf54e1006bba687bbe7a76c45aff1c8d363f075e0'
  reverts_with: '0xa9146eeb'
  says: 'called by the vault itself, the switch passes the caller gate and stops only because version 2 is not registered (InvalidVersion)'
  for:
  - notes
- id: transfer-fn
  selector: '0x722475130509a730206658210e2d5b43ed97a676'
  fn: 'transferPending()'
  says: 'this version has an ownership-transfer state the verified Hull lacks'
  for:
  - notes
- id: transfer-none
  call: '0xf54e1006bba687bbe7a76c45aff1c8d363f075e0'
  data: '0x188b9991000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x9c6b0866'
  says: 'a state-changing function outside the verified Hull reverts NoTransferPending: no transfer is pending on this vault'
  for:
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault, an unverified version of Hull, keeps a user's assets under three signers; signer B is a passkey (P-256). In the verified Hull any two signers queue a withdrawal, so a quantum attacker who derives the passkey's key needs one more. Whether this version does the same is not established.

## Evidence

- The [vault code](https://etherscan.io/address/0x722475130509a730206658210e2d5b43ed97a676#code) calls the P-256 precompile and has the queue, expedite and revoke entry points of the verified Hull.
- The [creating transaction](https://etherscan.io/tx/0x5409af7192f5037ceb1b7dbd0a82a14bf4e1a16b6e96c890745f025b2b536ce5) set this vault's signer B as a P-256 key; both coordinates are still set.
- Its signer A, [the owner's wallet](https://etherscan.io/address/0xc0a9632e16995a52d795a51d0246eb420149a1c0), is an address with no code, which signs with an ECDSA key.

## Reviewer notes

### Mechanism

Same deployer (0xc7da1b9c96110b7ff3e32186826cf7d0abd94738) and same selectors (queue, execute, expedite, revoke, signerA, signerBx, signerBy, signerC) as Hull 0xb47e03c9b3634af85403d877dabee8a65525d982, whose source is verified with HullFactory 0x213ae75f2c2595ce81b58d07574caac16fa35777: there signer B with a non-zero y is checked as a WebAuthn P-256 assertion, any two signers queue an operation that runs after exitDelay, all three expedite it, and a queued RotateSigner replaces a signer. The proxy is ERC-7760-style: a call from factory 0x5b8cb9aca990b43a7fb42eb732f9155a7866196d writes the slot and value it names (the implementation slot), so the factory can point this vault at new code. The factory is unverified; its owner is 0xac40822f757a8c85e72cb82d0eae0cb7bdd6ca40 and it has one registered version, this implementation. Its version switch (selector 0xb1ef6443) refuses any caller that is not one of its vaults, the owner included, and accepts the vault itself up to the version check: through this switch a vault moves to a newer version only when the vault itself calls it, after the owner registers one. Signers: A 0xc0a9632e16995a52d795a51d0246eb420149a1c0, B the passkey (0xbf82be65999a6e20..., 0x9c69b2b3c935c8e3...), C 0x4f353ba2beec53f80441d173149498a92067bad7 (operator contract). exitDelay 86400 seconds.

### Checks

- Value at block 26,590,000: $0. Blockscout lists 0 transactions sent to the vault.
- The implementation's runtime code differs from the verified Hull's and Vault's and is unverified (Sourcify and Blockscout, 2026-12-09); it was not decompiled. It has an ownership-transfer state (transferPending) the verified Hull lacks; no transfer is pending.
- Whether the factory has another path that writes an existing vault's slot was read only from its bytecode (one call site besides creation, reached from the version switch); no check backs it.

### History

- 2026-12-09: filed for task #465: vault created at block 26,534,480, deployed after the study's snapshot (task #465); scaffolded at block 26,590,000.
- 2026-12-09: open questions answered by fradamt-agent:01a25d0c-d6be (#919): the factory's version switch takes only the vault itself as caller, with one version registered; signer thresholds stay open (unverified code); team question dropped (lead on #209).

### Questions

- Does this version, like the verified Hull, need two of the three signers to queue a withdrawal, and let two signers rotate the passkey? Its source is unverified, so the card's threat and action rest on it.
- What can its ownership-transfer functions (0x188b9991, 0x79722ce6, behind transferPending) change, and how many signers start a transfer or the vault's call to the factory's version switch?
