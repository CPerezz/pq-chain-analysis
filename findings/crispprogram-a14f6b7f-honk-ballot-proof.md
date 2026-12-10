---
id: crispprogram-a14f6b7f-honk-ballot-proof
format: 2
title: CRISP voting accepts ballots on quantum-forgeable Honk proofs
status: confirmed
severity: MEDIUM
justification: Forged ballot proofs could change a vote's tally; the fix is a new program that Interfold enables instead.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa14f6b7fa442844cc2a914e68f1fa6da98aef9e9"
  name: "CRISPProgram"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa14f6b7fa442844cc2a914e68f1fa6da98aef9e9#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x652a31c669f9ab37f6040f279139a75d04f2679e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deploy the program with a post-quantum (hash-based) ballot verifier and have Interfold enable it instead.
evidence_level: source
checks:
- id: verify
  source: '0xa14f6b7fa442844cc2a914e68f1fa6da98aef9e9'
  file: project/contracts/CRISPProgram.sol
  line: 882
  has: 'if (!verifier.verify(noirProof, noirPublicInputs)) {'
  says: 'an input is refused unless the round''s Honk verifier accepts its ballot proof'
  for:
  - what
  - evidence-1
- id: publish
  source: '0xa14f6b7fa442844cc2a914e68f1fa6da98aef9e9'
  file: project/contracts/CRISPProgram.sol
  line: 727
  has: 'bytes32 id = _verifyInputProof(e3Id, e3, noirProof, slotAddress, encryptedVoteCommitment, encryptedVoteHash, parentIndexPlusOne);'
  says: 'publishInput, open to anyone, runs that check before the ballot is recorded'
  for:
  - what
  - evidence-1
- id: imm1
  source: '0xa14f6b7fa442844cc2a914e68f1fa6da98aef9e9'
  file: project/contracts/CRISPProgram.sol
  line: 174
  has: 'IHonkVerifier private immutable honkVerifier;'
  says: 'the verifier for Merkle-census rounds is immutable'
  for:
  - justification
  - action
- id: imm2
  source: '0xa14f6b7fa442844cc2a914e68f1fa6da98aef9e9'
  file: project/contracts/CRISPProgram.sol
  line: 177
  has: 'IHonkVerifier private immutable onchainHonkVerifier;'
  says: 'the verifier for on-chain-census rounds is immutable'
  for:
  - justification
  - action
- id: hv1
  bytecode: '0xa14f6b7fa442844cc2a914e68f1fa6da98aef9e9'
  has: 6439972d1cb97416e16ba13c7ac4cb50fa2995c6
  says: 'the program''s code embeds the Honk verifier 0x6439972d'
  for:
  - what
  - notes
- id: hv2
  bytecode: '0xa14f6b7fa442844cc2a914e68f1fa6da98aef9e9'
  has: fa711e5fc9de0088491c5021821116a0999da286
  says: 'the program''s code embeds the Honk verifier 0xfa711e5f'
  for:
  - what
  - notes
- id: pairing
  source: '0x6439972d1cb97416e16ba13c7ac4cb50fa2995c6'
  file: project/contracts/verifiers/CRISPVerifier.sol
  line: 1933
  has: '(bool success, bytes memory result) = address(0x08).staticcall(input);'
  says: 'the Honk verifier ends in the BN254 pairing precompile at address 8'
  for:
  - what
  - evidence-1
  - justification
- id: bound
  call: '0xa14f6b7fa442844cc2a914e68f1fa6da98aef9e9'
  fn: 'interfold()(address)'
  is: '0x28cF63B459e6218C69EA97ea7D90541cf648c715'
  says: 'the program is bound to the Interfold proxy 0x28cf63b4'
  for:
  - evidence-2
- id: enabled
  call: '0x28cf63b459e6218c69ea97ea7d90541cf648c715'
  fn: 'e3Programs(address)(bool)'
  args:
  - '0xa14f6b7fa442844cc2a914e68f1fa6da98aef9e9'
  is: true
  says: 'Interfold lists this program as an enabled E3 program'
  for:
  - evidence-2
- id: output-stored
  source: '0x197e31ea4e804177b28930e05ee5a96513728cf8'
  file: project/contracts/Interfold.sol
  line: 468
  has: 'e3s[e3Id].plaintextOutput = plaintextOutput;'
  says: 'Interfold only stores a round''s decrypted result'
  for:
  - notes
- id: rewards-anyway
  source: '0x197e31ea4e804177b28930e05ee5a96513728cf8'
  file: project/contracts/Interfold.sol
  line: 475
  has: '_distributeRewards(e3Id);'
  says: 'the committee is paid once a result is published, whatever the result says'
  for:
  - notes
- id: tally-view
  source: '0xa14f6b7fa442844cc2a914e68f1fa6da98aef9e9'
  file: project/contracts/CRISPProgram.sol
  line: 968
  has: 'bytes memory output = interfold.getE3(e3Id).plaintextOutput;'
  says: 'the program decodes the tally from that stored result in a view function'
  for:
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a25e73-e6f5-77ac-8777-939d973e31fb, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify, publish and pairing show ballots gated by an immutable BN254 Honk verifier (imm1, imm2); output-stored and rewards-anyway show nothing moves on the tally"
  claims: "2ab15439867a581ec531ea463bf79ac0af84a836f5256335bbb6557dd330935b"
related: []
---

## What happens

CRISP runs encrypted votes for Interfold: a ballot is recorded only if a Honk proof over BN254 shows the voter is eligible and the ballot is well formed. With the setup's secret, which a quantum computer could recover, forged proofs could cast ballots for anyone and change a round's tally.

## Evidence

- [publishInput](https://etherscan.io/address/0xa14f6b7fa442844cc2a914e68f1fa6da98aef9e9#code) records a ballot only after the round's immutable [Honk verifier](https://etherscan.io/address/0x6439972d1cb97416e16ba13c7ac4cb50fa2995c6#code) accepts its proof, which ends in a BN254 pairing.
- [Interfold](https://etherscan.io/address/0x28cf63b459e6218c69ea97ea7d90541cf648c715) lists this program as enabled, and the program is bound to it.

## Reviewer notes

### Mechanism

`publishInput` (line 709) decodes the ballot and calls `_verifyInputProof` (line 727), which builds nine public inputs (parent commitment, the voter's ballot digest, slot, eligibility root or voting power, option count, ciphertext commitment, committee key) and requires `verifier.verify` (line 882) from `_eligibility`: `honkVerifier` for Merkle-census rounds, `onchainHonkVerifier` for token-census rounds (immutable, lines 174 and 177; addresses 0x6439972d and 0xfa711e5f, embedded in the runtime code). Both are Barretenberg Honk verifiers on BN254 whose final check is a pairing at precompile 8 (CRISPVerifier.sol line 1933). The accepted ballot is appended to the round's input tree and counted in the tally that `verify` later binds through the OpenVM compute proof. Eligibility and the voter's signature over the ballot digest are proved inside the circuit, so with the trapdoor a forged proof casts a ballot for any slot, with any weight the circuit would allow. The verifiers are immutable and the owner can only set the Merkle root and the OpenVM verifier; the fix is a new program that Interfold enables instead.

### Checks

- Header facts: this address at block 26,590,000; verified; owner 0x652a31c6.
- No round has used this program yet (no transaction to it); Interfold's proxy has 50 transactions.
- Ruled out: an owner swap of the ballot verifiers: no setter writes `honkVerifier` or `onchainHonkVerifier`.
- What a tally decides on chain: nothing moves on it. Interfold's publishPlaintextOutput stores the result (Interfold.sol line 468) and pays the committee's rewards whatever it says (line 475); CRISP's decodeTally (line 968) only reads it back. A forged ballot changes the published result, which off-chain readers trust; no funds or permissions follow on chain, so impact is liveness (the vote stops being reliable).

### History

- 2026-12-10: checked by casparschwa (#1048): a tally releases nothing on chain; impact set to liveness, MEDIUM kept (step 3: the fix is a new program that Interfold enables). Confirmed.
- 2026-12-09: created at block 26,507,643 (task #465: deployed after the study's snapshot). Judgment written: immutable BN254 Honk ballot verifiers; MEDIUM as the fix is a new program that rounds move to.
