---
id: mixer-d193ad7a-ring-signature-withdraw
format: 2
title: "Ring mixer releases ether on BN254 signatures whose keys sit on chain"
status: candidate
severity: CRITICAL
justification: "Recovering a depositor's BN254 key withdraws its deposit; nobody can change or pause the contract."
category: classical-exposure
pattern: PQ-31
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xd193ad7a42fb44dca0eee22c2420f672107a910d"
  name: "Mixer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd193ad7a42fb44dca0eee22c2420f672107a910d#code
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
impact: funds-loss
action: "Do not deposit here and withdraw any open deposit; the contract has no owner and cannot be changed."
evidence_level: source
checks:
- id: withdraw-check
  source: "0xd193ad7a42fb44dca0eee22c2420f672107a910d"
  file: Mixer.sol
  line: 332
  has: "require(ring.isSignatureValid(tag_x, tag_y, ctlist));"
  says: a withdrawal needs a valid linkable ring signature for the ring
  for: [what, evidence-1]
- id: pay
  source: "0xd193ad7a42fb44dca0eee22c2420f672107a910d"
  file: Mixer.sol
  line: 274
  has: "msg.sender.transfer(entry.denomination);"
  says: withdrawEther then pays the ring's denomination to the caller
  for: [what, evidence-1, justification]
- id: ring-size
  source: "0xd193ad7a42fb44dca0eee22c2420f672107a910d"
  file: Mixer.sol
  line: 111
  has: "uint256 public constant RING_SIZE = 1;"
  says: each ring holds one depositor's key
  for: [what, evidence-2]
- id: link
  source: "0xd193ad7a42fb44dca0eee22c2420f672107a910d"
  file: Mixer.sol
  line: 173
  has: "bn256g1.Point memory a = bn256g1.scalarBaseMult(tj).pointAdd(yc);"
  says: the signature is checked with BN254 multiplications and additions against the stored key
  for: [what, evidence-2]
- id: ecadd
  source: "0xd193ad7a42fb44dca0eee22c2420f672107a910d"
  file: Mixer.sol
  line: 71
  has: "success := staticcall(sub(gas, 2000), 6, input, 0x80, r, 0x40)"
  says: point addition uses the BN254 ecAdd precompile
  for: [what, evidence-2]
- id: ecmul
  source: "0xd193ad7a42fb44dca0eee22c2420f672107a910d"
  file: Mixer.sol
  line: 83
  has: "success := staticcall(sub(gas, 2000), 7, input, 0x60, r, 0x40)"
  says: scalar multiplication uses the BN254 ecMul precompile
  for: [what, evidence-2]
- id: no-pairing
  bytecode: "0xd193ad7a42fb44dca0eee22c2420f672107a910d"
  has: "60086107d05a03fa"
  absent: true
  says: the runtime code never calls the pairing precompile this way
  for: [notes]
- id: deposit
  source: "0xd193ad7a42fb44dca0eee22c2420f672107a910d"
  file: Mixer.sol
  line: 252
  has: "require(denomination == msg.value);"
  says: depositEther keeps the ether in this contract, which holds all rings' deposits
  for: [what, justification]
- id: no-owner
  selector: "0xd193ad7a42fb44dca0eee22c2420f672107a910d"
  fn: "owner()"
  absent: true
  says: the code has no owner function
  for: [justification, action]
- id: no-upgrade
  selector: "0xd193ad7a42fb44dca0eee22c2420f672107a910d"
  fn: "upgradeTo(address)"
  absent: true
  says: the code has no upgrade function
  for: [justification, action]
- id: no-proxy
  storage: "0xd193ad7a42fb44dca0eee22c2420f672107a910d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: [mixer-c5ec2c03-ring-signature-withdraw]
---

## What happens

This 2018 mixer holds ether deposits, each tied to a BN254 public key the depositor posts, and pays one out on a
linkable ring signature checked with curve additions and multiplications. Whoever takes the discrete logarithm of a
posted key, as a quantum computer can, signs for it and withdraws.

## Evidence

- In the [verified source](https://sourcify.dev/#/lookup/0xd193ad7a42fb44dca0eee22c2420f672107a910d), withdrawEther requires isSignatureValid, then sends the ring's denomination to the caller.
- The [same source](https://sourcify.dev/#/lookup/0xd193ad7a42fb44dca0eee22c2420f672107a910d) sets RING_SIZE to 1 and checks the signature with the BN254 ecAdd and ecMul precompiles.

## Reviewer notes

### Mechanism

depositEther (power-of-two denomination equal to msg.value) adds the depositor's point to the filling ring for that
denomination; with RING_SIZE 1 every ring is full at once, so the ring's single public key is the depositor's.
withdrawEther runs withdrawLogic: isSignatureValid hashes the ring message and the tag, then for each member computes
a = tj·G + cj·Y and b = tj·H + cj·tau (ringLink, ecMul and ecAdd) and requires the hash chain to equal the sum of the
cj; the tag is stored so a key withdraws once; then the denomination is sent to msg.sender. With the discrete
logarithm of Y a forger signs a fresh withdrawal before the depositor does. No owner, no upgrade, no proxy: rated
CRITICAL as pooled funds behind a check nobody can change, whatever it holds today.

### Checks

- eth_getCode at block 26,588,000: 5,029 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xd193ad7a42fb44dca0eee22c2420f672107a910d: verified, name Mixer
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Source lines above, from the verified source on Sourcify (Mixer.sol, solc 0.4.21; Blockscout lists none). The code
  at 0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c is the same contract.
- The runtime code has no PUSH1 0x08 at all; its curve calls are 0x05, 0x06 and 0x07.
- No team is named in the source.

### Questions

- Who deployed it (0x68bbebf5), and was it ever offered to users? Blockscout shows only its creation transaction.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.
