---
id: onchainproposer-e13e7aa1-verifier-in-storage
format: 2
title: This ethrex rollup publishes withdrawals on quantum-forgeable proofs
status: confirmed
severity: MEDIUM
justification: A recovered sequencer key opens the owner gate, so a forged SP1 proof pays out withdrawals; the fix is an upgrade.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xe13e7aa1b8992f20bbc7b7d7dbc9294a1a8f6400"
  name: "OnChainProposer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe13e7aa1b8992f20bbc7b7d7dbc9294a1a8f6400#code
  proxy_of: "0xd4c9596d0c677da9deb259911495357941d3f160"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x057f9151299c389a7e638e22b6f43565fe78e9f2"
value:
  usd: 305
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the proposer to replace SP1 verification with a compatible post-quantum proof scheme.
evidence_level: source
checks:
- id: owner-code
  code: '0x057f9151299c389a7e638e22b6f43565fe78e9f2'
  is: contract
  says: The proposer's owner is the ethrex Timelock contract.
  for: [notes]
- id: initialized-version
  storage: '0xe13e7aa1b8992f20bbc7b7d7dbc9294a1a8f6400'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: Initializable version 3 is spent; the patch cannot be repeated.
  for: [justification, action, notes]
- id: 'getter'
  call: '0xe13e7aa1b8992f20bbc7b7d7dbc9294a1a8f6400'
  fn: 'SP1_VERIFIER_ADDRESS()(address)'
  is: '0x50acfbedecf4cbe350e1a86fc6f03a821772f1e5'
  says: 'the proposer keeps its SP1 verifier''s address in storage'
  for:
  - what
  - evidence-1
- id: 'require'
  call: '0xe13e7aa1b8992f20bbc7b7d7dbc9294a1a8f6400'
  fn: 'REQUIRE_SP1_PROOF()(bool)'
  is: true
  says: 'an SP1 proof is required'
  for:
  - what
- id: 'norisc0'
  call: '0xe13e7aa1b8992f20bbc7b7d7dbc9294a1a8f6400'
  fn: 'REQUIRE_RISC0_PROOF()(bool)'
  is: false
  says: 'no RISC Zero proof is required beside it'
  for:
  - what
- id: 'notdx'
  call: '0xe13e7aa1b8992f20bbc7b7d7dbc9294a1a8f6400'
  fn: 'REQUIRE_TDX_PROOF()(bool)'
  is: false
  says: 'no TDX attestation is required beside it'
  for:
  - what
- id: 'verify-call'
  source: '0xd4c9596d0c677da9deb259911495357941d3f160'
  file: 'ethrex-v9/crates/l2/contracts/src/l1/OnChainProposer.sol'
  line: 507
  has: 'ISP1Verifier(SP1_VERIFIER_ADDRESS).verifyProof('
  says: 'verifyBatch checks the batch with the stored SP1 verifier'
  for:
  - what
  - evidence-1
- id: 'withdrawals'
  source: '0xd4c9596d0c677da9deb259911495357941d3f160'
  file: 'ethrex-v9/crates/l2/contracts/src/l1/OnChainProposer.sol'
  line: 346
  has: 'ICommonBridge(BRIDGE).publishWithdrawals('
  says: 'a verified batch publishes its withdrawals to the bridge'
  for:
  - what
  - justification
- id: 'setter'
  source: '0xd4c9596d0c677da9deb259911495357941d3f160'
  file: 'ethrex-v9/crates/l2/contracts/src/l1/OnChainProposer.sol'
  line: 261
  has: 'SP1_VERIFIER_ADDRESS = sp1verifier;'
  says: The owner-only version-3 patch assigns the verifier, but that version is already spent.
  for:
  - justification
  - action
- id: 'bridge'
  call: '0xe13e7aa1b8992f20bbc7b7d7dbc9294a1a8f6400'
  fn: 'BRIDGE()(address)'
  is: '0x74f7018a6dd21d47e7d2ee6507624d3df844283c'
  says: 'the rollup''s bridge'
  for:
  - notes
- id: 'bn254-sp1'
  bytecode: '0x50acfbedecf4cbe350e1a86fc6f03a821772f1e5'
  has: '30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47'
  says: 'the sp1 verifier''s code embeds BN254''s base field modulus'
  for:
  - what
  - evidence-2
- id: 'payout'
  source: '0x07d6122b7673642ac1313bee2f57aab677fd12e8'
  file: 'contracts/v9/l1/CommonBridge.sol'
  line: 568
  has: '(bool success, ) = payable(msg.sender).call{value: claimedAmount}("");'
  says: 'a claim against a verified batch pays its claimer ETH out of the bridge'
  for:
  - notes
- id: 'bridge-eth'
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: 'getEthBalance(address)(uint256)'
  args:
  - '0x74f7018a6dd21d47e7d2ee6507624d3df844283c'
  is: '212080000000000000'
  says: 'ETH held by the bridge, in wei'
  for:
  - notes
- id: chain-id
  call: '0xe13e7aa1b8992f20bbc7b7d7dbc9294a1a8f6400'
  fn: 'CHAIN_ID()(uint256)'
  is: 65536001
  says: 'the rollup''s L2 chain id'
  for:
  - notes
- id: timelock-verify
  source: '0x88c5b3ac008bc30436e6f656aaeab4f27abd19a5'
  file: 'Timelock.sol'
  lines: [117, 118]
  has: 'bytes memory tdxSignature ) external onlyRole(SEQUENCER) {'
  says: 'the owner Timelock lets a sequencer call verifyBatch, which then calls the proposer as owner'
  for:
  - justification
  - notes
- id: sequencer-1
  call: '0x057f9151299c389a7e638e22b6f43565fe78e9f2'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x627ab07b7d1e807a81e987070dfc0a2d891e418df2b352b2282d752b91f53b71', '0x02dbc64f5bcc712383e2c15a4ed92662051575bc']
  is: true
  says: 'one SEQUENCER is an EOA'
  for:
  - justification
  - notes
- id: sequencer-2
  call: '0x057f9151299c389a7e638e22b6f43565fe78e9f2'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x627ab07b7d1e807a81e987070dfc0a2d891e418df2b352b2282d752b91f53b71', '0x8b39406107789fd97fef2ccaea15f3c9d1a3c6e0']
  is: true
  says: 'the other SEQUENCER is an EOA'
  for:
  - justification
  - notes
- id: sequencer-1-eoa
  code: '0x02dbc64f5bcc712383e2c15a4ed92662051575bc'
  is: empty
  says: 'the first sequencer has no code'
  for:
  - justification
  - notes
- id: sequencer-2-eoa
  code: '0x8b39406107789fd97fef2ccaea15f3c9d1a3c6e0'
  is: empty
  says: 'the second sequencer has no code'
  for:
  - justification
  - notes
- id: sequencer-1-signed
  nonce: '0x02dbc64f5bcc712383e2c15a4ed92662051575bc'
  min: 1
  says: 'the first sequencer has sent transactions, so its public key is on chain'
  for:
  - justification
  - notes
- id: sequencer-2-signed
  nonce: '0x8b39406107789fd97fef2ccaea15f3c9d1a3c6e0'
  min: 1
  says: 'the second sequencer has sent transactions, so its public key is on chain'
  for:
  - justification
  - notes
- id: council-safe
  call: '0x1a81c9e50471b00f53532eb709d72b4ab0ded9bb'
  fn: 'getThreshold()(uint256)'
  is: 2
  says: 'the security council is a 2-of-4 Safe'
  for:
  - notes
- id: council-owners
  call: '0x1a81c9e50471b00f53532eb709d72b4ab0ded9bb'
  fn: 'getOwners()(address[])'
  is:
  - '0x03b1451fe8217dba89a13eac7d7505c5f3cfd8fc'
  - '0xe8ff2032a7f9a46860828a34ade96d0a25d3ebf1'
  - '0x43007418865712b6ae6b0410deedb07b69c3fae5'
  - '0x631ca2248ff2d47ad54146306cb635be5a30c00e'
  says: 'the Safe''s four signers'
  for:
  - notes
- id: council-admin
  call: '0x057f9151299c389a7e638e22b6f43565fe78e9f2'
  fn: 'hasRole(bytes32,address)(bool)'
  args: ['0x0000000000000000000000000000000000000000000000000000000000000000', '0x1a81c9e50471b00f53532eb709d72b4ab0ded9bb']
  is: true
  says: 'the Safe holds the Timelock''s admin role'
  for:
  - notes
- id: ethrex-author
  source: '0xd4c9596d0c677da9deb259911495357941d3f160'
  file: 'IOnChainProposer.sol'
  line: 7
  has: '@author LambdaClass'
  says: 'the proposer''s interface is ethrex code by LambdaClass'
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawals (line 346) and payout (CommonBridge.sol 568): a verified batch's withdrawals are paid in ETH from bridge 0x74f7018a; 0.21208 ETH = 304.59 USD, rounding to 305"
  claims: "5920f8ed54c9cbf95f56b4152d1c45b36da10e86f274d982c24613f9a2625754"
- who: "skylenet:T-01a25ad7-b01a-70da-93c6-bf0cbb4c2557, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner-gated verifyBatch checks the stored SP1 verifier; pinned reads and bridge source support the conditional forged-withdrawal claim and the spent version-3 patch."
  claims: "b542cc984e4a74ba72e5b5891e410abe7facddc4c838de00d85927ec1f8003bc"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyBatch is owner-only at the proposer and the ethrex Timelock's verifyBatch is onlyRole(SEQUENCER), held by two EOAs (nonces 470, 471), so a recovered key opens the gate; the fix is an upgrade."
  claims: "186aec1afc55e4543c86384fb407f8772625f30a88c1d4d3c06d63a1a20da925"
related: []
---

## What happens

This proposer requires its owner's authorization and an SP1 proof to verify batches. SP1 ends in a BN254 Groth16 check. A quantum attacker who can also obtain owner authorization can submit forged proofs for false bridge withdrawals; proof forgery alone does not pass the owner gate.

## Evidence

- [verifyBatch](https://etherscan.io/address/0xd4c9596d0c677da9deb259911495357941d3f160#code) checks the proof with SP1_VERIFIER_ADDRESS, the only proof required here.
- The stored [SP1 verifier](https://etherscan.io/address/0x50acfbedecf4cbe350e1a86fc6f03a821772f1e5#code) is a BN254 Groth16 verifier.

## Reviewer notes

### Mechanism

verifyBatch (OnChainProposer.sol line 402, owner only) checks the SP1 proof against SP1_VERIFIER_ADDRESS (line 507) when REQUIRE_SP1_PROOF; RISC Zero and TDX are off at the block. A verified batch makes its withdrawals claimable on the CommonBridge (publishWithdrawals, line 346). SP1_VERIFIER_ADDRESS is storage, set at initialize and by the owner's initializeSp1Patch (line 261); it points at SP1 v5.0.0's Groth16 verifier, which has its own card. The owner is the ethrex Timelock (0x057f9151299c389a7e638e22b6f43565fe78e9f2), whose verifyBatch (Timelock.sol line 110) is onlyRole(SEQUENCER): the two sequencers call it, and it calls the proposer as owner. Both sequencers have no code and have sent transactions, so a recovered key passes the owner gate. The Timelock's admin and security council are the 2-of-4 Safe 0x1a81c9e5.

### Checks

- eth_getCode at block 26,588,000: 130 bytes
- EIP-1967 implementation slot at block 26,588,000: 0xd4c9596d0c677da9deb259911495357941d3f160
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,588,000: 0x057f9151299c389a7e638e22b6f43565fe78e9f2
- Sourcify/Blockscout for 0xe13e7aa1b8992f20bbc7b7d7dbc9294a1a8f6400: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xd4c9596d0c677da9deb259911495357941d3f160: verified, name OnChainProposer
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- Found from XATU traces: calls from the proxy to the SP1 gateway; the proposer now points directly at 0x50acfbed (read at the block).
- Escrow: a forged batch's withdrawals (publishWithdrawals, line 346) become claimable against CommonBridge, which pays ETH out on claimWithdrawal (CommonBridge.sol line 568); the bridge holds 0.21208 ETH at the block, 305 USD (bridge-eth).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #309.
- 2026-12-09: valued at the bridge's escrow (was 0, held).
- 2026-12-09: LOW to MEDIUM by the lead's #452 ruling: the patch is not a repeatable setting and the remedy is an upgrade. Owner authorization remains unproven.
- 2026-12-09: both questions answered: the owner is the ethrex Timelock 0x057f9151299c389a7e638e22b6f43565fe78e9f2 (a UUPS proxy to a TimelockController, 3-day minimum delay), and its verifyBatch is onlyRole(SEQUENCER) with two holders, both EOAs (nonce 470 and 471 at the block), whose public keys are therefore on chain. The Timelock's admin role and SECURITY_COUNCIL belong to the 2-of-4 Safe 0x1a81c9e50471b00f53532eb709d72b4ab0ded9bb. The rollup's L2 chain id is 65536001, its bridge 0x74f7018a, and its code is ethrex v9 by LambdaClass (the operator has no name on chain).
- 2026-12-09: confirmed at block 26,588,000: the proxy and implementation slots, the stored SP1 verifier and the inference flags, the ethrex Timelock and its sequencer EOAs, and the bridge escrow the forged batch would drain; wording read for a classical BN254 attacker.
