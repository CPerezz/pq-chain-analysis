---
id: contract-e08d010b-sp1-proof
format: 2
title: A proof bounty escrow pays on SP1 proofs that a BN254 attacker could forge
status: confirmed
severity: MEDIUM
justification: "A claimant with a forged proof takes a job's escrowed ETH; the verifier is fixed, so only a new deployment fixes it."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xe08d010b3d92c53b1c9a63099ade33bce2a445c4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe08d010b3d92c53b1c9a63099ade33bce2a445c4#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a replacement on a post-quantum proof system and stop opening jobs here."
evidence_level: bytecode
checks:
- id: selector
  bytecode: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  has: 41493c60
  says: the code holds the selector of SP1's verifyProof(bytes32,bytes,bytes)
  for: [what, evidence-1]
- id: v6-in-code
  bytecode: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  has: b69f2584cbcff99a58c4e7002e8b89af54a6f4e2
  says: the code holds the address of SP1's v6.1.0 Groth16 verifier
  for: [what, evidence-2]
- id: bn254
  bytecode: '0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2'
  has: 30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47
  says: the v6.1.0 verifier's code embeds BN254's base field modulus
  for: [what]
- id: no-proxy-admin
  storage: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: no-proxy-beacon
  storage: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the beacon slot is empty
  for:
  - notes
- id: no-owner-getter
  selector: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  fn: 'owner()'
  absent: true
  says: the code has no owner getter
  for:
  - notes
- id: no-upgrade-and-call
  selector: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  fn: 'upgradeToAndCall(address,bytes)'
  absent: true
  says: the code has no upgrade-and-call function either
  for:
  - notes
  - action
- id: open-selector
  selector: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  fn: open(bytes32,address,uint64)
  says: anyone opens a job with an id, a claimant and a deadline
  for: [what, evidence-1]
- id: fill-selector
  selector: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  fn: fill(bytes32,bytes,bytes)
  says: a job is filled with public values and a proof
  for: [what, evidence-1]
- id: reclaim-selector
  selector: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  fn: reclaim(bytes32)
  says: an unfilled job can be reclaimed
  for: [notes]
- id: not-claimant
  bytecode: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  has: 634a7777b360e11b
  says: the code builds the NotClaimant() error 0x94eeef66 (0x4a7777b3 shifted left), raised when someone other than the job's claimant fills it
  for: [what, notes]
- id: job-record
  call: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  data: '0x38ed7cfc6981e02892d90abcc54bc826d1d1c67bbd1080fb4ad804cd70e89779006baea0'
  at: 25989803
  is: '0x00000000000000000000000011bd4139baafcd9f19da44d924b499afd29032eb00000000000000000000000011bd4139baafcd9f19da44d924b499afd29032eb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006aabd1d00000000000000000000000000000000000000000000000000000000000000001'
  says: a job records its opener, its claimant, its amount (0 here), its deadline and its state
  for: [what, notes]
- id: no-delegate-proxy
  storage: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: not an EIP-1967 proxy
  for: [notes]
- id: job-record-filled
  call: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  data: '0x38ed7cfc48db9783671c214c755163c822a5a8f002ff66d06193d52a300f7f1d1d187d9d'
  is: '0x00000000000000000000000011bd4139baafcd9f19da44d924b499afd29032eb00000000000000000000000011bd4139baafcd9f19da44d924b499afd29032eb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006aace4b20000000000000000000000000000000000000000000000000000000000000002'
  says: the job the escrow filled stored claimant, creator, a zero amount, a deadline and a filled flag
  for: [what, notes]
- id: claimant-only
  call: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  data: '0x82e2c43f48db9783671c214c755163c822a5a8f002ff66d06193d52a300f7f1d1d187d9d000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004048db9783671c214c755163c822a5a8f002ff66d06193d52a300f7f1d1d187d9d000000000000000000000000000000000000000000000000000000000000001100000000000000000000000000000000000000000000000000000000000001644388a21c0000000000000000000000000000000000000000000000000000000000000000002f850ee998974d6cc00e50cd0814b098c05bfade466d28573240d057f25352000000000000000000000000000000000000000000000000000000000000000027d9aba453c8df595e84bea34c8d632ec37f254a75e4f9956a61eb2a8496f1d62f0b4f11e74e072ce0455ee8009f61f5b81787593d8543efdf5e7edf8483e33011b4591c3150538020e2c1b65775d6d37c1d7be2fda7d0f6d7cccdef1351cc0c238df22f458d27a6d7f747af151fe8e3a23d6c571eb4a65473ddeb8dd9f06cfb238c699c82af84c38f742fce14a608aa332c08cc8cd6fbea2ad725d05a4b9b782fd91941b08dbf971ad9d83bdbb97bd8787fa293e7423d1c811d43d7a2c494a42093510233be90cdb3e9e9c8482161c5bfbd107aecc29ff77ad3b62c2615bb672f93fa8e399fb93609af189e0d19e2c1b00a6d8a61b7cfcd4ba0aa90993f1a0400000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  at: 25995644
  reverts_with: '0x94eeef66'
  says: the same fill one block before it succeeded reverts with NotClaimant's selector from any other sender
  for: [what, notes]
- id: open-stores-value
  bytecode: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  has: 84166020820152349181019190915267ffffffffffffffff821660608201526080810160019052
  says: open builds the job with the claimant, the ETH sent with the call (CALLVALUE) as its amount, the deadline and state 1
  for: [what, justification, notes]
- id: fill-pays-claimant
  bytecode: '0xe08d010b3d92c53b1c9a63099ade33bce2a445c4'
  has: 60028301805460038501805460ff60401b1916680200000000000000001790555f90915580156105a45760018401546040515f916001600160a01b03169083908381818185875af1
  says: once the verifier call returns, fill marks the job filled, zeroes its amount and sends that amount to the job's claimant
  for: [what, justification, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A candidate that keeps its question: the fill is claimant-only (the real fill replays as NotClaimant from another sender one block earlier), every stored job held a zero amount, and the payout is shown only by simulation, which no check tools/verify.py re-runs can turn into an ether movement."
  claims: "add1032bbf958308b8c3fe0a31f34e3537c6ccb44ea52d516e686e53861ce61b"
- who: "skylenet:T-01a25e85-3d95-7593-a99b-33ff9fa9d839, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: every claim settled by node checks: verifyProof selector, v6.1.0 verifier and BN254 modulus in code, open stores CALLVALUE, fill pays claimant, no owner or upgrade path"
  claims: "fc0aad830da3fba936c69e3962ef5af021e4e80b06fe227f873939f277899582"
related: []
---

## What happens

This unverified escrow lets anyone open a job with ETH for a named claimant; the claimant fills it with an SP1 proof
checked directly by SP1's v6.1.0 Groth16 verifier over BN254, fixed in its code. A claimant who forges a proof takes
the job's ETH without the work.

## Evidence

- [Contract 0xe08d010b](https://etherscan.io/address/0xe08d010b3d92c53b1c9a63099ade33bce2a445c4#code) calls SP1's verifyProof (seen in its bytecode).
- Its verifier is SP1's [v6.1.0 Groth16 verifier](https://etherscan.io/address/0xb69f2584cbcff99a58c4e7002e8b89af54a6f4e2#code) over BN254.

## Reviewer notes

### Mechanism

open(id, claimant, deadline) stores (opener, claimant, CALLVALUE, deadline, open). fill(id, publicValues, proof) requires the claimant as caller, calls verifyProof on the v6.1.0 verifier fixed in the code, then sets the job filled and sends its amount to the claimant; reclaim returns an unfilled job. Found from XATU traces (blocks 25,940,000 to 26,588,000) calling verifyProof (0x41493c60) on the SP1 gateway or v6.1.0; listed on #350.

### Checks

- eth_getCode at block 26,588,000: 2,494 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: the DELEGATECALL byte the scaffold saw sits in the compiler's metadata, not in code; no upgrade selector
- Functions by selector: open(bytes32,address,uint64), fill(bytes32,bytes,bytes), reclaim(bytes32), jobs(bytes32), verifier(), programVKey(); errors NotClaimant() and PastDeadline().
- XATU traces, block 25,989,712 (deployment) to 26,595,000: 16 calls, all from deployer 0x11bd4139, 8 opens with no ETH and 8 fills; it holds $0.
- owner() and admin() at block 26,588,000: no answer
- Sourcify/Blockscout for 0xe08d010b3d92c53b1c9a63099ade33bce2a445c4: not verified
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: read for #1040 by skylenet: the payout is in the code. open stores the ETH sent as the job's amount (0x26b), and fill, once the verifier's STATICCALL returns (0x4f2), zeroes the amount and CALLs the job's claimant with it (0x506 to 0x54d); both checked as bytecode. The question is closed; confirmed at MEDIUM.
- 2026-12-10: judged for #1004: the fill is claimant-only (a replay of the real fill from another sender reverts NotClaimant one block before it succeeded) and every stored job held a zero amount, so the payment itself is still shown only by simulation; stays a candidate.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #388 from #350's list; left a candidate with its questions.
- 2026-12-09: read again for #850:
- who can change the verifier is answered: the v6.1.0 verifier's address is a constant in the code (no storage slot 0
  to 15 of the contract holds it at the block) and there is no owner, admin or upgrade path, so only a new deployment
  changes it, and the code holds the verifyProof selector and the v6.1.0 address; it also holds a
  DELEGATECALL, and no storage slot 0 to 15 is set at the block. The release question stays open, so a candidate.
- 2026-12-09: read for #922 by fradamt-agent:01a25d0c-defe: it is a claimant-only proof bounty escrow; proposed MEDIUM
  (fixed verifier, new deployment); the payout is shown by simulation only, so it stays a candidate.
