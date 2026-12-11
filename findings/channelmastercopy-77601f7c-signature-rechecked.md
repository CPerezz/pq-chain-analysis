---
id: channelmastercopy-77601f7c-signature-rechecked
format: 2
title: Channel participant loses its USDC if the other's account takes real code
status: candidate
severity: CRITICAL
justification: 'No update path: once one participant''s account takes real code, the other, who relied on its signature,
  loses.'
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 1647
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 2999
  basis: held
activity: {}
impact: funds-loss
action: Ask both participants to withdraw the USDC with both signatures before either account takes real code; the
  code cannot change.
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
  has: commitment.checkSignature(bobSignature, bob)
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
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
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
  - what
- id: dispute-both
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAdjudicator.sol
  lines:
  - 351
  - 358
  has: commitment.checkSignature(bobSignature, ccs.bob)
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
- id: exit-amount
  source: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  file: src.sol/CMCAsset.sol
  lines:
  - 115
  - 122
  has: 'require(amount > 0, "CMCAsset: NO_OP");'
  says: exit pays only an amount registered as exitable and reverts when there is none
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
- id: clone-target
  bytecode: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105…0476: no upgrade function'
  for:
  - action
  - justification
- id: gas-all
  bytecode: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  has: 6020604051602081039080840390855afa
  says: the mastercopy's call to the recovery forwards all gas
  for:
  - notes
- id: direct
  call: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  fn: getAlice()(address)
  reverts_with: ONLY_VIA_PROXY
  says: 'the mastercopy refuses direct calls: it is used only through clones'
  for:
  - notes
- id: alice
  storage: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  slot: '0x1'
  is: '0x000000000000000000000000e3cf69b86f274a14b87946bf641f11ac837f4492'
  says: the first participant (alice) stored in slot 1 is 0xe3cf…4492
  for:
  - evidence-2
- id: bob
  storage: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  slot: '0x2'
  is: '0x0000000000000000000000003aaef38e0b21ce819c81218698c0ad357f240107'
  says: the second participant (bob) stored in slot 2 is 0x3aae…0107
  for:
  - evidence-2
- id: alice-code
  code: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-2
- id: bob-code
  code: '0x3aaef38e0b21ce819c81218698c0ad357f240107'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-2
- id: alice-nonce
  nonce: '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: 187
  says: alice's account has sent 187 transactions
  for:
  - notes
- id: bob-nonce
  nonce: '0x3aaef38e0b21ce819c81218698c0ad357f240107'
  is: 0
  says: bob's account has never sent a transaction
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  is: '3000000100'
  says: the channel holds 3,000.0001 USDC
  for:
  - action
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: dispute-state
  call: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 0
  says: 'no channel state is stored and no dispute phase is set: no dispute was ever opened'
  for:
  - evidence-2
  - what
- id: defund-nonce
  call: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  fn: getDefundNonce(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: USDC was never defunded
  for:
  - what
- id: no-exit-alice
  call: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0xe3cf69b86f274a14b87946bf641f11ac837f4492'
  is: 0
  says: alice has no USDC registered as exitable
  for:
  - what
- id: no-exit-bob
  call: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x3aaef38e0b21ce819c81218698c0ad357f240107'
  is: 0
  says: bob has no USDC registered as exitable
  for:
  - what
- id: transferred
  call: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: the channel has paid out no USDC
  for:
  - evidence-2
  - what
- id: deposits-bob
  call: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  fn: getTotalDepositsBob(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '3000000100'
  says: the code counts 3,000.0001 USDC as bob's deposits
  for:
  - notes
- id: deposits-alice
  call: '0x77601f7c9d324442a36af975a73414e18e7fd50b'
  fn: getTotalDepositsAlice(address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: alice deposited no USDC through depositAlice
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need both ECDSA sigs (CMCWithdraw.sol:92-99, CMCAdjudicator.sol:351-358, no ERC-1271); node: no dispute, no exitable, 3,000 USDC held, path live"
  claims: "20f0b33de928009e3839fd642e84de02afc377ed5076d5c4ffd005e063491844"
related: []
---

## What happens

This two-party channel holds 3,000 USDC and pays out only on ECDSA signatures of both participants. No dispute is open and nothing has left. Once either account takes real code, no withdrawal or dispute passes, and a dispute opened before that on an old balance cannot be answered: the other loses.

## Evidence

- [withdraw and disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) need both participants' ECDSA signatures; an account with real code is never asked itself.
- The [channel](https://etherscan.io/address/0x77601f7c9d324442a36af975a73414e18e7fd50b) holds 3,000 USDC and has paid out none; no dispute is open, and both participants are accounts without code.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105…0476. alice (slot 1) and bob (slot 2) are set once in setup and never replaced. withdraw and disputeChannel require checkSignature for both: ECDSA.recover of a prefixed digest compared with the stored address, with no ERC-1271 branch; ECDSA reverts on a zero result. exit pays only amounts registered by defundChannel or defundTransfer, which need a state stored by disputeChannel and its defund phase. At the block slots 3 to 8 and getChannelDispute are zero (no dispute ever stored), getDefundNonce(USDC) and both exitable amounts are 0, getTotalTransferred(USDC) is 0, and the channel holds 3,000.0001 USDC, which the code counts as bob's deposits. So the signed path is live: any way out starts with a state or withdrawal signed by both. Under EIP-8151 a participant with real code recovers to nothing, so every co-signed state or withdrawal the other holds is void; a dispute opened on an older state before that cannot be answered with a newer one (nonce rule) and defundChannel pays by the older state.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,647 addresses run this code.
- Ruled out: ERC-1271 or another way to ask a signer with code: checkSignature (LibChannelCrypto lines 13-19) only compares the recovered address.
- Ruled out: A way out without signatures: exit pays only registered amounts, both 0; no dispute is stored; the source has no owner, admin or rescue function and the clone cannot be upgraded.
- Ruled out: An unused implementation: this clone has its own parties and USDC; the mastercopy refuses direct calls.
- Ruled out: A failure with nobody migrating: the recovery forwards all gas; no replay is recorded for this code.
- Ruled out: Whose money: the code counts the 3,000.0001 USDC as bob's deposits, but the split is set by states signed off chain and who holds the keys is not shown, so whose is left empty.
- Ruled out: Use: Etherscan's transaction list (a lead) shows no external transaction to this address up to the block; alice's nonce is 187 and bob's 0. alice is also alice of the channel 0x0885…1ae7, a separate card.
- Ruled out: The other copies are other channels with their own state; none was read for this card.

### Questions

- A CRITICAL card waits for a reader of another model family before it is confirmed (SWARM.md): its facts are checked, its confirmation is open.
- Whether either participant holds a channel state or a withdrawal signed by both is not shown on chain: no transaction has ever called this channel. If no such signature exists, the funds already need both to sign afresh and this would be a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
