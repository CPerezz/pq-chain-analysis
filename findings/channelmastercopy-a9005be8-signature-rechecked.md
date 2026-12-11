---
id: channelmastercopy-a9005be8-signature-rechecked
format: 2
title: Channel participant loses its balance if the other's account takes real code
status: confirmed
severity: CRITICAL
justification: 'No update path: once one participant''s account takes real code, the other, who relied on its signature,
  loses.'
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  name: ChannelMastercopy
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 1647
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 22071
  basis: held
activity: {}
impact: funds-loss
action: Ask both participants to withdraw the balance with both signatures before either account takes real code;
  the code cannot change.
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
  - evidence-1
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
  - evidence-2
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
  - evidence-2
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
  - evidence-2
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
  - evidence-2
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
- id: defund-pays
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 215
  - 216
  has: makeBalanceExitable(assetId, balance);
  says: defundChannel registers the stored state's balances as exitable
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
  - notes
- id: clone
  code: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105...0476: no upgrade function'
  for:
  - action
  - justification
- id: alice
  call: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  fn: getAlice()(address)
  is: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) is 0xe688...a910
  for:
  - notes
- id: bob
  call: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  fn: getBob()(address)
  is: '0x2eec41edee00f4bc63d224f9e5240467da7ef997'
  says: the second participant (bob) is 0x2eec...f997
  for:
  - notes
- id: slot-alice
  storage: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  slot: 1
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: storage slot 1 (alice) holds 0xe688...a910
  for:
  - evidence-3
- id: slot-bob
  storage: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  slot: 2
  is: '0x0000000000000000000000002eec41edee00f4bc63d224f9e5240467da7ef997'
  says: storage slot 2 (bob) holds 0x2eec...f997
  for:
  - evidence-3
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0x2eec41edee00f4bc63d224f9e5240467da7ef997'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: last-withdraw
  tx: '0xed4755ef1f2ef500dbc903a5483d48494a201f979580301177f6735a8ac7ef8b'
  to: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  ok: true
  says: the latest signed call, a withdraw in block 12,359,266, succeeded
  for:
  - notes
- id: rec-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0x3f6df5bd52b88ea84f8a9bdf6986e59177a32a090d27f7f1c3fcfbe3daf65326000000000000000000000000000000000000000000000000000000000000001c4748037cbc06d07215a9df899ad10c785c2b76b90679adfaeaa30befde758d040dcea966e00bd59deb6a5a1dafb16949508dfac92aa3960bfedb1ef0263ee79d'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the latest withdraw's first signature recovers alice
  for:
  - notes
- id: rec-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0x3f6df5bd52b88ea84f8a9bdf6986e59177a32a090d27f7f1c3fcfbe3daf65326000000000000000000000000000000000000000000000000000000000000001c557065480f87e7db46960a02c3d0956905ad6d42ab4dc62c10e6f1e3bff2adbc75d69c257416bbf045e35dd16b60412909e7bbf74b9f645f439da917f6562d6c'
  is: '0x0000000000000000000000002eec41edee00f4bc63d224f9e5240467da7ef997'
  says: the latest withdraw's second signature recovers bob
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '22082032000000000000000'
  says: the channel holds 22,082.03 DAI
  for:
  - evidence-3
  - what
- id: mana
  call: '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: '13236135428019816635427'
  says: the channel also holds 13,236.14 MANA, a token without an on-chain price here
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 0
  says: 'no channel state is stored and no dispute phase is set: no dispute is open'
  for:
  - evidence-3
  - what
- id: no-exit-alice
  call: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no DAI registered as exitable
  for:
  - notes
- id: no-exit-bob
  call: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0x2eec41edee00f4bc63d224f9e5240467da7ef997'
  is: 0
  says: bob has no DAI registered as exitable
  for:
  - notes
- id: none-out
  call: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: 0
  says: the channel has transferred out no DAI
  for:
  - notes
- id: deposits-alice
  call: '0xa9005be80aebc603b6335d873d5677cebc9b415e'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: 0
  says: alice deposited no DAI through depositAlice
  for:
  - notes
- id: alice-nonce-then
  nonce: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 6244
  at: 16000000
  says: alice's account had sent 6,244 transactions by block 16,000,000
  for:
  - notes
- id: alice-nonce
  nonce: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 6244
  says: alice's account has sent nothing since block 16,000,000
  for:
  - notes
- id: bob-nonce
  nonce: '0x2eec41edee00f4bc63d224f9e5240467da7ef997'
  is: 0
  says: bob's account has never sent a transaction
  for:
  - notes
- id: gas-all
  bytecode: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  has: 6020604051602081039080840390855afa
  says: 'the mastercopy''s call to the recovery forwards all gas (GAS, STATICCALL): no constant amount'
  for:
  - notes
- id: direct
  call: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: getAlice()(address)
  reverts_with: ONLY_VIA_PROXY
  says: 'the mastercopy refuses direct calls: it is used only through clones'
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA signatures (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358), no ERC-1271; fixed clone; no dispute open, 22,082 DAI held"
  claims: "5af1c75fb769ffbfc09f6fac1eaace0dc2946a0a0a814203bdafc2394082df60"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both participants' ECDSA signatures; no dispute is open, nothing is exitable, and the fixed clone has no upgrade path."
  claims: "ff4d2cd74674effea74ee2b787152bd24d0bde4b6c67c08fb163c398802e255b"
- who: "skylenet:T-01a263d4-69e6-73c7-ab16-b85da9a46238, DeepSeek"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both participants' ECDSA signatures; no dispute is open, nothing is exitable, and the fixed clone has no upgrade path."
  claims: "bf8038cc1f9ba64bea2791b355e6745e007ff7ca07b5fa6a4c5aceda96497f8c"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both exits need the two stored participants' ECDSA signatures; no dispute stored, nothing exitable, 22,082.03 DAI and 13,236.14 MANA held at the block; the fixed clone has no upgrade path"
  claims: "85fcfe453b3d41c775e4756867e1472bcc9a1a3e635b61a01b9aa57e9f41289e"
related: []
---

## What happens

This two-party channel pays out only on ECDSA signatures of both participants. Once one account takes real code, no withdrawal or new dispute passes, and a dispute opened earlier on an old balance cannot be answered: the other loses. No dispute is open and it holds DAI and MANA.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every balance submitted, so a newer one cannot replace an old one once a signer has real code.
- The [channel](https://etherscan.io/address/0xa9005be80aebc603b6335d873d5677cebc9b415e) holds 22,082 DAI and 13,236.14 MANA; no dispute is open, and both participants are accounts without code.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105...0476, no upgrade. alice (slot 1) and bob (slot 2) are set once in setup (CMCCore.sol line 44). withdraw (CMCWithdraw.sol lines 52-100) and disputeChannel (CMCAdjudicator.sol lines 85-122, 343-359) require LibChannelCrypto.checkSignature for both: ECDSA.recover of a Vector-prefixed digest compared with the stored address, no ERC-1271 branch; ECDSA reverts when the precompile returns no address. Funds leave by withdraw, or by exit, which pays only amounts registered by defundChannel or defundTransfer; both need a state stored by disputeChannel and its defund phase. Under EIP-8151 a participant whose account has real code recovers to nothing: every withdraw and disputeChannel reverts. If a dispute on an older state was opened before, the other's newer state is rejected and defundChannel pays by the older one. Today either participant can still dispute alone with the latest co-signed state, so the signer cannot take that state back without migrating. At the block: getChannelDispute all zero (slots 3-8 zero), no exitable DAI, 22,082.03 DAI and 13,236.14 MANA held, no ETH. The latest signed call, withdraw in block 12,359,266 (MANA to alice), recovers exactly alice 0xe688...a910 and bob 0x2eec...f997 through precompile 0x01.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,647 addresses run this code.
- Ruled out: a signer with real code asked another way: checkSignature (LibChannelCrypto.sol lines 13-19) only compares the ECDSA-recovered address; no ERC-1271 call.
- Ruled out: a way out without signatures: exit pays only registered amounts, getExitableAmount(DAI) is 0 for both; no dispute is stored; no owner, admin or rescue function.
- Ruled out: an unused implementation: a clone with its own participants and state; the mastercopy reverts ONLY_VIA_PROXY.
- Ruled out: an update path: a fixed clone of the mastercopy with no upgrade function.
- Ruled out: a failure with nobody migrating: the mastercopy's recovery forwards all gas (GAS, STATICCALL); no replay is listed for this code.
- Ruled out: the signer taking the state back without migrating: no timeout or single-signature withdrawal; a dispute needs the co-signed state, and the newer nonce wins.
- Ruled out: whose money: it all counts as bob's deposit, but the latest off-chain state sets the split and who holds the keys is not shown; whose is left empty.
- Ruled out: use: alice's nonce is 6,244 at the block; bob's is 0 (it signs off chain); no DAI transferred out. The last calls are alice's MANA withdrawals of 2021.
- Ruled out: value: the DAI and the MANA are this address's own; the other 1,646 clones are other channels, none read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (DeepSeek).
- 2026-12-11: the 13,236.14 MANA added to the named holdings (Z.ai GLM).
