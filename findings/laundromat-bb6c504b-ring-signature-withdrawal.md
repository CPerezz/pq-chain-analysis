---
id: laundromat-bb6c504b-ring-signature-withdrawal
format: 2
title: Laundromat mixer lets a forged ring signature withdraw depositors' ETH
status: confirmed
severity: HIGH
justification: "A forged depositor key withdraws its share, and nothing can change the contract or its curve library."
category: quantum-exposure
pattern: PQ-24
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  name: "Laundromat"
  project:
  label:
  code: verified
  code_url: https://sourcify.dev/#/lookup/0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7
  proxy_of:
  copies: 3
  family: 1d9c4780548ae610b124140800afe7b3
  upgradeable: "no"
  admin:
value:
  usd: 431
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Ask depositors who have not withdrawn to do so now; the contract and its curve library cannot be changed."
evidence_level: source
checks:
- id: ring-signature
  source: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  file: Laundromat.sol
  line: 92
  has: "function withdrawStart(uint[] _signature, uint _x0, uint _Ix, uint _Iy)"
  says: a withdrawal starts from a ring signature and a key image supplied by the caller
  for: [what, evidence-1]
- id: own-curve-maths
  source: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  file: Laundromat.sol
  line: 129
  has: "arithContract.jmul(Gx, Gy, 1,"
  says: each ring step multiplies the secp256k1 generator through the ArithLib contract, not the ecrecover precompile
  for: [what, evidence-1, justification]
- id: depositor-keys
  source: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  file: Laundromat.sol
  lines: [132, 133]
  has: "pubkeys2[withdraw.step % participants], 1,"
  says: the ring is the depositors' public keys stored on chain
  for: [what, notes]
- id: pays-out
  source: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  file: Laundromat.sol
  lines: [175, 176]
  has: "safeSend(withdraw.sender, payment);"
  says: a ring signature that closes pays one deposit to whoever started the withdrawal, once per key image
  for: [what, evidence-2, justification]
- id: arith-address
  storage: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  slot: 1
  is: "0x000000000000000000000000600ad7b57f3e6aeee53acb8704a5ed50b60cacd6"
  says: the curve library it calls is ArithLib at 0x600ad7b5…cacd6, written once in the constructor
  for: [evidence-1, justification, notes]
- id: arith-is-code
  code: "0x600ad7b57f3e6aeee53acb8704a5ed50b60cacd6"
  is: contract
  says: ArithLib is deployed at the address the mixer calls
  for: [evidence-1, notes]
- id: arith-jmul
  source: "0x600ad7b57f3e6aeee53acb8704a5ed50b60cacd6"
  file: ArithLib.sol
  lines: [115, 127]
  has: "(ax, ay, az) = jdouble(ax, ay, az);"
  says: ArithLib's jmul is double-and-add in Solidity over jdouble and jadd, which use mulmod, with no precompile
  for: [evidence-1, notes]
- id: arith-mulmod
  source: "0x600ad7b57f3e6aeee53acb8704a5ed50b60cacd6"
  file: ArithLib.sol
  line: 32
  has: "uint ysq = mulmod(_ay, _ay, P);"
  says: the point doubling is plain modular arithmetic over the secp256k1 field
  for: [evidence-1, notes]
- id: ring-full
  call: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  fn: gotParticipants()(uint256)
  is: 3
  says: the ring is full, so withdrawals are open
  for: [what, justification, action]
- id: ring-size
  call: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  fn: participants()(uint256)
  is: 3
  says: the ring was set to 3 depositors
  for: [what, notes]
- id: payment
  call: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  fn: payment()(uint256)
  is: 100000000000000000
  says: each withdrawal pays 0.1 ETH
  for: [evidence-2, justification]
- id: key-on-chain
  call: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  fn: pubkeys1(uint256)(uint256)
  args: [0]
  is: 72145272421813714090814307257119732927674763739143973882464887365969552672282
  says: the first depositor's public key is readable on chain
  for: [what, notes]
- id: no-proxy-impl
  storage: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [justification, evidence-2]
- id: no-proxy-admin
  storage: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [justification, notes]
- id: no-proxy-beacon
  storage: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [justification, notes]
- id: no-upgrade
  selector: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  fn: "upgradeTo(address)"
  absent: true
  says: the code has no upgrade function
  for: [justification, evidence-2]
- id: no-upgrade-and-call
  selector: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: the code has no upgrade-and-call function either
  for: [justification, notes]
- id: owner-slot
  storage: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  slot: 0
  is: "0x0000000000000000000000008946d7f713e9291cf22837b9eaacfae4eea13832"
  says: slot 0 holds the private owner variable the constructor set, an address no function reads
  for: [justification, notes]
- id: owner-constructor
  source: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  file: Laundromat.sol
  line: 63
  has: "owner = msg.sender;"
  says: the owner is written once, in the constructor
  for: [notes]
- id: arith-constructor
  source: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  file: Laundromat.sol
  line: 64
  has: "arithContract = ArithLib(arithAddress);"
  says: the curve library is written once, in the constructor beside the owner
  for: [notes]
- id: no-owner-getter
  selector: "0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7"
  fn: "owner()"
  absent: true
  says: the code has no owner getter, so nothing on chain reads or exposes the owner
  for: [justification, notes]
- id: arith-no-owner
  selector: "0x600ad7b57f3e6aeee53acb8704a5ed50b60cacd6"
  fn: "owner()"
  absent: true
  says: the curve library has no owner function either
  for: [notes]
- id: copy-a
  code: "0x1bc713000eefdab90b3043bba79c6c7993608530"
  is: contract
  bytes: 4278
  says: one of the two other addresses that run this code at the block
  for: [notes]
- id: copy-b
  code: "0x81d9fe466216a780dae2ec004fec636627e88653"
  is: contract
  bytes: 4278
  says: the other address that runs this code at the block
  for: [notes]
sources:
- who: "parithosh:01a257b2-5531"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Withdraw pays a ring's deposit after the contract's own secp256k1 check in ArithLib (mulmod, no precompile); no owner, admin or upgrade exists, so a recovered depositor key takes it."
  claims: "2070c0ccf5db503089af59517ed3e41a398b8ed562b8dbf33c62a26afe1502b2"
related: [laundromat-1bc71300-ring-signature-withdrawal, laundromat-81d9fe46-ring-signature-withdrawal]
---

## What happens

Laundromat, a 2017 ETH mixer, pays a deposit to whoever submits a ring signature over the depositors' keys. It checks
the signature with its own curve maths, not Ethereum's built-in check. A quantum attacker who recovers a depositor's
key from its public key can withdraw that deposit.

## Evidence

- [withdrawStep](https://sourcify.dev/#/lookup/0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7), line 129: the ring is checked with secp256k1 point arithmetic through the [ArithLib contract](https://sourcify.dev/#/lookup/0x600ad7b57f3e6aeee53acb8704a5ed50b60cacd6), whose jmul is mulmod-based Solidity, with no precompile.
- [withdrawFinal](https://sourcify.dev/#/lookup/0xbb6c504b8a80a5d4639b7d1ed8126b6ea0b0dcb7), lines 175-176: a closed ring pays 0.1 ETH to the caller; the code has no proxy slot and no upgrade selector.

## Reviewer notes

### Mechanism

`deposit()` stores two coordinates of a depositor's secp256k1 public key (`pubkeys1`, `pubkeys2`). Once the ring is
full, `withdrawStart()` takes a linkable ring signature (`_signature`, `_x0`) and a key image (`_Ix`, `_Iy`) and binds
it to `msg.sender`; `withdrawStep()` runs one ring step per call, computing `s·G − c·P` and `s·H(P) − c·I` through
ArithLib (`jmul`, `jsub`, `hash_pubkey_to_pubkey`); `withdrawFinal()` checks that the ring closes, marks the key image
consumed and sends `payment` to the caller. No step calls address `0x01`: the whole check is Solidity arithmetic in
ArithLib. A quantum attacker derives a depositor's private key from the public key stored on chain, signs a ring with
it from its own address, and is paid once per key image not yet consumed. At block 26,588,000 it holds 0.3 ETH, three payments of 0.1 ETH, so at most three more withdrawals can be paid. `deposit()` does not compare
msg.value with payment (that check is commented out), so the balance bounds what a withdrawal can pay, not the deposit
count.

### Checks

- Sourcify holds the source as a full match: Laundromat.sol, 182 lines, Solidity 0.4.4.
- ArithLib at 0x600ad7b5…cacd6 is a contract at the block (1,883 bytes) whose functions are all `constant`; with no
  owner function, the mixer's curve maths cannot change.
- owner (slot 0) and arithContract (slot 1) are written once, in the constructor (lines 63-64): slot 0 holds the
  deployer 0x8946d7f713e9291cf22837b9eaacfae4eea13832 and slot 1 ArithLib; nothing in the source assigns either again, and the code has no owner()
  getter.
- not a proxy: the EIP-1967 implementation and admin slots and the beacon slot are zero at the block, and the code
  has neither an upgradeTo nor an upgradeToAndCall selector.
- ruled out: an `ecrecover` call on the withdrawal path (the only external calls are to ArithLib and safeSend), and a
  withdrawal without a signature (withdrawFinal needs the ring to close).
- value at block 26,588,000: 0.3 ETH = $431 (eth_getBalance); the same code runs at 0x1bc7…8530
  and 0x81d9…8653, 4,278 bytes each at the block, so `copies` is 3 and `family` is the first 16 bytes
  of the code's keccak (0x1d9c4780548ae610b124140800afe7b357dc664eb01cd6902a50f0c7b4db1c03), which the site's family table does not list.

### History

- 2026-12-08: found by a bytecode scan for the secp256k1 generator (task #205), read in verified source.
- 2026-12-09: confirmed for #674; created in block 4,261,239 (2017-09-11) by 0x8946…3832, which slot 0 still names.
  HIGH kept: users' own funds in a contract that cannot change, and a ring key is not an account key, so migrating an
  account does not reach it. `copies` was the scaffolder's 1, now 3 with a family id (the code's keccak, first 16
  bytes) and the three cards `related`; checks widened to the admin/beacon slots, upgradeToAndCall, the owner slot,
  both constructor lines and the two siblings; "a partial match" corrected; links moved to the lookup page.
