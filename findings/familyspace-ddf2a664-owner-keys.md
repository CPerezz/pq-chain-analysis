---
id: familyspace-ddf2a664-owner-keys
format: 2
title: 'FamilySpace: a family wallet run by ECDSA member, owner and guardian keys'
status: confirmed
severity: MEDIUM
justification: Forged owner and guardian keys spend the wallet; its signers can only be ECDSA keys, so the fix is moving funds.
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xddf2a6644c1750e63eea74619c3b76535cbf5e0c"
  name: "FamilySpace"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xddf2a6644c1750e63eea74619c3b76535cbf5e0c#code
  proxy_of: "0x10c66f60adf0e747fa7c043e1a26f5cb32964314"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7a9e340ef549cfd3ae401e59c8a746d8abb936bb"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the wallet's funds to a wallet whose signers can be post-quantum; this wallet accepts only ECDSA signers.
evidence_level: source
checks:
- id: signer
  source: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  file: src/FamilySpace.sol
  line: 233
  has: 'address signer = ECDSA.recover(digest, sig.r, sig.vs);'
  says: execute recovers the signer of every action with ECDSA
  for: [what, evidence-1, justification, notes]
- id: owner-or-member
  source: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  file: src/FamilySpace.sol
  lines: [432, 434]
  has: 'if (_computeRoot(_leaf(signer), proof.slot, proof.siblings) != memberRoot) revert BadProof();'
  says: the signer passes as the owner, or as a member whose address is a leaf of the member tree
  for: [what, evidence-1, justification, notes]
- id: spend-role
  source: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  file: src/FamilySpace.sol
  line: 423
  has: 'if (_isSpend(kind) || kind == ActionKind.AddMember || kind == ActionKind.RemoveMember) return memberRole;'
  says: a member may sign a token or ETH transfer
  for: [what, justification, notes]
- id: guardian-cosign
  source: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  file: src/FamilySpace.sol
  lines: [437, 439]
  has: 'if (recovered != expected) revert BadGuardianSignature();'
  says: the guardian's co-signature is recovered with ECDSA too
  for: [what, evidence-1, justification, notes]
- id: spend
  source: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  file: src/FamilySpace.sol
  lines: [297, 299]
  has: '_transferOut(a);'
  says: a transfer action sends the wallet's tokens or ETH where the signed action says
  for: [what, notes]
- id: no-1271
  bytecode: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector, so no signer can be an account with code
  for: [justification, action, notes]
- id: no-1271-legacy
  bytecode: '0x10c66f60adf0e747fa7c043e1a26f5cb32964314'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [justification, action, notes]
- id: owner
  call: '0xddf2a6644c1750e63eea74619c3b76535cbf5e0c'
  fn: owner()(address)
  is: '0x7a9e340ef549cfd3ae401e59c8a746d8abb936bb'
  says: the wallet's owner at the block
  for: [evidence-2, notes]
- id: guardian
  call: '0xddf2a6644c1750e63eea74619c3b76535cbf5e0c'
  fn: guardian()(address)
  is: '0xacfe9f5b2c59c60dde4a58f3dd535dc21a7a8ef0'
  says: the wallet's guardian at the block
  for: [evidence-2, notes]
- id: published-tx
  tx: '0x9f7ed287c03b22c9d642c8a800f5cc971c1e13d6fa85da66b3e09ecf7be16457'
  to: '0xddf2a6644c1750e63eea74619c3b76535cbf5e0c'
  ok: true
  says: a relayer submitted an action signed by the owner and co-signed by the guardian
  for: [evidence-2, notes]
- id: published-sigs-valid
  call: '0xddf2a6644c1750e63eea74619c3b76535cbf5e0c'
  data: '0x01858a7e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006ae475a4000000000000000000000000000000000000000000000000000000006ae4770c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000008233118a5c8b2a30f64df2fe63b8b0bd9899c8a40000000000000000000000000000000000000000000000000000000000000000c5d8b593fe9b07137b3390307db3042c41902e9e3a667593bdfce5aba780c73c9a4544445135c98e8af36152f5df149b1e5345dfd05060c2c5621405d31ae17b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bea04b14cac090a332e2a9c45c3c166a1feb03c9db4dcdd8af81341641a7b003f648f376f59b226d4541a1d5b8f09a58ef0f1a0cf3167e2181d9ecfc4a41679700000000000000000000000000000000000000000000000000000000000000002976f09b2429cc60e5734267d5702cca0e7975c0202eefb38dd2b3c126db6a93fd47517474a597637d54038a0663d1d03b931b238de06b73e3c12cf443de6e8d47a8f5e8fa70be2760378067c9c6d410dd96be07820b4230c11254c7ff10c298aed19ca4bfe2365b1b33fa94744cd0c6a2d550506c7e7efc073879cb79459b9a6e6998a7da8b2db5c98eb853099d8caec63797b5283b7dac37b2ffb630a86e24181c19735bff23b55bc295fc0b60c1c5c7288209b261a08e26924598ce72404eecb408b290ab2920e63611ef1e8ca964aebb66ea5739f19d24b92094f28e44f8294bf9785e1391d24d52abf915636a73bdaa12ed29e85e21dae14c09d0f2e34bcf7e37a934683edec795e3529db8fac0863519c2419ba24c0f6e4efa86ec7d1a'
  from: '0xfacc1ca33cc8259dfbea3b0a91fb3dc21b8389fc'
  at: 26305072
  is: '0x'
  says: that transaction's calldata passes the signer and guardian checks at the block before it, so its signatures are the wallet's keys
  for: [evidence-2, notes]
- id: owner-then
  call: '0xddf2a6644c1750e63eea74619c3b76535cbf5e0c'
  fn: owner()(address)
  at: 26305072
  is: '0x7a9e340ef549cfd3ae401e59c8a746d8abb936bb'
  says: the owner was the same then
  for: [notes]
- id: guardian-then
  call: '0xddf2a6644c1750e63eea74619c3b76535cbf5e0c'
  fn: guardian()(address)
  at: 26305072
  is: '0xacfe9f5b2c59c60dde4a58f3dd535dc21a7a8ef0'
  says: the guardian was the same then
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: execute recovers the signer and guardian with ECDSA (FamilySpace.sol:233, 437-439), the code has neither isValidSignature selector, and the relayed action carries both keys' signatures."
  claims: "381ed9690a10a4f88c9f2cd123ba5a6ec46231cfb45b7279dc3cbcbdf52b32cb"
related:
- familyspace-ddf2a664-rotate-signer-before-migrating
---

## What happens

This family wallet moves its funds on an action signed with ECDSA by its owner or a member and, while a guardian is set, co-signed with ECDSA by the guardian. A quantum attacker who derives the owner's and the guardian's keys signs a transfer to itself. No signer can be an account with code.

## Evidence

- [execute](https://etherscan.io/address/0x10c66f60adf0e747fa7c043e1a26f5cb32964314#code) recovers the signer and the guardian's co-signature with ECDSA and accepts an owner or member address; the code has no isValidSignature.
- [This relayed action](https://etherscan.io/tx/0x9f7ed287c03b22c9d642c8a800f5cc971c1e13d6fa85da66b3e09ecf7be16457) carries the owner's and the guardian's signatures, so both public keys are on chain.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of FamilySpace 0x10c66f60adf0e747fa7c043e1a26f5cb32964314. execute (src/FamilySpace.sol) recovers the signer with ECDSA (line 233); _checkSigner accepts the owner, or a member proven against the Merkle root of member addresses (lines 432-434), and a transfer needs only the member role (line 423). While a guardian is set, _checkGuardianSig recovers its co-signature with ECDSA too (lines 437-439). The transfer then goes out through _transferOut (lines 297-299). ChangeOwner and the member tree only swap one ECDSA address for another, and neither isValidSignature selector is in the code, so an account with code can never sign: the wallet cannot take a post-quantum signer, and its funds are safe only once moved.

### Checks

- Block 26,438,999: owner 0x7a9e…36bb and guardian 0xacfe…8ef0, both accounts without code that have sent no transaction; relayers submit their signatures.
- Exposure: transaction 0x9f7e…6457 (block 26,305,073) carries both signatures. Its calldata, called from its relayer at block 26,305,072, succeeds; owner and guardian were the same then. Recovering the signature words against the Executed digest locally gives the owner and the guardian.
- Held at the block: $0. Not read: what the other wallets of this code hold; each is its own wallet.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-09: filed MEDIUM: forged owner (or member) and guardian keys spend the wallet (step 1); only its signers moving the funds fixes it, since the wallet accepts only ECDSA signers (steps 2 and 3).
- 2026-12-09: confirmed at block 26,438,999: the clone code and every selector check, the owner and guardian reads, the relayed action's calldata and the signatures it carries, and no isValidSignature selector in the code; no open question was left.
