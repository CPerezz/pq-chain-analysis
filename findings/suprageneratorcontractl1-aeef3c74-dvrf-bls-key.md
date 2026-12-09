---
id: suprageneratorcontractl1-aeef3c74-dvrf-bls-key
format: 2
title: "Early Supra dVRF generator checks rounds with a BLS key a quantum computer finds"
status: confirmed
severity: LOW
justification: "Supra's router takes callbacks only from its current generator, and the owner can set a new key here."
category: classical-exposure
pattern: PQ-6
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xaeef3c744e07b4ceeb7469460f220c697b8fb8bc"
  name: "SupraGeneratorContractL1"
  project: supra
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaeef3c744e07b4ceeb7469460f220c697b8fb8bc#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x872262026dc7c6ece9039a9bcdd3e4f87d7940e1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Retire this generator: remove its whitelisted nodes, or set a post-quantum key, so nothing relies on its rounds."
evidence_level: source
checks:
- id: whitelist
  source: "0xaeef3c744e07b4ceeb7469460f220c697b8fb8bc"
  file: "src/SupraGeneratorContract.sol"
  line: 235
  has: "isFreeNodeWhitelisted(msg.sender),"
  says: "only a whitelisted node may submit a round"
  for: [notes, action]
- id: verify
  source: "0xaeef3c744e07b4ceeb7469460f220c697b8fb8bc"
  file: "src/SupraGeneratorContract.sol"
  line: 257
  has: "verify(_message, _signature);"
  says: "a round must carry a valid signature"
  for: [what, evidence-1]
- id: bls
  source: "0xaeef3c744e07b4ceeb7469460f220c697b8fb8bc"
  file: "src/SupraGeneratorContract.sol"
  line: 421
  has: "(checkSuccess, callSuccess) = BLS.verifySingle("
  says: "the signature is checked with BLS against the stored public key"
  for: [what, evidence-1]
- id: pairing
  source: "0xaeef3c744e07b4ceeb7469460f220c697b8fb8bc"
  file: "src/BLS.sol"
  line: 44
  has: "callSuccess := staticcall(precompileGasCost, 8, input, 384, out, 0x20)"
  says: "the check is a BN254 pairing (precompile 0x08)"
  for: [what, evidence-1]
- id: callback
  source: "0xaeef3c744e07b4ceeb7469460f220c697b8fb8bc"
  file: "src/SupraGeneratorContract.sol"
  line: 266
  has: "(bool success, bytes memory data) = supraRouterContract.call("
  says: "a verified round is passed to Supra's router"
  for: [what, evidence-1]
- id: fee
  source: "0xaeef3c744e07b4ceeb7469460f220c697b8fb8bc"
  file: "src/SupraGeneratorContract.sol"
  line: 196
  has: "(bool paymentSuccess, ) = address(depositContract).call(encodedMethodWithParam);"
  says: "and the client's fee is collected from the deposit contract"
  for: [what, evidence-1]
- id: key
  call: "0xaeef3c744e07b4ceeb7469460f220c697b8fb8bc"
  fn: "publicKey(uint256)(uint256)"
  args: [0]
  is: 3106520248874182869476659569199000962874932298888385220653072074270164595287
  says: "a BN254 G2 public key is stored on chain, the same as the current generator's"
  for: [what]
- id: router
  call: "0xaeef3c744e07b4ceeb7469460f220c697b8fb8bc"
  fn: "supraRouterContract()(address)"
  is: "0x23726e27ec79d421cf58c815d37748afcafec9e4"
  says: "this generator calls Supra's router"
  for: [evidence-2]
- id: router-trusts
  storage: "0x23726e27ec79d421cf58c815d37748afcafec9e4"
  slot: 4
  is: "0x000000000000000000000001b24efe202dfcd2c0aed293d0078863fbcb84f9eb"
  says: "the router accepts callbacks only from the current generator 0xb24efe20"
  for: [what, evidence-2, justification]
- id: deposit-trusts
  call: "0xeac4a79c6a97c312604eafdccbc18171fb9c83b0"
  fn: "generator()(address)"
  is: "0xb24efe202dfcd2c0aed293d0078863fbcb84f9eb"
  says: "the deposit contract set here also pays fees only to the current generator, the same address the router trusts, not this one"
  for: [what, action, justification, notes]
- id: key-set
  source: "0xaeef3c744e07b4ceeb7469460f220c697b8fb8bc"
  file: "src/SupraGeneratorContract.sol"
  line: 390
  has: "function updatePublicKey(uint256[4] memory _publicKey)"
  says: "the owner can set a new public key"
  for: [justification, action]
- id: owner
  call: "0xaeef3c744e07b4ceeb7469460f220c697b8fb8bc"
  fn: "owner()(address)"
  is: "0x872262026dc7c6ece9039a9bcdd3e4f87d7940e1"
  says: "the generator's owner"
  for: [justification, notes]
- id: team
  source: "0xaeef3c744e07b4ceeb7469460f220c697b8fb8bc"
  file: "src/SupraGeneratorContractL1.sol"
  line: 7
  has: "/// @author Supra Developer"
  says: "the source names Supra"
  for: [notes, project]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Rounds pass BLS.verifySingle (BN254 pairing, BLS.sol 44) before the router callback and fee; the router and deposit contract refuse this address and trust 0xb24efe20"
  claims: "3e578fa837ce371538193a81a112e55074fe528999ce3bf41e91578e257aea27"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: supra` is now backed by the existing `team` source check (line 7: \"/// @author Supra Developer\"), which re-runs ok at the block."
  claims: "94373204a2e1da712c597f63c4fa204c352c885d758e84c97abe06975c9701e9"
related: [suprageneratorcontractl1-b24efe20-dvrf-bls-key]
---

## What happens

This early Supra dVRF generator accepts a random-number round only with a BN254 BLS signature from one stored key, then calls Supra's router and collects the fee. A quantum computer recovers that key from the public key and computes rounds early. The router trusts a newer generator, not this one.

## Evidence

- In the [verified source](https://etherscan.io/address/0xaeef3c744e07b4ceeb7469460f220c697b8fb8bc#code), a round passes BLS.verifySingle, a BN254 pairing against the stored public key, before the router callback and fee collection.
- Supra's [router](https://etherscan.io/address/0x23726e27ec79d421cf58c815d37748afcafec9e4#code) accepts callbacks only from its current generator, not from this contract.

## Reviewer notes

### Mechanism

generateRngCallback (142) runs _generateRngCallback: a whitelisted node (235), an unused nonce, a message hashed from the request, then verify (257, 415-430: BLS.verifySingle, pairing at BLS.sol 44) against the stored G2 key, then the router's rngCallback (266) and collectFund on the deposit contract (196). The stored key equals the one the current generator 0xb24efe20 uses. Supra's router 0x23726e27 stores 0xb24efe20 as its generator (slot 4), so a callback from here is refused there; the owner 0x87226202 called only addFreeNodeToWhitelistBulk and updateDepositContract, and no round was traced from block 15,000,000. The owner can set a new key (390): one known operator, LOW, as for the current generator.

### Checks

- eth_getCode at block 26,588,000: 11,444 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,000: 0x872262026dc7c6ece9039a9bcdd3e4f87d7940e1
- Sourcify/Blockscout for 0xaeef3c744e07b4ceeb7469460f220c697b8fb8bc: verified, name SupraGeneratorContractL1
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Key, router and owner at block 26,588,000; the router's slot 4 as read for the current generator's card; the
  deposit contract's generator() read directly here.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; settled the open question: the deposit contract's own generator
  is also the current generator 0xb24efe20, so collectFund reverts for this old generator just as the router
  already refuses its callback; nothing can be taken through either path. Kept LOW.
