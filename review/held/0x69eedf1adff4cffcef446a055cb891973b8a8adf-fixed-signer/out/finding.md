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
  - what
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
- id: admin-fn
  source: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  file: FLYDrop.sol
  lines:
  - 1560
  - 1567
  has: require(!_airdropDone, "Can't transfer after airdrop is done.");
  says: adminTransfer moves a fly for the owner only while the airdrop is unfinished
  for:
  - what
- id: finish
  source: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  file: FLYDrop.sol
  lines:
  - 1569
  - 1571
  has: _airdropDone = true;
  says: finishAirdrop closes adminTransfer for good
  for:
  - what
- id: admin-open
  call: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  fn: adminTransfer(address,address,uint256)()
  args:
  - '0x665c5c08465e7c52dcd869a5998e11d8a6cde361'
  - '0xee24c06ae9469e29fc0107048c2b4e806970ecda'
  - '1'
  from: '0x665c5c08465e7c52dcd869a5998e11d8a6cde361'
  is: ''
  says: 'a call from the owner goes through at the block: the airdrop is unfinished'
  for:
  - what
- id: owner
  call: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  fn: owner()(address)
  is: '0x665c5c08465e7c52dcd869a5998e11d8a6cde361'
  says: the contract's owner
  for:
  - what
- id: payee0
  call: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  fn: payee(uint256)(address)
  args:
  - '0'
  is: '0xee24c06ae9469e29fc0107048c2b4e806970ecda'
  says: the first payee is a founding address
  for:
  - whose
- id: payee2
  call: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  fn: payee(uint256)(address)
  args:
  - '2'
  is: '0x665c5c08465e7c52dcd869a5998e11d8a6cde361'
  says: the owner is itself a payee
  for:
  - whose
- id: shares-owner
  call: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  fn: shares(address)(uint256)
  args:
  - '0x665c5c08465e7c52dcd869a5998e11d8a6cde361'
  is: '15'
  says: the owner holds 15 of the 105 shares
  for:
  - whose
- id: release
  source: '0x69eedf1adff4cffcef446a055cb891973b8a8adf'
  file: FLYDrop.sol
  lines:
  - 482
  - 485
  has: 'require(_shares[account] > 0, "PaymentSplitter: account has no shares");'
  says: the ETH held is paid out to the founding payees by shares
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
- who: r-69eedf1a-3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FlyDrop: recoverLostFly lets a holder restore their own fly only with a signature from a fixed
    address (9 real recoveries); if that account takes real code it stops; the owner can still move flies with adminTransfer
    until it calls finishAirdrop; the payees'' ETH is released unsigned: liveness, whose operator. Re-rated MEDIUM
    to INFORMATIONAL, PQ-17. PR #83''s verifier read it as not affected (the owner''s adminTransfer); the removal
    refuter disagreed (the holder''s own path is lost and adminTransfer can end), and the card now names adminTransfer;
    a refuter agreed with it.'
related: []
---

## What happens

Frenly Flyz lets a pass holder restore a lost fly with a signature from a key fixed in the code. If that key's account takes real code, recoverLostFly reverts for everyone; an EIP-7702 delegation keeps working. The owner can still move flies with adminTransfer until it calls finishAirdrop.

## Evidence

- [recoverLostFly](https://etherscan.io/address/0x69eedf1adff4cffcef446a055cb891973b8a8adf#code) requires the recovered signer to equal the constant 0x87A7219276164F5740302c24f5D709830f4Ed91F.

## Reviewer notes

### Mechanism

recoverLostFly (FLYDrop.sol 1518-1550) requires the fly to have no committed owner, hashes msg.sender and flyId as an eth-signed message, and requires hash.recover(signature) (OpenZeppelin ECDSA, ecrecover at line 1287) to equal the constant 0x87A7...d91F; on success it sets _owners[flyId] = msg.sender. No setter, no proxy, no ERC-1271 path. adminTransfer (1560-1567) lets the owner move a fly while _airdropDone is false; finishAirdrop sets it true for good. A call from the owner succeeds at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: recoverLostFly calls only ECDSA.recover (line 1536).
- Ruled out: a way to replace the signer: it is a literal in the code and the contract is not upgradeable.
- Ruled out: adminTransfer as a replacement: it is the owner's per-fly act, not the holder's own, and finishAirdrop closes it for good.
- Ruled out: the ETH held: release() pays the founding payees by shares with no signature (lines 482-495).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
