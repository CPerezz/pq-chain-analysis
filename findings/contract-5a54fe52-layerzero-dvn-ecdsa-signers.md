---
id: contract-5a54fe52-layerzero-dvn-ecdsa-signers
format: 2
title: LayerZero V1 oracle posts block hashes on a 2-of-2 ECDSA signer quorum
status: candidate
severity: LOW
justification: The owner can turn off the signature path by one call; its own ECDSA key or an upgrade could reopen
  it.
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5a54fe5234e811466d5366846283323c954310b2'
  code: decompiled
  code_url: code/0x8271b7c92bcbb93eedac68962b6f5ab92f1710e49f30bff76f475fc807d43efe.sol
  proxy_of: '0x3eea8d627ab6983fffc7027ee623fd7699343fc1'
  copies: 1
  upgradeable: 'yes'
  admin: '0x967baf657ec4d4b1cb00b06f7cc6e8ba604e3ac8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 59
impact: funds-loss
action: Switch the oracle to validators on post-quantum accounts, and move the owner and ProxyAdmin owner keys to
  such accounts.
evidence_level: bytecode
checks:
- id: uln-slot
  storage: '0x5a54fe5234e811466d5366846283323c954310b2'
  slot: '0x66'
  is: '0x0000000000000000000200024d73adb72bc3dd368966edd0f0b2148401a178e2'
  says: the oracle's uln is UltraLightNodeV2 0x4d73adb7...; legacy committee size 2 and threshold 2 are packed beside
    it
  for:
  - what
- id: uln-updatehash
  selector: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  fn: updateHash(uint16,bytes32,uint256,bytes32)
  says: the uln has updateHash, the call the recent execute carried
  for:
  - evidence-1
  - what
- id: uln-relayer-gate
  bytecode: '0x4d73adb72bc3dd368966edd0f0b2148401a178e2'
  has: 4c617965725a65726f3a20696e76616c69642072656c61796572
  says: 'the uln checks the app''s relayer (''LayerZero: invalid relayer'')'
  for:
  - what
- id: tx-exec
  tx: '0x358d0d2e48f63d6923bd3c3dd6110b5acaa3e4499d67663ee5ce78d2cd4e1c62'
  to: '0x5a54fe5234e811466d5366846283323c954310b2'
  ok: true
  says: execute is in use
  for:
  - evidence-1
  - what
- id: admin-set
  storage: '0x5a54fe5234e811466d5366846283323c954310b2'
  slot: '0x7777f7c76097c29638e9af98d6df845c9bfb2822f171e116183fb6248067c110'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the execute sender 0xb8ff877e... is an admin (mapping at slot 0x67)
  for:
  - notes
- id: owner-not-admin
  storage: '0x5a54fe5234e811466d5366846283323c954310b2'
  slot: '0xd41306bd33d56c0ffe1f22f05db0afd8c75fe4eb6e4feb47a7e73be31127ee94'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the oracle owner is not an admin, so its path below does not use an admin key
  for:
  - notes
- id: mode-flag
  storage: '0x5a54fe5234e811466d5366846283323c954310b2'
  slot: '0x71'
  is: '0x000000000000000000000000000000000000000000000000000100e000410044'
  says: 'byte 6 (the multisig-mode flag) is 1: the multisig path is on and the legacy validator path is off'
  for:
  - notes
- id: owner-flips-mode
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  data: '0x1c3ca45b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x18606e2abaa0ba15cc1d0d3b55521bd2247e4d2e'
  is: 0x
  says: the oracle owner can set the mode flag to 0 by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonadmin-cannot-flip
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  data: '0x1c3ca45b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Oracle: not admin'
  says: only the owner or an admin can flip the mode
  for:
  - evidence-2
- id: owner-sets-validator-only-in-legacy
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  data: '0x4623c91d000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x18606e2abaa0ba15cc1d0d3b55521bd2247e4d2e'
  reverts_with: 'MultiSigOracle: deprecated'
  says: the owner passes the owner check of the validator setter; only the mode flag stops it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonowner-cannot-set-validator
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  data: '0x4623c91d000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: the validator setter is owner-only
  for:
  - notes
- id: owner-sets-threshold-only-in-legacy
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  data: '0x793e64100000000000000000000000000000000000000000000000000000000000000001'
  from: '0x18606e2abaa0ba15cc1d0d3b55521bd2247e4d2e'
  reverts_with: 'MultiSigOracle: deprecated'
  says: the owner passes the owner check of setThreshold; only the mode flag stops it
  for:
  - notes
- id: validator-submit-gate
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  data: '0x46f83b500000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Oracle: not validator'
  says: the legacy hash submission is gated by msg.sender being a validator, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x18606e2abaa0ba15cc1d0d3b55521bd2247e4d2e'
  is: empty
  says: the oracle owner is an EOA
  for:
  - action
  - justification
  - what
- id: pa-owner
  call: '0x967baf657ec4d4b1cb00b06f7cc6e8ba604e3ac8'
  fn: owner()(address)
  is: '0x7b80f2924e3ad59a55f4bcc38ab63480599be6c8'
  says: the ProxyAdmin's owner
  for:
  - action
- id: pa-owner-eoa
  code: '0x7b80f2924e3ad59a55f4bcc38ab63480599be6c8'
  is: empty
  says: the ProxyAdmin owner is an EOA
  for:
  - justification
- id: signer1-set
  storage: '0x5a54fe5234e811466d5366846283323c954310b2'
  slot: '0x1603f25ffe38c30c73563e3a13b6510dd421021a43da230aa1f98c17abd72c07'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x1a8ed0d3... is a signer (mapping at slot 0x72)
  for:
  - notes
- id: signer2-set
  storage: '0x5a54fe5234e811466d5366846283323c954310b2'
  slot: '0x0cf73eea4b5b9a6773e48360db2573e6b325739f897f9f237bc5923f9e39c85f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x6ece61d2... is a signer (mapping at slot 0x72)
  for:
  - notes
- id: signer1-eoa
  code: '0x1a8ed0d3ad42c9019cc141aace7e5fb6e576b917'
  is: empty
  says: signer 1 has no code
  for:
  - evidence-1
- id: signer2-eoa
  code: '0x6ece61d29b90642941c41240da924690da145696'
  is: empty
  says: signer 2 has no code
  for:
  - evidence-1
- id: no-1271
  bytecode: '0x3eea8d627ab6983fffc7027ee623fd7699343fc1'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5a54fe5234e811466d5366846283323c954310b2'
  is: '0'
  says: the proxy holds no ETH
  for:
  - notes
- id: sel-execute
  selector: '0x3eea8d627ab6983fffc7027ee623fd7699343fc1'
  fn: execute(address,bytes,uint256,bytes)
  says: the code has execute
  for:
  - notes
- id: sel-verify
  selector: '0x3eea8d627ab6983fffc7027ee623fd7699343fc1'
  fn: verifySignatures(bytes32,bytes)
  says: the code verifies signatures
  for:
  - notes
- id: quorum
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  fn: quorum()(uint64)
  is: '2'
  says: two signatures are required
  for:
  - what
- id: signers
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  fn: signerSize()(uint64)
  is: '2'
  says: the set has two signers
  for:
  - what
- id: owner
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  fn: owner()(address)
  is: '0x18606e2abaa0ba15cc1d0d3b55521bd2247e4d2e'
  says: the oracle owner
  for:
  - justification
- id: exec-admin
  call: '0x5a54fe5234e811466d5366846283323c954310b2'
  data: '0x6c459a280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Oracle: not admin'
  says: execute is refused to a non-admin before any signature check
  for:
  - what
- id: not-impl-str
  bytecode: '0x3eea8d627ab6983fffc7027ee623fd7699343fc1'
  has: 4f7261636c653a206e6f7420696d706c656d656e746564
  says: 'the code refuses multisig calls with ''Oracle: not implemented'' when the mode flag is off'
  for:
  - justification
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review04)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: r-5a54fe52-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity: LOW requires one known operator to close the forgeable path; the owner''s call only
    relocates the forgeable key to its own EOA or an appointed validator''s EOA, so the path stays open under plain
    ECDSA. Closing it needs a ProxyAdmin upgrade (a different owner, a different key) or every OApp configuring
    this oracle moving away from it (several parties) — MEDIUM by the rubric.; justification/action: ''switch to
    validators on post-quantum accounts'' is an account migration, not a setting chan'
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-5): a LayerZero V1 MultiSigOracle posting block hashes to UltraLightNodeV2
    on a 2-of-2 ECDSA signer quorum; its owner EOA can switch it by one call to a legacy mode where appointed validators
    post hashes by calling it (a msg.sender check, no signature). The second refuter argued MEDIUM because that
    only moves the forgeable key to other ECDSA accounts; the reader keeps LOW: the rubric assumes accounts can
    move to post-quantum authorisation, and a validator that is such an account cannot be forged, so one known operator
    closes the path by a setting (the card''s action: switch to validators on post-quantum accounts and move the
    owner and ProxyAdmin owner keys there). Which apps use it is open (candidate). Re-rated MEDIUM to LOW.'
related: []
---

## What happens

This LayerZero V1 oracle posts block hashes to UltraLightNodeV2 when an admin calls execute with ECDSA signatures from both of its 2 signers. Its owner, one EOA, can switch it to validators it appoints; a forger of the owner key alone could post fake hashes, which apps' relayers must still prove.

## Evidence

- A [recent execute](https://etherscan.io/tx/0x358d0d2e48f63d6923bd3c3dd6110b5acaa3e4499d67663ee5ce78d2cd4e1c62) posts a hash to UltraLightNodeV2 with two ECDSA signer accounts.
- The [implementation](https://etherscan.io/address/0x3eea8d627ab6983fffc7027ee623fd7699343fc1#code) lets the owner clear its multisig mode, then appoint validators who post hashes without signatures.

## Reviewer notes

### Mechanism

Proxy 0x5a54fe52 runs unverified 0x3eea8d62, a LayerZero V1 MultiSigOracle whose uln (slot 0x66) is UltraLightNodeV2 0x4d73adb7. In multisig mode (byte 6 of slot 0x71 is 1) an admin (0xb8ff877e) calls execute, which refuses non-admins, then requires 2 ECDSA signatures from the 2 stored signers, and forwards updateHash to the uln. The owner EOA 0x18606e2a (not an admin) can call 0x1c3ca45b(0) to clear the flag; then execute reverts 'Oracle: not implemented' (eth_call of the tx 0x358d0d2e input from its sender at block 26,435,125 with slot 0x71 overridden to flag 0), the owner adds validators (0x4623c91d) and sets the threshold, and validators post hashes by msg.sender with no signature. That closes the ECDSA path by one call if the validators run post-quantum accounts. The owner's own ECDSA key could reopen it, and the ProxyAdmin 0x967baf65 owner EOA 0x7b80f292 can upgrade the code. A posted hash still needs the app's relayer to prove a packet in the uln.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for signers with code: the implementation has no such selector.
- Ruled out: Funds in the oracle: it holds no ETH; the money at stake sits in the apps that use it, which only logs show.

### Questions

- Which LayerZero V1 apps use 0x5a54fe5234e811466d5366846283323c954310b2 as their oracle in UltraLightNodeV2 0x4d73adb72bc3dd368966edd0f0b2148401a178e2 at block 26,438,999, and what do they hold? Needs the uln's app config logs.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
