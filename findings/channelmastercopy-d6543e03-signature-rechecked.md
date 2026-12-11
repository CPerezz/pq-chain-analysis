---
id: channelmastercopy-d6543e03-signature-rechecked
format: 2
title: Channel participant loses its balance if the other's account takes real code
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
  address: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  name: ChannelMastercopy
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code
  proxy_of: '0xd105b6b42206dfa6db00e6a4823bc88efac00476'
  copies: 1647
  family: 58b8e695129ef8eab1cfe41710150735
  upgradeable: 'no'
value:
  usd: 3723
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
  code: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  is: contract
  bytes: 45
  says: the channel's code is 45 bytes
  for:
  - justification
- id: clone-target
  bytecode: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  has: 363d3d373d3d3d363d73d105b6b42206dfa6db00e6a4823bc88efac004765af43d82803e903d91602b57fd5bf3
  says: 'the whole code is a fixed delegate to the mastercopy 0xd105...0476: no upgrade function'
  for:
  - action
  - justification
- id: alice-slot
  storage: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  slot: '0x1'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the stored first participant (alice) is 0xe688...a910
  for:
  - evidence-3
- id: bob-slot
  storage: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  slot: '0x2'
  is: '0x00000000000000000000000040e6ebcde0c3b29397ba452e937d38c804b58574'
  says: the stored second participant (bob) is 0x40e6...8574
  for:
  - evidence-3
- id: last-tx
  tx: '0x601a8e47e7119af67c10dcf1895ac15989507db5fdbf0bf8559db2d39fb4e4d2'
  to: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  ok: true
  says: the channel's last withdraw, in block 12,312,838, succeeded
  for:
  - evidence-3
- id: rec-alice
  call: '0x0000000000000000000000000000000000000001'
  data: '0x0c015251f88e9e8d70e34870506609383b8f3e3b5c428855a5f89494154e08d5000000000000000000000000000000000000000000000000000000000000001c42d6353b034ea49f104ffbd8836dae3ef591f0d44ee44fc73e6c0f29fee624da249449d39943c840dcf410bba01447c61b798798c7d91591e6efaed34fc7ec9a'
  is: '0x000000000000000000000000e6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  says: the first signature of that withdraw recovers to alice
  for:
  - evidence-3
- id: rec-bob
  call: '0x0000000000000000000000000000000000000001'
  data: '0x0c015251f88e9e8d70e34870506609383b8f3e3b5c428855a5f89494154e08d5000000000000000000000000000000000000000000000000000000000000001ceec25a9873d84897924d9d13a73bb967fcb3405d30b59b1c208fb15d3dba29a765fcb21f21a351225b884c84a01cdfce48df18e998a629e22c07699a53a883dc'
  is: '0x00000000000000000000000040e6ebcde0c3b29397ba452e937d38c804b58574'
  says: the second signature of that withdraw recovers to bob
  for:
  - evidence-3
- id: alice-code
  code: '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: empty
  says: alice's account has no code and no delegation at the block
  for:
  - evidence-3
- id: bob-code
  code: '0x40e6ebcde0c3b29397ba452e937d38c804b58574'
  is: empty
  says: bob's account has no code and no delegation at the block
  for:
  - evidence-3
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  is: '3725114668080257604692'
  says: the channel holds 3,725.11 DAI
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  is: 0
  says: the channel holds no ETH
  for:
  - notes
- id: out
  call: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  fn: getTotalTransferred(address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '11000000000000000000000'
  says: the channel has transferred out 11,000 DAI
  for:
  - evidence-3
- id: no-dispute
  call: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  fn: getChannelDispute()(bytes32,uint256,bytes32,uint256,uint256)
  is:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  - 0
  says: no channel state was ever stored and no dispute phase is set
  for:
  - what
- id: no-exit-alice
  call: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0xe6887c0cc3c37cb2ee34bc58ab258f36825ca910'
  is: 0
  says: alice has no DAI registered as exitable
  for:
  - notes
- id: no-exit-bob
  call: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
  fn: getExitableAmount(address,address)(uint256)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '0x40e6ebcde0c3b29397ba452e937d38c804b58574'
  is: 0
  says: bob has no DAI registered as exitable
  for:
  - notes
- id: deposits-alice
  call: '0xd6543e03e3b1518f083daa7ec99beba6c718ffac'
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
  nonce: '0x40e6ebcde0c3b29397ba452e937d38c804b58574'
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw and disputeChannel need ECDSA sigs of both stored participants (CMCWithdraw.sol 92-99, CMCAdjudicator.sol 351-358), no ERC-1271; dispute record zero, 3,725.11 DAI held at the block"
  claims: "20f31fca9deda77e2a207e2ae3d86904c5cf7284f7cf9e6fcd7a39a7fe67654f"
related: []
---

## What happens

This two-party channel pays out only on ECDSA signatures of both participants. Once one account takes real code, no withdrawal or new dispute passes, and a dispute opened earlier on an old balance cannot be answered: the other loses. It is live and holds DAI; no dispute was ever opened.

## Evidence

- [withdraw](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) needs both participants' signatures, recovered with ECDSA; an account with real code is never asked itself.
- [disputeChannel](https://etherscan.io/address/0xd105b6b42206dfa6db00e6a4823bc88efac00476#code) checks both signatures on every balance submitted, so a newer one cannot replace an old one once a signer has real code.
- The [channel](https://etherscan.io/address/0xd6543e03e3b1518f083daa7ec99beba6c718ffac) holds 3,725 DAI after paying out 11,000; both participants signed its [last withdrawal](https://etherscan.io/tx/0x601a8e47e7119af67c10dcf1895ac15989507db5fdbf0bf8559db2d39fb4e4d2) and have no code.

## Reviewer notes

### Mechanism

A 45-byte clone of ChannelMastercopy 0xd105b6b4...0476. alice (slot 1) and bob (slot 2) are set once in setup (CMCCore.sol line 44). withdraw (CMCWithdraw.sol 52-100) and disputeChannel (CMCAdjudicator.sol 85-122, 343-359) each require checkSignature for alice and bob: ECDSA.recover compared with the stored address, no ERC-1271 branch; the library reverts when the precompile returns no address. exit pays only amounts registered by defundChannel or defundTransfer, which need a state stored by disputeChannel. Under EIP-8151 a participant with real code recovers to nothing, so every state it co-signed can no longer be enforced. At the block: dispute record all zero, 3,725.11 DAI held, 11,000 DAI transferred out, no ETH, both participants without code. The last withdraw (5,000 DAI, block 12,312,838, sent by alice) carries signatures that recover to alice and bob.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,647 addresses run this code.
- Ruled out: ERC-1271 or another way to ask a signer with code: checkSignature (LibChannelCrypto.sol 13-19) only compares the recovered address.
- Ruled out: an exit without signatures: getExitableAmount(DAI) is 0 for both, no dispute stored; no owner, admin or rescue function.
- Ruled out: an unused clone: own participants, lock set by setup, successful signed withdrawals; other clones not read.
- Ruled out: taken back alone: every state needs both signatures; no dispute ever started, so no timeout passed.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas; no replay listed for this code.
- Ruled out: dead keys: bob never sent a transaction (presumed live); alice's nonce is 6,244 at block 16,000,000 and at the block.
- Ruled out: value: 3,725.11 DAI is this address's own balance.

### Questions

- A CRITICAL card waits for a reader of another model family before it is confirmed (SWARM.md): its facts are checked, its confirmation is open.
- Whose the 3,725 DAI is: getTotalDepositsAlice(DAI) is 0, so the code counts it as bob's side, but the split is set by the latest state signed off chain, and whether either participant still holds a co-signed state or withdrawal for it is not shown on chain (if neither does, nothing relied on is voided and this would be a migration notice).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
