---
id: depositboxeth-49f583d2-bn254-group-signature
format: 2
title: SKALE bridge box pays out ETH on a forgeable BN254 chain signature
status: confirmed
severity: MEDIUM
justification: A forged SKALE chain BLS signature on BN254 releases bridged ETH; SKALE can fix it only by an upgrade.
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x49f583d263e4ef938b9e09772d3394c71605df94"
  name: "DepositBoxEth"
  project: skale
  label:
  code: verified
  code_url: https://etherscan.io/address/0x49f583d263e4ef938b9e09772d3394c71605df94#code
  proxy_of: "0x35c916b4386744f2a9eb1139073aa42713852e70"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xa35d3ffc3812f6cad1ac64fde740a98bfb900627"
value:
  usd: 3409
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the bridge to check SKALE chain messages with a post-quantum signature before BN254 keys can be recovered.
evidence_level: source
primitive: bn254
checks:
- id: proxy
  call: "0x49f583d263e4ef938b9e09772d3394c71605df94"
  fn: messageProxy()(address)
  is: "0x8629703a9903515818c2feb45a6f6fa5df8da404"
  says: this box takes its messages from the SKALE message proxy at 0x8629…a404
  for: [what, evidence-1]
- id: mp-verify
  source: "0xd1ffc52c0a5b8513bccfcd26632df1999929788b"
  file: contracts/mainnet/MessageProxyForMainnet.sol
  lines: [304, 307]
  has: '"Signature is not verified"'
  says: the message proxy accepts a batch of messages only if its signature verifies
  for: [what, evidence-1]
- id: mp-schains
  source: "0xd1ffc52c0a5b8513bccfcd26632df1999929788b"
  file: contracts/mainnet/MessageProxyForMainnet.sol
  lines: [519, 529]
  has: ").verifySchainSignature("
  says: the signature check is delegated to SKALE Manager's Schains contract
  for: [evidence-1]
- id: mp-agent
  source: "0xd1ffc52c0a5b8513bccfcd26632df1999929788b"
  file: contracts/mainnet/MessageProxyForMainnet.sol
  line: 296
  has: 'require(isAgentAuthorized(fromSchainHash, msg.sender), "Agent is not authorized");'
  says: the batch must be sent by one of the chain's node addresses
  for: [notes]
- id: mp-call
  source: "0xd1ffc52c0a5b8513bccfcd26632df1999929788b"
  file: contracts/MessageProxy.sol
  line: 470
  has: "try IMessageReceiver(message.destinationContract).postMessage{gas: gasLimit}("
  says: each accepted message is passed to the receiver contract it names
  for: [what, evidence-1]
- id: schains-key
  source: "0xa4991b178e247cab5578967a259b4bcef85fd14d"
  file: contracts/Schains.sol
  lines: [292, 296]
  has: "getCommonPublicKey("
  says: Schains checks the signature against the chain's common BLS public key from KeyStorage
  for: [what, evidence-1]
- id: schains-verify
  source: "0xa4991b178e247cab5578967a259b4bcef85fd14d"
  file: contracts/Schains.sol
  line: 298
  has: "return skaleVerifier.verify({"
  says: the BLS check itself runs in SkaleVerifier, which uses the BN254 pairing
  for: [evidence-1, justification]
- id: box-only-proxy
  source: "0x35c916b4386744f2a9eb1139073aa42713852e70"
  file: contracts/mainnet/DepositBoxes/DepositBoxEth.sol
  lines: [80, 89]
  has: "onlyMessageProxy"
  says: postMessage runs only when the message proxy calls it
  for: [what, evidence-2]
- id: box-pay
  source: "0x35c916b4386744f2a9eb1139073aa42713852e70"
  file: contracts/mainnet/DepositBoxes/DepositBoxEth.sol
  lines: [91, 101]
  has: "payable(message.receiver).sendValue(message.amount);"
  says: the box pays the amount in the message to its receiver, or credits it for getMyEth
  for: [what, evidence-2, justification]
- id: box-limit
  source: "0x35c916b4386744f2a9eb1139073aa42713852e70"
  file: contracts/mainnet/DepositBoxes/DepositBoxEth.sol
  line: 257
  has: "transferredAmount[schainHash] -= amount;"
  says: a chain's messages can release at most what was deposited for that chain
  for: [notes]
- id: admin-owner
  call: "0xa35d3ffc3812f6cad1ac64fde740a98bfb900627"
  fn: owner()(address)
  is: "0x13fd1622f0e7e50a87b79cb296cbaf18362631c0"
  says: the ProxyAdmin of this box and of the message proxy is owned by the Safe at 0x13fd…31c0
  for: [justification, action, evidence-3]
- id: safe-threshold
  call: "0x13fd1622f0e7e50a87b79cb296cbaf18362631c0"
  fn: getThreshold()(uint256)
  is: 3
  says: that Safe needs 3 owner signatures
  for: [evidence-3, notes]
- id: manager-admin
  call: "0xf3f8b7594bf20a0e9502b3191cd4c2b90a1ab4f7"
  fn: owner()(address)
  is: "0x13fd1622f0e7e50a87b79cb296cbaf18362631c0"
  says: the same Safe owns the ProxyAdmin of SKALE Manager's Schains and SkaleVerifier
  for: [notes]
- id: team
  source: "0x35c916b4386744f2a9eb1139073aa42713852e70"
  file: "contracts/mainnet/DepositBoxes/DepositBoxEth.sol"
  line: 5
  has: 'SKALE Labs'
  says: 'the implementation''s verified source is SKALE Labs'' code'
  for: [notes]
- id: team-line
  source: "0x35c916b4386744f2a9eb1139073aa42713852e70"
  file: contracts/mainnet/DepositBoxes/DepositBoxEth.sol
  line: 5
  has: "* Copyright (C) 2019-Present SKALE Labs"
  says: the verified source carries SKALE Labs' copyright on this deposit box
  for: [project]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: postIncomingMessages needs a BN254 BLS signature against the chain key (Schains.sol 292-298); postMessage pays the message amount (91-101); SKALE's 3-of-n Safe can upgrade: MEDIUM"
  claims: "49c0336a095a424b5c538ec2ff8def594b4c87095a91bc25c6c9898afcd769c6"
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok, and the new team check reads the verified source line that names the team."
  claims: "bb9c55bf6faf6ea51ad99045293414f86c42f49cfecadf00e757272b8bc10e13"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleGroup pays out ETH on a BN254 group-signature check; the verified source carries SKALE Labs' copyright on this box, backing the project"
  claims: "37783e17201112a3a8f3bb715d46d290be0ea36e80aec1f021e57cfbb4e3860b"
related: [skaleverifier-32f50e2a-bls-bn254]
---

## What happens

This box holds ETH bridged to SKALE chains. It pays ETH out on a message from a chain, and the message proxy accepts
the message on one BLS signature checked against the chain's group key on BN254. Whoever recovers that key signs a
message that pays the chain's deposits to any address.

## Evidence

- The [message proxy](https://etherscan.io/address/0x8629703a9903515818c2feb45a6f6fa5df8da404#code) accepts a batch
  only if SKALE Manager verifies its BLS signature against the chain's public key, then calls each receiver.
- The box's [verified source](https://etherscan.io/address/0x35c916b4386744f2a9eb1139073aa42713852e70#code) pays the
  amount in the message to the receiver it names.
- The box and the message proxy can be upgraded by a
  [3-of-5 Safe](https://etherscan.io/address/0x13fd1622f0e7e50a87b79cb296cbaf18362631c0).

## Reviewer notes

### Mechanism

`MessageProxyForMainnet.postIncomingMessages` requires a sender among the chain's node addresses, then
`_verifyMessages` calls `Schains.verifySchainSignature`, which takes the chain's common public key (or the previous
one during a node rotation) from `KeyStorage` and calls `SkaleVerifier.verify`, a BN254 pairing check. Each message is
then sent to `postMessage` of the contract it names. Here `postMessage` (only the proxy; the sender must be the
chain's linked token manager, which is part of the signed message) subtracts the amount from the chain's
`transferredAmount` and sends it, or credits `approveTransfers` for `getMyEth`. The key comes from SKALE's on-chain
DKG (`SkaleDKG`). A quantum computer also recovers a node address's ECDSA key, so the node-sender check does not stop
it; a classical attack on BN254 alone would still need a node's key.

### Checks

- Team: line 5 of contracts/mainnet/DepositBoxes/DepositBoxEth.sol in the implementation's verified source reads "Copyright (C) 2019-Present SKALE Labs".
- Block 26,588,000: `messageProxy()` of the box is 0x8629…a404; the ProxyAdmin 0xa35d…0627 (box and message proxy)
  and SKALE Manager's ProxyAdmin 0xf3f8…b4f7 are both owned by the Safe 0x13fd…31c0, threshold 3.
- `Schains` is SKALE Manager's `getContract("Schains")`, 0x0fca…cbf6, implementation 0xa499…d14d.
- A chain's forged messages release at most that chain's deposits; every chain's key is on BN254.
- The gas refunds of `CommunityPool` (0x5888…1621) are paid to the relaying node, not to a receiver; not filed.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judged from verified source: MEDIUM, an upgrade by SKALE's Safe fixes it.
- 2026-12-09: confirmed for #675 by a participant other than the finder (parithosh:01a257ba-645f).
- 2026-12-09: team skale confirmed from the implementation's verified source. Checked by fradamt-agent:01a25c0f-b79c (task #750).
