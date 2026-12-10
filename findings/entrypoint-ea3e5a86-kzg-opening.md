---
id: entrypoint-ea3e5a86-kzg-opening
format: 2
title: "A forged KZG opening wins a false fraud challenge and takes a sequencer's stake"
status: confirmed
severity: CRITICAL
justification: "A forged KZG opening makes an honest block look fraudulent: the challenger takes half the bond and the block rolls back."
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  name: "Entrypoint"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x2e991c2ae866b46c0ea5775ffea9d52b77ece150"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: "Deploy a rollup whose fraud proof does not rest on KZG openings, and move the sequencer stakes out of this contract, before a challenge."
evidence_level: source
checks:
- id: kzg
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: BlobData.sol
  line: 186
  has: "0x0A, // point evaluation precompile address"
  says: block data in blobs is checked with KZG openings
  for: [what, evidence-1]
- id: single
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: BlobData.sol
  line: 173
  has: "// Load the inputs for the point evaluation precompile into memory. The inputs to the point evaluation"
  says: each region word is opened at its own evaluation point
  for: [what, evidence-1]
- id: post
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: Entrypoint.sol
  line: 55
  has: "function post(BlockData memory data, uint256[] memory blobIndices) external {"
  says: sequencers post blocks with their data in blobs
  for: [what]
- id: withdraw
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: Withdraw.sol
  line: 31
  has: "function withdraw("
  says: withdrawals prove output leaves of posted blocks
  for: [what, evidence-1]
- id: challenge
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: TransactionChallenge.sol
  line: 36
  has: "function challengeTxZK("
  says: anyone may challenge a posted transaction by opening two blob regions
  for: [what, evidence-2]
- id: opening
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: TransactionChallenge.sol
  line: 59
  has: "validateRegionOpening(region);"
  says: the challenge trusts the opening to return the block's real data
  for: [what, evidence-2]
- id: slash-call
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: TransactionChallenge.sol
  line: 153
  has: "slash(data.sequencer, data.blockNr);"
  says: a proven fraud slashes the sequencer
  for: [what, evidence-2]
- id: rollback-call
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: TransactionChallenge.sol
  line: 154
  has: "rollback(data.blockNr, rollbackTargetBlock);"
  says: and rolls the chain back to before the challenged block
  for: [what, evidence-2]
- id: slash
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: SequencerRegistry.sol
  line: 86
  has: "function slash(address sequencer, uint256 blockNumber) internal {"
  says: slashing deactivates the sequencer and records the caller as challenger
  for: [what, evidence-3]
- id: challenger
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: SequencerRegistry.sol
  line: 95
  has: "sequencers[sequencer].challenger = payable(msg.sender);"
  says: the challenger is whoever sent the false challenge
  for: [what, evidence-3]
- id: half
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: SequencerRegistry.sol
  line: 115
  has: "(bool success,) = status.challenger.call{value: status.stakeAmount * STAKE_DIVISOR / 2}(\"\");"
  says: the challenger takes half the sequencer's stake after the window
  for: [what, evidence-3]
- id: window
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: SequencerRegistry.sol
  line: 19
  has: "uint256 constant CHALLENGE_WINDOW = 3600;"
  says: one hour passes before the reward can be claimed, and the stake cannot be withdrawn in it
  for: [what, notes]
- id: fund
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: SequencerRegistry.sol
  line: 75
  has: "function fund() external payable {"
  says: a sequencer's stake is ETH held by this contract
  for: [what, notes]
- id: stake-req
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: SequencerRegistry.sol
  line: 24
  has: "uint256 public requiredStake = 20 ether / STAKE_DIVISOR;"
  says: the bond is 20 ETH by default and the owner can raise it to 200
  for: [what, notes]
- id: immutable
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: Spine.sol
  line: 36
  has: "ITransferVerifier public immutable transactionZkVerifier;"
  says: the transaction verifier is immutable
  for: [justification, action, what]
- id: ctor
  source: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  file: Entrypoint.sol
  line: 38
  has: "transactionZkVerifier = _transactionZkVerifier;"
  says: it is set once, by the constructor
  for: [justification, action]
- id: no-set-verifier
  selector: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  fn: "setTransactionZkVerifier(address)"
  absent: true
  says: the owner has no function to replace it
  for: [justification, action]
- id: no-set-update-verifier
  selector: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  fn: "setPredictableUpdateVerifier(address)"
  absent: true
  says: nor the update verifier
  for: [justification, action]
- id: verifier-call
  call: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  fn: "transactionZkVerifier()(address)"
  is: "0x883083542841De5736e2158940254d634D461F43"
  says: the live verifier
  for: [what, evidence-2]
- id: no-upgrade
  bytecode: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  has: "4f1ef286"
  absent: true
  says: no upgradeToAndCall
  for: [justification, action, upgradeable]
- id: no-proxy
  storage: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: not a proxy
  for: [justification, action, notes, upgradeable]
- id: admin-slot
  storage: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: no proxy admin
  for: [justification, action]
- id: owner
  call: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  fn: "owner()(address)"
  is: "0x2e991c2Ae866B46c0EA5775fFEa9d52B77ECE150"
  says: one live owner, whose functions are the first-look list, the stake requirement and the ownership handover
  for: [notes, admin]
- id: stake-now
  call: "0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e"
  fn: "requiredStake()(uint256)"
  is: 0
  says: the owner set the requirement to zero on 2026-02-02
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: challengeTxZK opens blob words with the point-evaluation precompile (BlobData 186), then slashes and rolls back (TransactionChallenge 153-154); the challenger takes half the bond (Registry 115)."
  claims: "1ae9084681b823719732b4193bb00a2d8f33efbc17cc49002a82e9edfff51a1b"
related: []
---

## What happens

This privacy rollup opens blob data with KZG point evaluations when a block is challenged, and a proven fraud slashes the sequencer and rolls the chain back. An attacker with that classical computing who knows the ceremony's trapdoor opens a blob to false values and wins a false challenge.

## Evidence

- In the [verified source](https://etherscan.io/address/0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e#code), BlobData opens each blob word with the point-evaluation precompile, and Withdraw pays outputs of posted blocks.
- In TransactionChallenge.sol, [challengeTxZK](https://etherscan.io/address/0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e#code) trusts two such openings and calls slash then rollback when the opened transaction looks fraudulent.
- In SequencerRegistry.sol, [claimChallengeReward](https://etherscan.io/address/0xea3e5a86ad844a488081e6a23f7d7f931b7cdb3e#code) pays the challenger half the slashed stake an hour after the challenge.

## Reviewer notes

### Mechanism

Entrypoint 0xea3e5a86…db3e stores posted blocks with their blob indices; four challenge contracts prove fraud, and Withdraw pays output leaves. Both verifiers are `immutable` on Spine (35-36), set once by the constructor (36-40); no setter, no proxy, no upgrade. The owner (0x2e991c2a…, EOA nonce 20) manages first-look sequencers and requiredStake only.

validateRegionOpening (BlobData 142-151) calls validateSingle (160-176) per word, packing versioned hash, evaluation point, claimed word, commitment and proof into the 192 bytes of the point-evaluation precompile 0x0A (186), which checks the KZG proof against the ceremony's G2 point. challengeTxZK (TransactionChallenge 36-155) takes `region` and `extensionRegion`, requires their lengths to sum to 14 and the region at the transaction's memory address, opens both, decodes the transaction and checks a Groth16 proof over the opened words; if that proof fails (or the transfer registry approves the key) it calls `slash(data.sequencer, data.blockNr)` (153) and `rollback(data.blockNr, rollbackTargetBlock)` (154).

That check is a pairing against a point built from the ceremony's trapdoor, so whoever recovers it opens a fixed commitment C to any value y: with τ known, p'(X) = p(X) + c(X-τ) commits to the same point and p'(z) = y for c = (y - p(z))/(z - τ), and its quotient by (X-z) is a valid proof. The attacker thus chooses the opened words, makes an honest transaction's Groth16 inputs fail, and the challenge reaches slash and rollback; he supplies both regions, so the attack needs only the trapdoor.

Damage: the sequencer is deactivated with the challenger recorded (SequencerRegistry 86-99, 95), the chain is rolled back, and after CHALLENGE_WINDOW = 3600 s claimChallengeReward (108-120) sends the challenger `stakeAmount * STAKE_DIVISOR / 2` (115): half the bond, 10 to 100 ETH at the 20-200 ETH default. The sequencer cannot withdraw first, since exit is refused once challenged and a challenge can come any time.

At block 26,588,000: 7 transactions ever, the last on 2026-02-02, requiredStake 0, balance 10,000,000 wei, getCurrentBlocknumber 2. What it holds decides neither the finding nor its rating.

### Checks

- owner() 0x2e991c2ae866b46c0ea5775ffea9d52b77ece150, EOA, nonce 20; the only owner-only functions in the 38 files are addFirstLook, removeFirstLook, updateStakeRequirement and Solady's.
- selector scan: setTransactionZkVerifier 0xe29a0c8a and setPredictableUpdateVerifier 0xcdb7a8f7 absent from the runtime.
- the earlier "6 calls in 2025" was wrong: 7 transactions, all on 2026-01-30 and 2026-02-02. txs_90d 0 is right.

### History

- 2026-12-09: filed from issue #416 (uncarded app users of the curve census) by parithosh:01a257ba-645f.
- 2026-12-09: question answered: the challenge is the false opening's payoff, slashing the sequencer and paying the challenger half the bond. Wording moved to classical computing, severity CRITICAL, confirmed at block 26,588,000.
