---
id: mixer-c5ec2c03-ring-signature-withdraw
format: 2
title: "Ring mixer releases ether on BN254 signatures whose keys sit on chain"
status: confirmed
severity: CRITICAL
justification: "Recovering a depositor's BN254 key takes its ether, and with no admin the check cannot change."
category: classical-exposure
pattern: PQ-31
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  name: "Mixer"
  project: apolo-blockchain-technologies
  label:
  code: verified
  code_url: https://sourcify.dev/#/lookup/0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c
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
  source: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  file: Mixer.sol
  line: 331
  has: "require(ring.isSignatureValid(tag_x, tag_y, ctlist));"
  says: a withdrawal needs a valid linkable ring signature for the ring
  for: [what, evidence-1]
- id: pay
  source: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  file: Mixer.sol
  line: 273
  has: "msg.sender.transfer(entry.denomination);"
  says: withdrawEther then pays the ring's denomination to the caller
  for: [what, evidence-1, justification]
- id: ring-size
  source: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  file: Mixer.sol
  line: 110
  has: "uint256 public constant RING_SIZE = 1;"
  says: each ring holds one depositor's key
  for: [what, evidence-2]
- id: link
  source: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  file: Mixer.sol
  line: 172
  has: "bn256g1.Point memory a = bn256g1.scalarBaseMult(tj).pointAdd(yc);"
  says: the signature is checked with BN254 multiplications and additions against the stored key
  for: [what, evidence-2]
- id: ecadd
  source: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  file: Mixer.sol
  line: 70
  has: "success := staticcall(sub(gas, 2000), 6, input, 0x80, r, 0x40)"
  says: point addition uses the BN254 ecAdd precompile
  for: [what, evidence-2]
- id: ecmul
  source: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  file: Mixer.sol
  line: 82
  has: "success := staticcall(sub(gas, 2000), 7, input, 0x60, r, 0x40)"
  says: scalar multiplication uses the BN254 ecMul precompile
  for: [what, evidence-2]
- id: deposit
  source: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  file: Mixer.sol
  line: 251
  has: "require(denomination == msg.value);"
  says: depositEther keeps the ether in this contract, which holds all rings' deposits
  for: [what, justification]
- id: no-pairing
  bytecode: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  has: "60086107d05a03fa"
  absent: true
  says: the runtime code never calls the pairing precompile this way
  for: [notes]
- id: code-size
  code: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  is: contract
  bytes: 5029
  says: the address runs 5,029 bytes of its own code, not a delegation to another address
  for: [notes]
- id: no-owner
  selector: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  fn: "owner()"
  absent: true
  says: the code has no owner function
  for: [justification, action, notes]
- id: no-admin
  selector: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  fn: "admin()"
  absent: true
  says: the code has no admin function
  for: [justification, notes]
- id: no-upgrade
  selector: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  fn: "upgradeTo(address)"
  absent: true
  says: the code has no upgrade function
  for: [justification, action, notes]
- id: no-upgrade-and-call
  selector: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: the code has no upgrade-and-call function either
  for: [justification, action, notes]
- id: no-transfer-ownership
  selector: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  fn: "transferOwnership(address)"
  absent: true
  says: the code has no ownership transfer to inherit an owner
  for: [justification, notes]
- id: no-proxy-impl
  storage: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification, notes]
- id: no-proxy-admin
  storage: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [justification, notes]
- id: no-proxy-beacon
  storage: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [justification, notes]
- id: no-proxy-eip1822
  storage: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  slot: "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7"
  is: 0
  says: the EIP-1822 proxiable slot is empty
  for: [justification, notes]
- id: no-proxy-zos-impl
  storage: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  slot: "0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3"
  is: 0
  says: the ZeppelinOS implementation slot is empty
  for: [justification, notes]
- id: no-proxy-zos-admin
  storage: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  slot: "0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b"
  is: 0
  says: the ZeppelinOS admin slot is empty
  for: [justification, notes]
- id: team
  source: "0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c"
  file: Mixer.sol
  line: 345
  has: "This project was developed by Apolo Blockchain Technologies LLC"
  says: the verified source names the team that developed the contract
  for: [project]
- id: sibling
  source: "0xd193ad7a42fb44dca0eee22c2420f672107a910d"
  file: Mixer.sol
  line: 332
  has: "require(ring.isSignatureValid(tag_x, tag_y, ctlist));"
  says: the other address named in the notes runs the same withdrawal check
  for: [notes]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The re-run checks hold: withdrawEther pays a deposit after a BN254 ecAdd/ecMul ring-signature check, and no owner, upgrade or proxy slot exists at the block, so the check cannot change."
  claims: "ac281d3902d6248937a60caee4cceb35d8beed3e49baf18d23ba84b478ee1643"
related: [mixer-d193ad7a-ring-signature-withdraw]
---

## What happens

This 2018 mixer holds ether deposits, each tied to a BN254 public key its depositor posts, and pays one out on a
linkable ring signature checked with curve additions and multiplications. Whoever computes the discrete logarithm of a
posted key signs for it and withdraws the ether.

## Evidence

- In the [verified source](https://sourcify.dev/#/lookup/0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c), withdrawEther requires isSignatureValid, then sends the ring's denomination to the caller.
- The [same source](https://sourcify.dev/#/lookup/0xc5ec2c0334c17a5b195894b9ce066141d5d17f1c) sets RING_SIZE to 1 and checks the signature with the BN254 ecAdd and ecMul precompiles.

## Reviewer notes

### Mechanism

depositEther (denomination a power of two, equal to msg.value) adds the depositor's point to the filling ring for that
denomination; with RING_SIZE 1 every ring is full at once, so the ring's single public key is the depositor's.
withdrawEther runs withdrawLogic: isSignatureValid hashes the ring message and the tag, then for each member computes
a = tj·G + cj·Y and b = tj·H + cj·tau (ringLink, ecMul and ecAdd) and requires the hash chain to equal the sum of the
cj; the tag is stored, which also marks the one-member ring dead, so the deposit pays once; then the denomination is
sent to msg.sender. The scheme's whole security is that nobody knows the discrete logarithms of the ring's points, a
BN254 discrete logarithm being the pattern's own assumption (about 100 bits by published estimates); whoever computes
the logarithm of Y signs a fresh withdrawal of that ring's deposit before its depositor does. No owner, admin,
upgrade or proxy: CRITICAL for pooled deposits behind a check nobody can change.

### Checks

- the code at block 26,588,000 is 5,029 bytes of contract code, not a delegation (an EIP-1167 clone would show as one)
- at that block the EIP-1967 implementation and admin slots, the beacon slot, and the EIP-1822 and ZeppelinOS
  implementation and admin slots are all zero
- the runtime code holds no owner(), admin(), upgradeTo(address), upgradeToAndCall(address,bytes) or
  transferOwnership(address) selector
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- the runtime code never calls the pairing precompile: 60086107d05a03fa is absent from its 5,029 bytes, and an opcode
  scan of the same code finds only precompiles 0x05, 0x06 and 0x07
- verified on Sourcify as Mixer: one file, Mixer.sol, pragma ^0.4.21; its last line names the developer
- 0xd193ad7a42fb44dca0eee22c2420f672107a910d runs the same source (the same withdrawal check is in its verified
  Mixer.sol at line 332); it holds a different runtime code hash, so it is a second deployment and not a copy, and it
  has its own card

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #417.
- 2026-12-09: confirmed for #798. The footer names Apolo Blockchain Technologies LLC as the developer, which the card
  had said was absent; the deployer is the EOA 0x68bbeBF5933344372237135f3CAa1d80A81C5306 (creation tx
  0xa26e973dd772ec05c1d654b3b689930fa4b94cdf72cd91eed39abb0a1adc7b53, block 6,060,289, 2018-07-30), which also
  deployed 0xd193…ad0d earlier (block 6,022,427). "The same contract" is corrected to the same source: the two
  runtime codes differ only in the trailing 32-byte metadata hash, so neither is a copy of the other.
- 2026-12-09: checks widened (both EIP-1967 slots, beacon, EIP-1822 and ZeppelinOS, code size, team line,
  sibling source) so every sentence rests on one; the deployer question is answered and dropped; CRITICAL kept as in
  the Groth16 pool cards.
