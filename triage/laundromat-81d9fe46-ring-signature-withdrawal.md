---
id: laundromat-81d9fe46-ring-signature-withdrawal
format: 2
title: Laundromat mixer lets a forged ring signature withdraw depositors' ETH
status: candidate
severity: HIGH
justification: A forged depositor key withdraws its share, and nothing can change the contract or its curve library.
category: quantum-exposure
pattern: PQ-24
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x81d9fe466216a780dae2ec004fec636627e88653"
  name: "Laundromat"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x81d9fe466216a780dae2ec004fec636627e88653#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 14
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Ask depositors who have not withdrawn to do so now; the contract and its curve library cannot be changed.
evidence_level: source
checks:
- id: ring-signature
  source: "0x81d9fe466216a780dae2ec004fec636627e88653"
  file: Laundromat.sol
  line: 92
  has: "function withdrawStart(uint[] _signature, uint _x0, uint _Ix, uint _Iy)"
  says: a withdrawal starts from a ring signature and a key image supplied by the caller
  for: [what, evidence-1]
- id: own-curve-maths
  source: "0x81d9fe466216a780dae2ec004fec636627e88653"
  file: Laundromat.sol
  line: 129
  has: "arithContract.jmul(Gx, Gy, 1,"
  says: each ring step multiplies the secp256k1 generator through the ArithLib contract, not the ecrecover precompile
  for: [what, evidence-1, justification]
- id: depositor-keys
  source: "0x81d9fe466216a780dae2ec004fec636627e88653"
  lines: [132, 133]
  file: Laundromat.sol
  has: "pubkeys2[withdraw.step % participants], 1,"
  says: the ring is the depositors' public keys stored on chain
  for: [what, notes]
- id: pays-out
  source: "0x81d9fe466216a780dae2ec004fec636627e88653"
  file: Laundromat.sol
  lines: [175, 176]
  has: "safeSend(withdraw.sender, payment);"
  says: a ring signature that closes pays one deposit to whoever started the withdrawal, once per key image
  for: [what, evidence-2, justification]
- id: arith-address
  storage: "0x81d9fe466216a780dae2ec004fec636627e88653"
  slot: 1
  is: "0x000000000000000000000000600ad7b57f3e6aeee53acb8704a5ed50b60cacd6"
  says: the curve library it calls is ArithLib at 0x600ad7b5…cacd6, written once in the constructor
  for: [evidence-1, justification]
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
  call: "0x81d9fe466216a780dae2ec004fec636627e88653"
  fn: gotParticipants()(uint256)
  is: 2
  says: the ring is full, so withdrawals are open
  for: [what, justification, action]
- id: ring-size
  call: "0x81d9fe466216a780dae2ec004fec636627e88653"
  fn: participants()(uint256)
  is: 2
  says: the ring was set to 2 depositors
  for: [what, notes]
- id: payment
  call: "0x81d9fe466216a780dae2ec004fec636627e88653"
  fn: payment()(uint256)
  is: 10000000000000000
  says: each withdrawal pays 0.01 ETH
  for: [evidence-2, justification]
- id: key-on-chain
  call: "0x81d9fe466216a780dae2ec004fec636627e88653"
  fn: pubkeys1(uint256)(uint256)
  args: [0]
  is: 23503456097056075834787824699565082974248719863748670453930416475016722867598
  says: the first depositor's public key is readable on chain
  for: [what, notes]
- id: no-proxy
  storage: "0x81d9fe466216a780dae2ec004fec636627e88653"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for: [justification, evidence-2]
- id: no-upgrade
  selector: "0x81d9fe466216a780dae2ec004fec636627e88653"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for: [justification, evidence-2]
sources:
- who: "parithosh:01a257b2-5531"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Laundromat, a 2017 ETH mixer, pays a deposit to whoever submits a ring signature over the depositors' keys. It checks the signature with its own curve maths, not Ethereum's built-in check. A quantum attacker who recovers a depositor's key from its public key can withdraw that deposit.

## Evidence

- `withdrawStep()`, line 129 of the [verified source](https://sourcify.dev/server/v2/contract/1/0x81d9fe466216a780dae2ec004fec636627e88653): the ring is checked with secp256k1 maths in the [ArithLib contract](https://sourcify.dev/server/v2/contract/1/0x600ad7b57f3e6aeee53acb8704a5ed50b60cacd6), never the `ecrecover` precompile.
- `withdrawFinal()`, lines 175-176: a closed ring pays 0.01 ETH to the caller; the [contract](https://etherscan.io/address/0x81d9fe466216a780dae2ec004fec636627e88653#code) holds 0.01 ETH, with no proxy and no upgrade function.

## Reviewer notes

### Mechanism

`deposit()` stores two coordinates of a depositor's secp256k1 public key (`pubkeys1`, `pubkeys2`). Once the ring is
full, `withdrawStart()` takes a linkable ring signature (`_signature`, `_x0`) and a key image (`_Ix`, `_Iy`) and binds
it to `msg.sender`; `withdrawStep()` runs one ring step per call, computing `s·G − c·P` and `s·H(P) − c·I` through
ArithLib (`jmul`, `jsub`, `hash_pubkey_to_pubkey`); `withdrawFinal()` checks that the ring closes, marks the key image
consumed and sends `payment` to the caller. No step calls address `0x01`. A quantum attacker derives a depositor's
private key from the public key stored on chain, signs a ring with it from its own address, and is paid once per key
image not yet consumed. One of the two deposits has been withdrawn; 0.01 ETH, one deposit, is left.

### Checks

- Sourcify holds the source (a partial match; the same Laundromat.sol as the other copies of the mixer). ArithLib at
  0x600ad7b5…cacd6 is verified on Sourcify; it has no selfdestruct and no owner function, so the mixer's curve maths
  cannot change. Storage slot 1 (the ArithLib address) has no setter.
- Owner (slot 0) is set in the constructor and read by no function, so nobody can reconfigure the mixer.
- Ruled out: an `ecrecover` call on the withdrawal path (none in the source); a direct withdrawal without a signature
  (none).

### History

- 2026-12-08: found by a bytecode scan for the secp256k1 generator (task #205), read in verified source.

### Questions

- Severity HIGH follows the EtherDelta card (users' funds, an immutable contract, users can withdraw first); a
  reviewer may judge the users' own withdrawal a fix that makes it MEDIUM.
