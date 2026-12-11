---
id: channelmastercopy-3e8a3b7a-signature-rechecked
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
  address: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  name: ChannelMastercopy
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 1647
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 6267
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
- id: clone
  code: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: alice
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getAlice()(address)
  is: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first participant (alice) is 0xe688…a910
  for:
  - evidence-3
- id: bob
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getBob()(address)
  is: '0x11abad88c5083e984a81c141a5b85796cf177cd0'
  says: the second participant (bob) is 0x11ab…7cd0
  for:
  - evidence-3
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0x11abad88c5083e984a81c141a5b85796cf177cd0'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '6222380581'
  says: the channel holds 6,222.38 USDT
  for:
  - evidence-3
  - what
- id: mana
  call: '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '3444295270796744247391'
  says: the channel holds 3,444.30 MANA
  for:
  - evidence-3
  - what
- id: usdtb
  call: '0xc139190f447e929f090edeb554d95abb8b18ac1c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '100000000000000'
  says: the channel holds 0.0001 USDtb
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: '50474459411817134328'
  says: the channel also holds 50.47 DAI
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: no-dispute
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 0
  says: 'no channel state is stored and no dispute phase is set: no dispute was ever opened'
  for:
  - evidence-3
  - what
- id: no-exit-alice-usdt
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no USDT registered as exitable
  for:
  - notes
- id: no-exit-bob-usdt
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0x11abad88c5083e984a81c141a5b85796cf177cd0'
  is: 0
  says: bob has no USDT registered as exitable
  for:
  - notes
- id: no-exit-alice-mana
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no MANA registered as exitable
  for:
  - notes
- id: no-exit-bob-mana
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  - '0x11abad88c5083e984a81c141a5b85796cf177cd0'
  is: 0
  says: bob has no MANA registered as exitable
  for:
  - notes
- id: deposits-alice-usdt
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '185940160'
  says: alice deposited 185.94 USDT through depositAlice
  for:
  - notes
- id: deposits-alice-mana
  call: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0x0f5d2fb29fb7d3cfee444a200298f468908cc942'
  is: '787622127630293646954'
  says: alice deposited 787.62 MANA through depositAlice
  for:
  - notes
- id: alice-nonce
  nonce: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 6244
  says: alice's account has sent 6,244 transactions
  for:
  - notes
- id: bob-nonce
  nonce: '0x11abad88c5083e984a81c141a5b85796cf177cd0'
  is: 0
  says: bob's account has never sent a transaction
  for:
  - notes
- id: last-withdraw
  tx: '0xb7c3480a3c780a0a5bd26d11ab5d03c9c66ca5cf34f7e24027b9bdd3ad6bdd27'
  to: '0x3e8a3b7affb52b7941c96c526347936e2c22162f'
  ok: true
  says: a withdraw to this channel in block 13,010,559 succeeded, so both signatures matched the stored participants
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel require ECDSA recovery of both stored participants (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358); no dispute stored, keys codeless: path live"
  claims: "b98f5f8fbd200d702bf033d45e622c4022aef7b956cd7cae31470d80f906f03a"
- who: "skylenet:T-01a26427-b183-72b3-a55f-f9d828e8685d, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel both need the two stored participants' ECDSA signatures; no dispute stored, nothing exitable, 6,222.38 USDT, 3,444.30 MANA and 50.47 DAI held at the block; fixed clone"
  claims: "dda48506f2a675ff5091942a99e535db1bb5e6688f7cc3a968de88c8499a4545"
related: []
---

## What happens

This two-party channel pays out only on ECDSA signatures of both participants. Once one account takes real code, no withdrawal or new dispute passes, and the other cannot enforce the last balance both signed. No dispute is open; it holds USDT, MANA and DAI.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every balance submitted, so no state passes once a signer has real code.
- The [channel](https://etherscan.io/address/0x3e8a3b7affb52b7941c96c526347936e2c22162f) holds 6,222.38 USDT, 3,444.30 MANA and 50.47 DAI; no dispute is open, and both participants are accounts without code.

## Reviewer notes

### Mechanism

The address is a 45-byte clone that delegates to ChannelMastercopy 0xd105b6b4…0476. alice and bob are set once in setup (CMCCore.sol line 44); nothing replaces them. withdraw (CMCWithdraw.sol lines 52-99) and disputeChannel (CMCAdjudicator.sol lines 85-122, 351-358) each require checkSignature for alice and bob: ECDSA.recover of a prefixed digest compared with the stored address, with no ERC-1271 branch; ECDSA reverts when the precompile returns no address. Funds leave by withdraw, or by exit, which pays only amounts registered by defundChannel or defundTransfer; both need a state stored by disputeChannel and its defund phase. Under EIP-8151 a participant whose account has real code recovers to nothing, so withdraw and disputeChannel revert for every state it signed, and the other's co-signed latest balance can no longer be enforced. At the block no dispute was ever stored (getChannelDispute all zero), nothing is exitable, and the channel holds 6,222.38 USDT, 3,444.30 MANA, 50.47 DAI and 0.0001 USDtb. The signed path is live: both keys are accounts without code, and withdraw last succeeded in block 13,010,559.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,647 addresses run this code.
- Ruled out: a signer with real code asked another way: checkSignature (LibChannelCrypto.sol lines 13-19) only compares the ECDSA-recovered address; no ERC-1271 call.
- Ruled out: a way out without signatures: exit pays only registered amounts; getExitableAmount is 0 for both participants in USDT and MANA, and getChannelDispute is all zero, so no dispute ever ran or lapsed here. The source has no owner, admin or rescue function.
- Ruled out: taken back without migrating: neither participant can withdraw or defund alone; disputeChannel needs both signatures and a higher nonce replaces a stored state, so the holder of the latest co-signed state can still answer an old one today.
- Ruled out: an unused implementation: this is a clone with its own participants and balances; the mastercopy reverts ONLY_VIA_PROXY when called directly.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas (gas-all); no replay is listed for this code.
- Ruled out: whose money: alice deposited 185.94 USDT and 787.62 MANA through depositAlice; the rest came by plain transfer, counted as bob's. The split is set by the latest state signed off chain, so whose is left empty.
- Ruled out: use: the last transaction to the channel was a successful withdraw in block 13,010,559 sent by alice; alice's nonce is 6,244, bob's is 0 (bob has never sent a transaction and is presumed live). Beside the named tokens the explorer's list (a lead) shows unpriced airdrop tokens only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: confirmed by a reader of another model family (Z.ai GLM); the 50.47 DAI added to the named holdings.
