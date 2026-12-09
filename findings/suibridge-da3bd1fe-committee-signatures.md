---
id: suibridge-da3bd1fe-committee-signatures
format: 2
title: Sui bridge pays out its vault on committee keys a quantum computer can forge
status: confirmed
severity: MEDIUM
justification: "Forged committee keys release the bridge vault; only an upgrade signed by the committee's majority fixes it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xda3bd1fe1973470312db04551b65f401bc8a92fd"
  name: "SuiBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xda3bd1fe1973470312db04551b65f401bc8a92fd#code
  proxy_of: "0xa60f29201aeae592d9ab95747ae1cf425dbb036c"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2675
  last: 2026-12-08
impact: funds-loss
action: Upgrade the bridge and committee to check a post-quantum signature or proof; new ECDSA keys do not help.
evidence_level: source
checks:
- id: transfer-verified
  source: "0xa60f29201aeae592d9ab95747ae1cf425dbb036c"
  file: SuiBridge.sol
  line: 61
  has: "verifyMessageAndSignatures(message, signatures, BridgeUtils.TOKEN_TRANSFER)"
  says: transferBridgedTokensWithSignatures runs only after the message's signatures are verified
  for: [what, evidence-1]
- id: committee-call
  source: "0xa60f29201aeae592d9ab95747ae1cf425dbb036c"
  file: MessageVerifier.sol
  line: 41
  has: "committee.verifySignatures(signatures, message);"
  says: the verification is the committee contract's verifySignatures
  for: [what, evidence-1]
- id: pays-vault
  source: "0xa60f29201aeae592d9ab95747ae1cf425dbb036c"
  file: SuiBridge.sol
  line: 260
  has: "vault.transferERC20(tokenAddress, recipientAddress, amount);"
  says: the verified transfer pays the signed recipient from the vault
  for: [what, evidence-1]
- id: committee
  call: "0xda3bd1fe1973470312db04551b65f401bc8a92fd"
  fn: committee()(address)
  is: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  says: the committee contract the bridge asks at the block
  for: [what, notes]
- id: committee-impl
  storage: "0xee2d52477a7c1a7be0b0347dbe7e3b15185b416f"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0xa470ca92126bd6b6f6e98f3010c7e384f223b63b"
  says: the committee is a proxy to the verified BridgeCommittee
  for: [notes]
- id: ecdsa
  source: "0xa470ca92126bd6b6f6e98f3010c7e384f223b63b"
  file: BridgeCommittee.sol
  line: 92
  has: "(signer,,) = ECDSA.tryRecover(BridgeUtils.computeHash(message), v, r, s);"
  says: each signature is recovered with ECDSA
  for: [what, evidence-2]
- id: stake
  source: "0xa470ca92126bd6b6f6e98f3010c7e384f223b63b"
  file: BridgeCommittee.sol
  line: 105
  has: "require(approvalStake >= requiredStake, \"BridgeCommittee: Insufficient stake amount\");"
  says: the recovered members' stake must reach the message type's threshold
  for: [what, evidence-2]
- id: transfer-threshold
  source: "0xa60f29201aeae592d9ab95747ae1cf425dbb036c"
  file: BridgeUtils.sol
  line: 56
  has: "uint32 public constant TRANSFER_STAKE_REQUIRED = 3334;"
  says: a transfer needs 3,334 of 10,000 stake units, a third of the committee
  for: [what, evidence-2]
- id: upgrade-path
  source: "0xa60f29201aeae592d9ab95747ae1cf425dbb036c"
  file: CommitteeUpgradeable.sol
  line: 45
  has: "function upgradeWithSignatures(bytes[] memory signatures, BridgeUtils.Message memory message)"
  says: the bridge is upgraded only by a message the committee signs
  for: [justification, action, notes]
- id: upgrade-threshold
  source: "0xa60f29201aeae592d9ab95747ae1cf425dbb036c"
  file: BridgeUtils.sol
  line: 59
  has: "uint32 public constant UPGRADE_STAKE_REQUIRED = 5001;"
  says: an upgrade needs more than half of the committee's stake
  for: [justification, action]
- id: vault
  call: "0xda3bd1fe1973470312db04551b65f401bc8a92fd"
  fn: vault()(address)
  is: "0x312e67b47a2a29ae200184949093d92369f80b53"
  says: the vault the bridge pays from
  for: [what, evidence-3]
- id: vault-owner
  call: "0x312e67b47a2a29ae200184949093d92369f80b53"
  fn: owner()(address)
  is: "0xda3bd1fe1973470312db04551b65f401bc8a92fd"
  says: the bridge owns the vault, which pays only on the bridge's call
  for: [what, evidence-3]
- id: vault-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0x312e67b47a2a29ae200184949093d92369f80b53"]
  is: 2730538913198315135439
  says: the vault holds 2,730.5 WETH
  for: [what, whose, evidence-3]
- id: vault-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x312e67b47a2a29ae200184949093d92369f80b53"]
  is: 5752008882836
  says: the vault holds 5,752,008.88 USDT
  for: [what, whose, evidence-3]
- id: vault-wbtc
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: balanceOf(address)(uint256)
  args: ["0x312e67b47a2a29ae200184949093d92369f80b53"]
  is: 9073014788
  says: the vault holds 90.73 WBTC
  for: [what, whose, evidence-3]
- id: unpaused
  call: "0xda3bd1fe1973470312db04551b65f401bc8a92fd"
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for: [what]
- id: claim-tx
  tx: "0xac4221e09e99deb4cb8df5bc818472c01bd754e847343eb2deb07315c50447b4"
  to: "0xda3bd1fe1973470312db04551b65f401bc8a92fd"
  ok: true
  says: a transfer claimed with committee signatures succeeded on the block's day, putting the signers' public keys on chain
  for: [evidence-2, notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b947-72e8-b301-3725f781c131, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified source ties vault payouts to 3,334 stake units of ECDSA signatures and upgrades to 5,001; pinned reads confirm the live committee, funded vault and unpaused bridge, with no duplicate."
  claims: "9f02d970c1fabc3cb251944b11cc08d787299738c828ab41fa46c1b4b76d723e"
related: []
---

## What happens

The Sui bridge pays transfers from Sui out of its vault, which holds 2,730 WETH, 5.75 million USDT and 90.7 WBTC.
It pays on ECDSA signatures of Sui's bridge committee worth a third of its stake. A quantum computer that recovers
those keys signs any transfer and empties the vault.

## Evidence

- In the [verified source](https://etherscan.io/address/0xa60f29201aeae592d9ab95747ae1cf425dbb036c#code), a transfer runs only after the committee verifies its signatures, then the vault pays the signed recipient.
- The [committee](https://etherscan.io/address/0xa470ca92126bd6b6f6e98f3010c7e384f223b63b#code) recovers each signature with ECDSA and needs 3,334 of 10,000 stake units; [claims](https://etherscan.io/tx/0xac4221e09e99deb4cb8df5bc818472c01bd754e847343eb2deb07315c50447b4) carry those signatures.
- The [vault](https://etherscan.io/address/0x312e67b47a2a29ae200184949093d92369f80b53), owned by the bridge, holds 2,730.5 WETH, 5,752,008 USDT and 90.73 WBTC.

## Reviewer notes

### Mechanism

`transferBridgedTokensWithSignatures` (SuiBridge.sol 55-103) runs the `verifyMessageAndSignatures` modifier (61),
which calls the committee's `verifySignatures` (MessageVerifier.sol 41). BridgeCommittee recovers each signature with
`ECDSA.tryRecover` (92), adds the stake of members not blocklisted (95-102) and requires the type's threshold (105):
3,334 for a transfer (BridgeUtils.sol 56). The bridge then pays from the vault (`_transferTokensFromVault`, 244-262),
within the limiter's per-route cap (264). With keys worth 5,001 a forger also signs an upgrade (CommitteeUpgradeable.sol
45; threshold at BridgeUtils.sol 59), a limit change or an unfreeze, so the cap does not hold. The same upgrade path,
signed by today's members, is the fix: several parties acting, MEDIUM.

### Checks

- At block 26,588,000: the bridge's `committee()` and `vault()`, the committee's implementation slot, the vault's
  owner, its WETH, USDT and WBTC balances (no ETH, no USDC), `paused()` false.
- Header value is the bridge proxy's own ($0); the funds sit in the vault, named in the card and its checks.
- Admin: the EIP-1967 admin slot is empty; upgrades are UUPS, authorised only by `upgradeWithSignatures`.
- Not read: the members' stakes and how many keys reach a third; the committee's own upgrade path matches (same base).

### History

- 2026-12-09: found on issue 324 (foreign validator signatures checked on Ethereum) and filed at block 26,588,000.
