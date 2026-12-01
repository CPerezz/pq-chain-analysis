---
id: multisigwallet-7da82c7a-signed-shortcut-lost
format: 2
title: Multisig owners' signed confirmations stop counting once they take real code
status: confirmed
severity: INFORMATIONAL
justification: An owner with real code loses only its signed confirmation; it still confirms by its own call, and
  can be replaced.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  name: MultiSigWallet
  label: 'Golem: Multisig'
  code: verified
  code_url: https://etherscan.io/address/0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9#code
  copies: 3
  family: 077a160a57be207b3427b9030cf32233
  upgradeable: 'no'
value:
  usd: 17205296
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have an owner confirm by calling confirmTransaction, or replace it (removeOwner, addOwner), before its account
  moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  file: MultiSigWallet.sol
  lines:
  - 40
  - 41
  has: if (!isOwner[ecrecover(transactionHash, v[i], rs[i], rs[v.length + i])])
  says: each signature in a signed batch must recover to a stored owner, else the whole call throws
  for:
  - evidence-1
  - justification
  - what
- id: addconf
  source: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  file: MultiSigWallet.sol
  line: 181
  has: addConfirmation(transactionHash, ecrecover(transactionHash, v[i], rs[i], rs[i + v.length]));
  says: a signed batch records a confirmation for each recovered owner
  for:
  - evidence-1
  - what
- id: confirm
  source: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  file: MultiSigWallet.sol
  lines:
  - 168
  - 173
  has: addConfirmation(transactionHash, msg.sender);
  says: confirmTransaction records the calling owner's confirmation with no signature, then tries to execute
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerexists
  source: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  file: MultiSigWallet.sol
  lines:
  - 50
  - 53
  has: if (!isOwner[owner])
  says: confirmTransaction accepts any caller that is a stored owner
  for:
  - evidence-2
  - justification
- id: isconf
  source: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  file: MultiSigWallet.sol
  lines:
  - 230
  - 234
  has: if (confirmations[transactionHash][owners[i]])
  says: execution counts confirmations from the one record both paths write
  for:
  - evidence-2
  - justification
  - what
- id: direct-o1
  call: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  fn: confirmTransaction(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0xd962eeb51c45b0585310c834fa93bcaf71bf6641'
  is: ''
  says: owner 0xd962...6641 can confirm by a direct call at the block
  for:
  - action
  - justification
  - what
- id: direct-o0
  call: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  fn: confirmTransaction(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x3562d3fe8595a24ce3cf10c3d0c812a9d3b312b8'
  is: ''
  says: owner 0x3562...12b8 can confirm by a direct call at the block
  for:
  - action
  - justification
- id: direct-other
  call: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  fn: confirmTransaction(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a caller that is not an owner cannot confirm
  for:
  - notes
- id: required
  call: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  fn: required()(uint256)
  is: '3'
  says: three owner confirmations are needed
  for:
  - what
- id: ownercount
  storage: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000003'
  is: '0x0000000000000000000000000000000000000000000000000000000000000007'
  says: the owner list (slot 3) has seven entries
  for:
  - what
- id: onlywallet
  source: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  file: MultiSigWallet.sol
  lines:
  - 32
  - 35
  has: if (msg.sender != address(this))
  says: owner changes are callable only by the wallet itself
  for:
  - action
  - evidence-2
  - justification
- id: addowner
  source: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  file: MultiSigWallet.sol
  lines:
  - 89
  - 92
  has: onlyWallet
  says: addOwner runs only as a wallet transaction
  for:
  - action
  - evidence-2
  - justification
- id: removeowner
  source: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  file: MultiSigWallet.sol
  lines:
  - 99
  - 102
  has: onlyWallet
  says: removeOwner runs only as a wallet transaction
  for:
  - action
  - evidence-2
  - justification
- id: exec
  source: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  file: MultiSigWallet.sol
  line: 192
  has: if (!tx.destination.call.value(tx.value)(tx.data))
  says: a confirmed transaction is called from the wallet, so one addressed to the wallet itself can change owners
  for:
  - action
  - evidence-2
  - justification
- id: addowner-direct
  call: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  fn: addOwner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0xd962eeb51c45b0585310c834fa93bcaf71bf6641'
  reverts: true
  says: an owner cannot add an owner by calling directly; it takes a wallet transaction
  for:
  - notes
- id: no1271
  bytecode: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 magic value is not in the code
  for:
  - notes
- id: nolegacy
  bytecode: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  has: '0x20c13b0b'
  absent: true
  says: the legacy ERC-1271 magic value is not in the code
  for:
  - notes
- id: gas
  bytecode: '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  has: '0x61da5a03f1'
  says: the recovery calls pass all gas but 25,050, not a fixed amount
  for:
  - notes
- id: code-o0
  code: '0x3562d3fe8595a24ce3cf10c3d0c812a9d3b312b8'
  is: empty
  says: owner 0x3562...12b8 has no code
  for:
  - notes
- id: code-o1
  code: '0xd962eeb51c45b0585310c834fa93bcaf71bf6641'
  is: empty
  says: owner 0xd962...6641 has no code
  for:
  - notes
- id: code-o2
  code: '0xb21f27b9c4137849c8a991fe1c18ab72a2f81eb6'
  is: empty
  says: owner 0xb21f...1eb6 has no code
  for:
  - notes
- id: code-o3
  code: '0x375f71d809995d1129ffed391a737fd9097eeb5d'
  is: empty
  says: owner 0x375f...eb5d has no code
  for:
  - notes
- id: code-o4
  code: '0xa2983bc3aa06b00da21bf99d37a148b45b538e3d'
  is: empty
  says: owner 0xa298...8e3d has no code
  for:
  - notes
- id: code-o5
  code: '0x30d07c15bda4814ac3cae97f7ed03b3d1461584d'
  is: empty
  says: owner 0x30d0...584d has no code
  for:
  - notes
- id: code-o6
  code: '0xa03e9590601f8ad2ad13bb23bcd362a481cf5159'
  is: empty
  says: owner 0xa03e...5159 has no code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9'
  is: '9534344346947593314476'
  says: the wallet holds 9,534.34 ETH
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews: []
related: []
---

## What happens

This wallet holds 9,534 ETH and runs a transaction once 3 of its 7 owners confirm it, by direct call or by ECDSA signature. An owner whose account takes real code can no longer sign, and a signed batch including it fails; it still confirms by its own call. An EIP-7702 delegation keeps working.

## Evidence

- [confirmTransactionWithSignatures](https://etherscan.io/address/0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9#code) counts ECDSA signatures and throws if any does not recover to an owner.
- [confirmTransaction](https://etherscan.io/address/0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9#code) counts an owner's own call with no signature; owners change only by a wallet transaction.

## Reviewer notes

### Mechanism

The wallet is not a proxy and has no upgrade path. A transaction is identified by sha3(destination, value, data, nonce) (line 130). Owners confirm it two ways that write the same record: confirmTransaction (168-173) accepts a caller that is a stored owner (ownerExists, 50-53) and records msg.sender; confirmTransactionWithSignatures (176-183), callable by anyone, first requires every (v, r, s) to recover to a stored owner and throws otherwise (signaturesFromOwners, 38-43), then records each recovered owner (181). Both then call executeTransaction (185-196), which runs the call once isConfirmed (226-235) counts required (3) confirmations among the 7 stored owners. Under EIP-8151 a signature from an owner whose account has real code recovers nothing, so isOwner fails and the whole signed batch throws; the other owners' signatures still work without it, and that owner still confirms with a direct call made by its account. Owners are added or removed by addOwner and removeOwner (89-114), callable only by the wallet itself (onlyWallet, 32-36), that is, through an executed wallet transaction whose destination is the wallet (192). The two recoveries pass all gas but 25,050 to the precompile.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: the row on this address under rotate-signer-before-migrating: removed as not-affected, since an owner with real code is not refused (it confirms by direct call); this card carries the notice and the owner-replacement action.
- Ruled out: an ERC-1271 route for an owner with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) isValidSignature value appears in the bytecode; the signed batch uses ecrecover only (lines 40, 181).
- Ruled out: a failure with nobody migrating: the recoveries forward all gas but 25,050 (gas-25050 before CALL), no fixed amount below 6,100; no replay is listed for this code.
- Ruled out: owners already affected: all seven stored owners have empty code at the block (0x3562...12b8, 0xd962...6641, 0xb21f...1eb6, 0x375f...eb5d, 0xa298...8e3d, 0x30d0...584d, 0xa03e...5159).
- Ruled out: dormancy: the study's data shows no call to the wallet in the 90 days to the block; the owners can still confirm (direct calls from two owners succeed at the block), so the path is open.
- Ruled out: whose money: nothing read shows whose the 9,534.34 ETH is; whose is left empty. The explorer tag Golem: Multisig is a lead only, so no project is named.
- Ruled out: the owners' quantum exposure (forgeable ECDSA owner keys) is a separate wallet-owner-keys issue, not judged here.
- Ruled out: copies: the other addresses running this code keep their own owners and holdings and are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
