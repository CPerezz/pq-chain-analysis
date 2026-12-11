---
id: channelmastercopy-7f7d8584-signature-rechecked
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
  address: '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 1647
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 4883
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
- id: channel-parties
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 34
  - 41
  has: ccs.alice == alice && ccs.bob == bob
  says: a submitted state must name the stored participants
  for:
  - notes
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
  - project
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
- id: clone
  code: '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105...0476: no upgrade function'
  for:
  - action
  - justification
- id: alice
  call: '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  fn: getAlice()(address)
  is: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) is 0xe688...a910
  for:
  - evidence-3
- id: bob
  call: '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  fn: getBob()(address)
  is: '0xe4f0acb81bc0db9f00d0113e9f045633bcc94c74'
  says: the second participant (bob) is 0xe4f0...4c74
  for:
  - evidence-3
- id: slot-alice
  storage: '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  slot: 1
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: storage slot 1 (alice) holds 0xe688...a910
  for:
  - notes
- id: slot-bob
  storage: '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  slot: 2
  is: '0x000000000000000000000000e4f0acb81bc0db9f00d0113e9f045633bcc94c74'
  says: storage slot 2 (bob) holds 0xe4f0...4c74
  for:
  - notes
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0xe4f0acb81bc0db9f00d0113e9f045633bcc94c74'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: last-withdraw
  tx: '0x88711ff1cecfccec316988486c130388338e27ea040e4fc2f61e9d7294eb5dc5'
  to: '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  ok: true
  says: the latest signed call, a withdraw of 551.2 DAI in block 13,005,631, succeeded
  for:
  - notes
- id: rec-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0x83e6b2cefc2cc2476875a696df67c262c757449bf9b17628756708eb913ea377000000000000000000000000000000000000000000000000000000000000001cc5029ffc2af5b67157431a111e6c3e60997746127bf0b54d167cf5fdfe6412227df4b366d2d4fe7f5cf82db16169b6a99901028e5de05293840f5d3da2bfde25'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the latest withdraw's first signature recovers alice
  for:
  - notes
- id: rec-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0x83e6b2cefc2cc2476875a696df67c262c757449bf9b17628756708eb913ea377000000000000000000000000000000000000000000000000000000000000001b7de729ce9cd2bd941c1cd1ac5c9abcc6daac43f1c322f5bdbf232c6d87b2bd41567d449a6e07089247fa251826dd1fc92f5a7b886319219fe46bfe96a98dd6d3'
  is: '0x000000000000000000000000e4f0acb81bc0db9f00d0113e9f045633bcc94c74'
  says: the latest withdraw's second signature recovers bob
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  is: '4885066314591720129457'
  says: the channel holds 4,885.07 DAI
  for:
  - evidence-3
  - what
- id: mana
  call: '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  is: '7305086005120000000000'
  says: the channel holds 7,305.09 MANA, a token without an on-chain price here
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 0
  says: 'no channel state is stored and no dispute phase is set: no dispute is open or was ever stored'
  for:
  - evidence-3
  - what
- id: no-exit-alice
  call: '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no DAI registered as exitable
  for:
  - notes
- id: no-exit-bob
  call: '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe4f0acb81bc0db9f00d0113e9f045633bcc94c74'
  is: 0
  says: bob has no DAI registered as exitable
  for:
  - notes
- id: dai-out
  call: '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '8615521724589710818534'
  says: the channel has paid out 8,615.52 DAI in all
  for:
  - notes
- id: deposits-alice
  call: '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '6978349817097954206748'
  says: alice deposited 6,978.35 DAI through depositAlice
  for:
  - notes
- id: deposits-bob
  call: '0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e'
  fn: getTotalDepositsBob(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '6522238222083476741243'
  says: the code counts 6,522.24 DAI as bob's deposits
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
  nonce: '0xe4f0acb81bc0db9f00d0113e9f045633bcc94c74'
  is: 0
  says: bob's account has never sent a transaction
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both stored participants' ECDSA signatures (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); no dispute stored, path live"
  claims: "e0f6381d133d5b1b59564e2c53f510b547e861bf73f980a9a54e908cc301c6c6"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both stored participants' ECDSA signatures; no dispute ever stored, 4,885.07 DAI and 7,305.09 MANA held; fixed 45-byte clone, no owner or rescue function"
  claims: "887e217d0661c4c6b7634602ca67c450b79830594ff87d4e5c58fee0f23a6b83"
related: []
---

## What happens

This two-party channel pays out only on ECDSA signatures of both participants. Once one account takes real code, no withdrawal or new dispute passes, and a dispute opened earlier on an old balance cannot be answered: the other loses. It is live and holds DAI and MANA; no dispute is open.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every balance submitted, so a newer one cannot replace an old one once a signer has real code.
- The [channel](https://etherscan.io/address/0x7f7d85847fe08deefa69233ac1d728e9dcd2b20e) holds 4,885 DAI and 7,305 MANA; no dispute is open, and both participants are accounts without code.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105...0476, no upgrade. alice (slot 1) and bob (slot 2) are set once in setup (CMCCore.sol line 44). withdraw (CMCWithdraw.sol 52-100) and disputeChannel (CMCAdjudicator.sol 85-122, 343-359) require checkSignature for both: ECDSA.recover of a prefixed digest compared with the stored address, no ERC-1271 branch. Funds leave by withdraw, or by exit of amounts registered by defundChannel or defundTransfer, which need a state stored by disputeChannel. Under EIP-8151 a participant whose account has real code recovers to nothing: every withdraw and disputeChannel reverts, and an older disputed state cannot be replaced. Today either participant can still dispute alone with the latest co-signed state. At the block: no dispute ever stored, no exitable DAI, 4,885.07 DAI and 7,305.09 MANA held. The latest signed call, a withdraw in block 13,005,631, recovers exactly alice 0xe688...a910 and bob 0xe4f0...4c74.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,647 addresses run this code.
- Ruled out: a signer asked another way: checkSignature (LibChannelCrypto.sol 13-19) only compares the recovered address.
- Ruled out: a way out without signatures: exit pays only registered amounts (0 for both); no owner, admin or rescue function.
- Ruled out: an unused implementation: a clone with its own participants and state; the mastercopy reverts ONLY_VIA_PROXY.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas; no replay is listed for this code.
- Ruled out: the signer taking the state back: no timeout or single-signature exit; no dispute was ever stored, so none lapsed.
- Ruled out: whose money: alice deposited 6,978.35 DAI, bob is counted 6,522.24, 8,615.52 paid out; the split is off chain, so whose is empty.
- Ruled out: use: alice's nonce is 6,244 at block 16,000,000 and at the block; bob's is 0. Last signed calls: withdrawals of 2021.
- Ruled out: value: MANA has no on-chain price in the list; the other 1,646 clones are not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (Z.ai GLM).
