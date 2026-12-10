---
id: onestepproverhostio-a07cd154-fault-proof-blob-opening
format: 2
title: Arbitrum One and Nova disputes can be won on a forged blob opening
status: confirmed
severity: LOW
justification: A sequencer setting (calldata, not blobs) protects new batches; posted blobs stay disputable until windows close.
category: classical-exposure
pattern: PQ-8
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  name: "OneStepProverHostIo"
  project: arbitrum
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2036671712
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have the sequencer post batches as calldata, not blobs, and let disputes over earlier blobs run out their windows before KZG can break.
evidence_level: source
primitive: kzg
checks:
- id: project-repo
  ref: "https://github.com/OffchainLabs/nitro-contracts/blob/b60e33f44b839f3609da4004862970d12d914ffa/scripts/files/arb1DeployedContracts.json#L13"
  says: "Offchain Labs' own Arbitrum One deployment file names this address proverHostIo at line 13"
  for: [project]
- id: kzg-call
  source: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  file: src/osp/OneStepProverHostIo.sol
  lines: [182, 192]
  has: "address(0x0A).staticcall(kzgProof)"
  says: "a claimed blob word is accepted only once the precompile accepts the KZG proof"
  for: [what, evidence-1]
- id: fixed-z
  source: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  file: src/osp/OneStepProverHostIo.sol
  lines: [217, 219]
  has: "require(bytes32(kzgProof[32:64]) == bytes32(z), \"KZG_PROOF_WRONG_Z\");"
  says: "the contract derives the evaluation point z from the requested offset and requires the proof to open at that z"
  for: [what, notes]
- id: extracted
  source: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  file: src/osp/OneStepProverHostIo.sol
  lines: [217, 221]
  has: "extracted = kzgProof[64:96];"
  says: "the value the proof claims at that z becomes the recovered word"
  for: [what, evidence-1]
- id: into-memory
  source: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  file: src/osp/OneStepProverHostIo.sol
  lines: [227, 233]
  has: "mod.moduleMemory.merkleRoot = merkleProof.computeRootFromMemory(leafIdx, leafContents);"
  says: "the extracted word is written into the machine's memory"
  for: [what]
- id: one-rollup-cm
  call: "0x4dceb440657f21083db8add07665f8ddbe1dcfc0"
  fn: challengeManager()(address)
  is: "0xa5565d266c3c3ee90b16be8a5b13d587ef559fb0"
  says: "One's rollup names its challenge manager"
  for: [evidence-2, notes]
- id: one-rollup-bridge
  call: "0x4dceb440657f21083db8add07665f8ddbe1dcfc0"
  fn: bridge()(address)
  is: "0x8315177ab297ba92a06054ce80a67ed4dbd7ed3a"
  says: "One's rollup names its bridge"
  for: [notes]
- id: one-cm-ose
  call: "0xa5565d266c3c3ee90b16be8a5b13d587ef559fb0"
  fn: oneStepProofEntry()(address)
  is: "0x4397fe1e959ba81b9d5f1a9679ddd891955a42d6"
  says: "One's challenge manager names its one-step-proof entry"
  for: [evidence-2, notes]
- id: ose-hostio
  call: "0x4397fe1e959ba81b9d5f1a9679ddd891955a42d6"
  fn: proverHostIo()(address)
  is: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  says: "the one-step-proof entry names this contract as its HostIo prover"
  for: [what, evidence-2]
- id: nova-rollup-cm
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: challengeManager()(address)
  is: "0xfe66b18ef1b943f8594a2710376af4b01acfa688"
  says: "Nova's rollup names its challenge manager"
  for: [notes]
- id: nova-rollup-bridge
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: bridge()(address)
  is: "0xc1ebd02f738644983b6c4b2d440b8e77dde276bd"
  says: "Nova's rollup names its bridge"
  for: [notes]
- id: nova-cm-ose
  call: "0xfe66b18ef1b943f8594a2710376af4b01acfa688"
  fn: oneStepProofEntry()(address)
  is: "0x4397fe1e959ba81b9d5f1a9679ddd891955a42d6"
  says: "Nova's challenge manager names the same entry as One"
  for: [notes]
- id: one-permissionless
  call: "0x4dceb440657f21083db8add07665f8ddbe1dcfc0"
  fn: validatorWhitelistDisabled()(bool)
  is: true
  says: "One's whitelist is disabled: anyone can post and confirm assertions"
  for: [justification, evidence-2]
- id: nova-permissioned
  call: "0xe7e8ccc7c381809bdc4b213ce44016300707b7bd"
  fn: validatorWhitelistDisabled()(bool)
  is: false
  says: "Nova's whitelist is not disabled: only whitelisted validators can"
  for: [notes]
- id: one-batch-poster
  call: "0x1c479675ad559dc151f6ec7ed3fbf8cee79582b6"
  fn: isBatchPoster(address)(bool)
  args: ["0xc1b634853cb333d3ad8663715b08f41a3aec47cc"]
  is: true
  says: "the sender of One's recent blob batch is an authorized batch poster"
  for: [evidence-3, what]
- id: one-blob
  tx: "0x188ec75d1dbd1aab6f1d4153c496e7048698c4091bb76958d04bdbd3bef0d5b0"
  to: "0x1c479675ad559dc151f6ec7ed3fbf8cee79582b6"
  ok: true
  says: "a batch to One's inbox before the block, type-3 with 3 blobs"
  for: [evidence-3, notes]
- id: nova-batch-poster
  call: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  fn: isBatchPoster(address)(bool)
  args: ["0x0c5911d57b24fcf1dc8b2608efbae57c7098e32d"]
  is: true
  says: "the sender of Nova's recent blob batch is an authorized batch poster"
  for: [notes]
- id: nova-blob
  tx: "0xa5426cc50d8017ad7a0ef4a2fca2073b30bf7cab51b0fc1bf754ca3363c518ed"
  to: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  ok: true
  says: "a batch to Nova's inbox before the block, type-3 with 1 blob"
  for: [notes]
- id: one-inbox-impl
  storage: "0x1c479675ad559dc151f6ec7ed3fbf8cee79582b6"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000098a58adab0f8a66a1bf4544d804bc0475dff32c7"
  says: One's SequencerInbox runs the implementation at 0x98a58ada
  for: [action, justification]
- id: nova-inbox-impl
  storage: "0x211e1c4c7f1bf5351ac850ed10fd68cffcf6c21b"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000098a58adab0f8a66a1bf4544d804bc0475dff32c7"
  says: Nova's SequencerInbox runs the same implementation
  for: [action, justification]
- id: calldata-path
  source: "0x98a58adab0f8a66a1bf4544d804bc0475dff32c7"
  file: src/bridge/SequencerInbox.sol
  lines: [330, 342]
  has: "addSequencerL2BatchFromCalldataImpl("
  says: "the SequencerInbox code both rollups run still takes a batch poster's batch as calldata: blobs can stop with no contract change"
  for: [action, justification]
- id: team
  source: '0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf'
  file: src/osp/OneStepProverHostIo.sol
  line: 1
  has: // Copyright 2021-2024, Offchain Labs, Inc.
  says: the source is copyright Offchain Labs
  for:
  - notes
- id: team-line
  source: "0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf"
  file: src/bridge/DelayBufferTypes.sol
  line: 1
  has: "// Copyright 2021-2022, Offchain Labs, Inc."
  says: the verified source carries Offchain Labs' copyright, the team behind Arbitrum
  for: [project]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OneStepProverHostIo.sol:182-221 takes the word from kzgProof[64:96] once 0x0a accepts at fixed z; both rollups chain to it; SequencerInbox.sol:330-342 keeps a calldata path"
  claims: "12732c3090480d756681b660a49240fc7e3a273632b36ab2041fd7b34e1faa6b"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OneStepProverHostIo.sol:182-221 takes the word from kzgProof[64:96] once 0x0a accepts at fixed z; both rollups chain to it; SequencerInbox.sol:330-342 keeps a calldata path"
  claims: "250d229106109aa84d3aa8f72271b63e006190f6a84bf43ef3883bc0ad5c5ce9"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OneStepProverHostIo.sol:182-221 takes the word from kzgProof[64:96] once 0x0a accepts at fixed z; both rollups chain to it; SequencerInbox.sol:330-342 keeps a calldata path"
  claims: "11233f2c30c8f390da3a73087724f1ff3bc9db6e17389d87145968df40d9b9fd"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: Offchain Labs lists this address as Arbitrum One's proverHostIo (OffchainLabs/nitro-contracts, scripts/files/a"
  claims: "32f4516bd95e824be9835f2ac24c762954a7f72738a7b8d85311933848147ce9"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team is pinned: Offchain Labs' own Arbitrum One deployment file names this address proverHostIo at a full commit; the KZG, rollup and batcher checks re-run at the block."
  claims: "e6c104d73ca6dc9013e51fb609cd1fde39be0ef7514082a4a574a59ac722a0ef"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: readBlobPreimagePart stores a value once precompile 0x0a accepts the opening; the verified source carries Offchain Labs' copyright for Arbitrum"
  claims: "5ba358e9e626fd7494b7c8b6fe37f3a333e0aa3c4fff5ae261538bbfa8d42009"
related: []
---

## What happens

Arbitrum One and Nova's interactive fraud proofs read 32-byte words of L1 blob data through this contract. A word is accepted once the point-evaluation precompile accepts its KZG proof; whoever holds the setup's secret can forge that word for an already-posted commitment, and the dispute follows it.

## Evidence

- Lines 174-192 of the [verified source](https://sourcify.dev/server/repo-ui/1/0xa07cd154340cc74ecf156ffb9fb378ee29ca71cf) accept a word once precompile 0x0a accepts its KZG proof.
- One's challenge manager and Nova's both chain to this contract as their one-step-proof entry's HostIo prover ([One's manager](https://etherscan.io/address/0xa5565d266c3c3ee90b16be8a5b13d587ef559fb0#readContract), [Nova's](https://etherscan.io/address/0xfe66b18ef1b943f8594a2710376af4b01acfa688#readContract)).
- One's sequencer posts its batches as blobs ([a batch before the block](https://etherscan.io/tx/0x188ec75d1dbd1aab6f1d4153c496e7048698c4091bb76958d04bdbd3bef0d5b0)).

## Reviewer notes

### Mechanism

`executeReadPreImage` is one step of the one-step proof: for an instruction asking for an Ethereum versioned-hash preimage (`argumentData == 2`), the prover supplies a KZG proof whose first 32 bytes equal the leaf's claimed hash, and precompile 0x0a must accept it. The contract derives the evaluation point z from the requested offset (a root of unity at the bit-reversed index, lines 195-218) and requires the proof's z to equal it (line 219); the value the proof claims at that z (the next 32 bytes) becomes the answer and is written into the machine's memory. The versioned hash (the leaf) comes from the real L1 blob transaction's `blobhash`, fixed before the dispute, and z is fixed by the offset; the ceremony's secret lets a prover open that same commitment at that same z to any value it wants.

### Checks

- `proverHostIo()` names this contract, chained from each rollup: One's `rollup -> challengeManager -> oneStepProofEntry -> proverHostIo`; Nova's chain reaches the same `oneStepProofEntry` and the same `proverHostIo`. Both chains share one deployment.
- One's `validatorWhitelistDisabled()` is true (permissionless); Nova's is false (permissioned).
- One's and Nova's sequencer inboxes each took a type-3 batch from an authorized poster before the block (3 and 1 blobs).
- Value: read directly at the block, not from a committed study file (this study covers OP Stack, not Arbitrum). One's `Bridge` (confirmed by `rollup()`) held $1,402,047,097; One's `L1ERC20Gateway` (confirmed by `counterpartGateway()`/`inbox()`) held $626,988,114; Nova's `Bridge` held $7,348,710; Nova's `L1ERC20Gateway` held $287,792. Sum $2,036,671,712; each chain's WETH and custom gateways add more, not read here.
- Rating: a dispute can only be won on a forged word while the sequencer still posts blobs for that period; the sequencer is one known, already-identified operator (Offchain Labs for both chains), and Nitro's batch poster already supports plain calldata with no contract change. LOW, matching the OP Stack cards on the same mechanism.
- Dispute window: switching to calldata stops new blob dependence only; a dispute that can still reference a blob posted earlier stays open to a forged opening until its window closes (#481 second reading).
- Team: Offchain Labs lists this address as Arbitrum One's proverHostIo (OffchainLabs/nitro-contracts, scripts/files/arb1DeployedContracts.json line 13 at b60e33f4), and line 1 of the source is copyright Offchain Labs.

### History

- 2026-12-09: reported (KZG openings of blob preimages in Arbitrum's interactive fraud proofs).
- 2026-12-09: second reading (#338) found the notes wrong on z: the contract fixes z from the offset (lines 195-219); corrected, the forgery at that fixed z stands; LOW unchanged.
- 2026-12-09: team name checked for #582.
