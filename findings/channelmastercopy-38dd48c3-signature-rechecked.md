---
id: channelmastercopy-38dd48c3-signature-rechecked
format: 2
title: 'Connext channel: withdraw before either account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a participant moves its own account to real code; both must withdraw first.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 1647
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 12280
  basis: held
activity: {}
impact: funds-locked
action: Have both participants withdraw the 12,283 USDC with both signatures before either account takes real code.
evidence_level: source
checks:
- id: withdraw-sigs
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCWithdraw.sol
  lines:
  - 52
  - 61
  has: verifySignaturesOnWithdrawDataHash(wdHash, aliceSignature, bobSignature);
  says: withdraw verifies both participants' signatures before anything else
  for:
  - action
  - what
- id: withdraw-both
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCWithdraw.sol
  lines:
  - 92
  - 99
  has: 'commitment.checkSignature(aliceSignature, alice), "CMCWithdraw: INVALID_ALICE_SIG" ); require( commitment.checkSignature(bobSignature,
    bob), "CMCWithdraw: INVALID_BOB_SIG"'
  says: a withdrawal reverts unless alice's and bob's signatures both match the stored participants
  for:
  - evidence-1
  - what
- id: withdraw-pays
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCWithdraw.sol
  line: 77
  has: transferAsset(wd.assetId, wd.recipient, actualAmount);
  says: after both signatures pass, withdraw transfers the asset to the recipient
  for:
  - action
- id: check-sig
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/lib/LibChannelCrypto.sol
  lines:
  - 13
  - 19
  has: return recoverChannelMessageSigner(hash, signature) == allegedSigner;
  says: a signature counts only when the recovered address equals the participant's address
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/lib/LibChannelCrypto.sol
  lines:
  - 21
  - 28
  has: return ECDSA.recover(digest, signature);
  says: the signer is recovered with ECDSA only; the signer's account is never called
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: '@openzeppelin/contracts/cryptography/ECDSA.sol'
  lines:
  - 64
  - 65
  has: 'address signer = ecrecover(hash, v, r, s); require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovery uses the precompile and reverts when it returns no address
  for:
  - evidence-1
  - justification
  - what
- id: dispute-verify
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 85
  - 94
  has: verifySignaturesOnChannelStateHash(ccs, ccsHash, aliceSignature, bobSignature);
  says: every call to disputeChannel verifies both signatures on the state it submits
  for:
  - justification
  - what
- id: dispute-both
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 351
  - 358
  has: 'commitment.checkSignature(aliceSignature, ccs.alice), "CMCAdjudicator: INVALID_ALICE_SIG" ); require( commitment.checkSignature(bobSignature,
    ccs.bob), "CMCAdjudicator: INVALID_BOB_SIG"'
  says: a channel state is rejected unless alice's and bob's signatures on it both recover
  for:
  - evidence-1
  - what
- id: dispute-nonce
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 99
  - 118
  has: channelDispute.nonce < ccs.nonce
  says: a stored state is replaced only by a state with a higher nonce that passed the signature check
  for:
  - what
- id: new-dispute
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 105
  - 113
  has: channelDispute.consensusExpiry = block.timestamp.add(ccs.timeout);
  says: a dispute outside the consensus phase opens new consensus and defund windows
  for:
  - what
- id: defund-stored
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 136
  - 140
  has: hashChannelState(ccs) == channelDispute.channelStateHash
  says: defundChannel pays only by the state that disputeChannel stored
  for:
  - what
- id: defund-phase
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 142
  - 143
  has: 'require(inDefundPhase(), "CMCAdjudicator: INVALID_PHASE");'
  says: defundChannel needs the defund phase, which only a dispute starts
  for:
  - what
- id: phase
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 376
  - 380
  has: block.timestamp < channelDispute.defundExpiry;
  says: the defund phase ends at the stored defund expiry
  for:
  - what
- id: transfer-phase
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 239
  - 240
  has: 'require(inDefundPhase(), "CMCAdjudicator: INVALID_PHASE");'
  says: disputeTransfer needs the channel's defund phase
  for:
  - what
- id: transfer-started
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 276
  - 280
  has: transferDispute.transferDisputeExpiry != 0
  says: defundTransfer needs a transfer dispute already started by disputeTransfer
  for:
  - what
- id: exit-amount
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAsset.sol
  lines:
  - 115
  - 122
  has: 'exitableAmount[assetId][owner] ); // Revert if amount is 0 require(amount > 0, "CMCAsset: NO_OP");'
  says: exit pays only an amount registered as exitable and reverts when there is none
  for:
  - what
- id: exit-caller
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAsset.sol
  lines:
  - 110
  - 113
  has: msg.sender == owner || owner == recipient
  says: 'exit asks for no signature: the owner calls it, or anyone pays the owner'
  for:
  - what
- id: setup-once
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCCore.sol
  lines:
  - 44
  - 52
  has: 'require(alice == address(0), "CMCCore: ALREADY_SETUP");'
  says: the two participants are set once in setup, which refuses a second call
  for:
  - action
  - justification
- id: author
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/ChannelMastercopy.sol
  lines:
  - 12
  - 15
  has: '@author Connext <support@connext.network>'
  says: the verified source names Connext as the author of the channel code
  for:
  - project
- id: clone
  code: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: alice
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getAlice()(address)
  is: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  says: the first participant (alice) is 0xe3cf…4492
  for:
  - evidence-3
- id: bob
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getBob()(address)
  is: '0x15acf100e77e569c0481af743c646b9df73f70b0'
  says: the second participant (bob) is 0x15ac…70b0
  for:
  - evidence-3
- id: alice-slot
  storage: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  slot: '0x1'
  is: '0x000000000000000000000000e3cf69b86f274a14b87946bf641f11ac837f4492'
  says: storage slot 1 holds alice's address
  for:
  - notes
- id: bob-slot
  storage: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  slot: '0x2'
  is: '0x00000000000000000000000015acf100e77e569c0481af743c646b9df73f70b0'
  says: storage slot 2 holds bob's address
  for:
  - notes
- id: alice-code
  code: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0x15acf100e77e569c0481af743c646b9df73f70b0'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: alice-nonce
  nonce: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: 187
  says: alice's account has sent 187 transactions
  for:
  - notes
- id: bob-nonce
  nonce: '0x15acf100e77e569c0481af743c646b9df73f70b0'
  is: 0
  says: bob's account has never sent a transaction
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: '12283328016'
  says: the channel holds 12,283.328016 USDC
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: dispute
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x99b1cb5524534ebb593572bbcd47c52ffa9d3635c137ff96ab8423b6f296e337'
  - 6
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1618153407
  - 1618326207
  says: a state at nonce 6 is stored; its consensus window ended 2021-04-11 and its defund window 2021-04-13
  for:
  - evidence-2
  - what
- id: defund-nonce
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getDefundNonce(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: USDC was never defunded from the channel
  for:
  - evidence-2
  - what
- id: no-exit-alice
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: 0
  says: alice has no USDC registered as exitable
  for:
  - evidence-2
  - what
- id: no-exit-bob
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x15acf100e77e569c0481af743c646b9df73f70b0'
  is: 0
  says: bob has no USDC registered as exitable
  for:
  - evidence-2
  - what
- id: deposits-alice
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '24532717299'
  says: alice deposited 24,532.717299 USDC
  for:
  - notes
- id: transferred
  call: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '12249389383'
  says: the channel has paid out 12,249.389383 USDC
  for:
  - notes
- id: dispute-tx
  tx: '0x4d365afea4c5112b94a5315f4aa8aacaea95a7ef651a79b54e5c35d3bf5aa0c2'
  to: '0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab'
  ok: true
  says: alice's disputeChannel call in block 12,206,326 succeeded
  for:
  - evidence-2
- id: sig-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0x5821fcdd489df1d05c58dbde1d08f6ef827627ad885527ac88c0563829453664000000000000000000000000000000000000000000000000000000000000001bbd6fdc556e0e7f75a6774be8db471cd6e193dc7edd408395414b5dd89b8168a671cbbf3b497a4a04f8888d41f33fd9911ff4914af404beeb18be6b95407f717c'
  is: '0x000000000000000000000000e3cf69b86f274a14b87946bf641f11ac837f4492'
  says: the first signature on the stored nonce-6 state recovers to alice
  for:
  - notes
- id: sig-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0x5821fcdd489df1d05c58dbde1d08f6ef827627ad885527ac88c0563829453664000000000000000000000000000000000000000000000000000000000000001ba3f9e827fa4e84aaa4ee0fedda9e89f3a28cc5d98effe1fb3b6226d65c25fc6401a0a3a332ecb324361c672bf4bc1f9ad5a5d105a6e3d87129a10f0a732e8f02'
  is: '0x00000000000000000000000015acf100e77e569c0481af743c646b9df73f70b0'
  says: the second signature on the stored nonce-6 state recovers to bob
  for:
  - notes
- id: gas-all
  bytecode: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  has: 6020604051602081039080840390855afa
  says: 'the mastercopy''s call to the recovery forwards all gas (GAS, STATICCALL): no constant amount'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both-signature ECDSA-only withdraw/disputeChannel (CMCWithdraw 92-99, CMCAdjudicator 351-358) and the ended nonce-6 dispute with defundNonce 0 and no exitable USDC are confirmed at the block."
  claims: "16d04b0adf0fd5f5fc2ef8a7f25657765ca695f15033668b8fe25a4b0aee16e2"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures; the nonce-6 state lapsed in 2021 with nothing defunded and no later state or withdrawal is recorded, so only the holder's own act is lost."
  claims: "74c1059b94777f66dd1f2e975d7b3b0b2ab7b8b4b9204dc209c020b8f68f09fe"
related: []
---

## What happens

This channel holds 12,283 USDC and pays out only on both participants' ECDSA signatures. Its 2021 dispute closed unpaid and no newer co-signed state or withdrawal is recorded. Each must co-sign a withdrawal before migrating; a participant that migrates first can no longer sign.

## Evidence

- [withdraw and disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) each need both participants' signatures, recovered with ECDSA; an account with real code is never asked.
- A [dispute](https://etherscan.io/tx/0x4d365afea4c5112b94a5315f4aa8aacaea95a7ef651a79b54e5c35d3bf5aa0c2) stored a state at nonce 6 in April 2021; its defund window closed with no USDC defunded or exitable, and no later state or withdrawal is recorded.
- The [channel](https://etherscan.io/address/0x38dd48c3dbe8a9968af34e05f1b4439990e8a4ab) holds 12,283 USDC; both participants are accounts without code.

## Reviewer notes

### Mechanism

45-byte clone fixed to ChannelMastercopy 0xd105b6b4…0476; alice and bob set once in setup (CMCCore 44-52). withdraw (CMCWithdraw 52-61, 92-99) and disputeChannel (CMCAdjudicator 85-94, 351-358) need checkSignature for both: ECDSA.recover compared with the stored address, no ERC-1271 branch; ECDSA reverts on no address. exit pays only exitable amounts, set by defundChannel or defundTransfer, both in the defund phase of a stored dispute. At the block: a dispute in block 12,206,326 stored a nonce-6 state whose hash matches and whose signatures recover to alice and bob; both windows ended in April 2021 and USDC's defundNonce is 0, so it was never defunded. A new dispute needs nonce above 6 and both signatures (line 101), then opens new windows (105-113). Under EIP-8151 a participant with real code recovers to nothing, so it can no longer co-sign a fresh state or withdrawal; nothing on chain records one above nonce 6, so no signature another party can still present is voided, and both must withdraw first.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,647 addresses run this code.
- Ruled out: an ERC-1271 path: checkSignature only compares the ECDSA-recovered address (LibChannelCrypto 13-19).
- Ruled out: a way out without signatures: exitable USDC is 0 for both, defundNonce for USDC is 0, the old defund window is over; no owner, admin or rescue function.
- Ruled out: an upgrade path: a fixed EIP-1167 clone.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas.
- Ruled out: an unused address: setup ran; alice deposited 24,532.717299 USDC and 12,249.389383 USDC was paid out. Other clones are their own channels, not read.
- Ruled out: whose money: the nonce-6 state gives alice 12,283.327916 USDC and bob 0, but a later state may exist off chain; whose is left empty.
- Ruled out: value: the 12,283 USDC is this address's own; ETH is 0.
- Ruled out: a newer co-signed state or an unexecuted withdrawal: the last state recorded is the 2021 dispute at nonce 6 and nothing above it is on chain; a withdrawal is executed in the call that presents it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: rated INFORMATIONAL instead of CRITICAL, as a migration notice: nothing on chain records a state above nonce 6 or an unexecuted withdrawal, so no signature another party can still present is voided and only the holder's own act is lost. Confirmed by a reader of another model family (DeepSeek).
