---
id: flydrop-69eedf1a-fixed-signer
format: 2
title: Frenly Flyz lost-fly recovery ends if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder of the fixed signing key moves that account to real code; nothing else
  changes it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  name: FLYDrop
  code: verified
  code_url: https://etherscan.io/address/0x69eedf1adff4cffcef446a055cb891973b8a8adf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x665c5c08465e7c52dcd869a5998e11d8a6cde361'
value:
  usd: 60
  whose: operator
  basis: held
activity:
  txs_90d: 32
impact: liveness
action: Keep the signing key 0x87a7...d91f free of real code (an EIP-7702 delegation works); the contract cannot
  replace it.
evidence_level: source
checks:
- id: fixed
  source: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  file: FLYDrop.sol
  lines:
  - 1534
  - 1537
  has: hash.recover(signature) == 0x87A7219276164F5740302c24f5D709830f4Ed91F
  says: the recovered signer must equal a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-gate
  source: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  file: FLYDrop.sol
  lines:
  - 1518
  - 1528
  has: function recoverLostFly(uint256 flyId, bytes memory signature) public {
  says: the signed function is the lost-fly recovery
  for:
  - what
- id: assign
  source: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  file: FLYDrop.sol
  line: 1549
  has: _owners[flyId] = msg.sender;
  says: a valid signature assigns the fly to the caller
  for:
  - notes
- id: oz-recover
  source: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  file: FLYDrop.sol
  line: 1287
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses the ecrecover precompile
  for:
  - what
- id: signer-code
  code: '0x87a7219276164f5740302c24f5d709830f4ed91f'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - justification
- id: signer-nonce
  nonce: '0x87a7219276164f5740302c24f5d709830f4ed91f'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - action
- id: payee-owner
  call: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  fn: payee(uint256)(address)
  args:
  - '2'
  is: '0x665c5c08465e7c52dcd869a5998e11d8a6cde361'
  says: the owner is a payee of the splitter
  for:
  - whose
- id: payee-0
  call: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  fn: shares(address)(uint256)
  args:
  - '0xee24c06ae9469e29fc0107048c2b4e806970ecda'
  is: '20'
  says: payees hold shares of the ETH
  for:
  - whose
- id: release-unsigned
  source: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  file: FLYDrop.sol
  lines:
  - 482
  - 494
  has: Address.sendValue(account, payment);
  says: release pays payees with no signature
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-69eedf1a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $60 is the PaymentSplitter payees'' ETH (the owner is payee 2), released unsigned;
    whose should be operator, not users (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FlyDrop: recoverLostFly (reassigning an existing fly) accepts only a signature from a fixed address;
    the 0.023 ETH belongs to the splitter''s five payees, the owner among them, and release pays them with no signature:
    liveness, whose operator. Re-rated MEDIUM to INFORMATIONAL, PQ-17. The refuter''s objection (whose) was applied
    by the reader with its checks.'
related: []
---

## What happens

Frenly Flyz lets a mint-pass holder recover a lost fly with a signature from one key written into the code. If that key's account takes real code, the signature no longer recovers and recoverLostFly reverts for everyone; an EIP-7702 delegation keeps working.

## Evidence

- [recoverLostFly](https://etherscan.io/address/0x69eedf1adff4cffcef446a055cb891973b8a8adf#code) requires the recovered signer to equal the constant 0x87A7219276164F5740302c24f5D709830f4Ed91F.

## Reviewer notes

### Mechanism

recoverLostFly (FLYDrop.sol 1518-1550) requires the fly to have no committed owner, hashes msg.sender and flyId as an eth-signed message, and requires hash.recover(signature) (OpenZeppelin ECDSA, ecrecover at line 1287) to equal the constant 0x87A7...d91F; on success it sets _owners[flyId] = msg.sender. No setter, no proxy, no ERC-1271 path. The signer account had no code and nonce 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: recoverLostFly calls only ECDSA.recover (line 1536).
- Ruled out: a way to replace the signer: it is a literal in the code and the contract is not upgradeable.
- Ruled out: the ETH held: release() pays payees by shares with no signature (lines 482-495), so the change does not touch it.
- Ruled out: the old claim of a voucher-gated mint: the signed function is recoverLostFly, which assigns an existing fly; totalSupply() is 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
