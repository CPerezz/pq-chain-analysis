---
id: l1tokenvault-f127aef6-groth16-bls12-381
format: 2
title: Tokamak channel vault pays out on proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: A forged BLS12-381 Groth16 proof credits an unbacked balance, paid from the vault's TON; the owner can upgrade.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf127aef661c815ad46c5159146078f6f1e9f5f61"
  name: "L1TokenVault"
  project: tokamak-network
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf127aef661c815ad46c5159146078f6f1e9f5f61#code
  proxy_of: "0xff78b4395e4e37e4d107c4ccc98380a51bd0febf"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xbe637160d21975ef1e0270d32bfc547c2ea8dcc3"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last: 2026-06-12
impact: funds-loss
action: Upgrade the vault to accept only a hash-based (STARK or WHIR) proof for withdrawals from a channel.
evidence_level: source
checks:
- id: project-repo
  ref: "https://github.com/tokamak-network/Tokamak-zk-EVM-contracts/blob/d6162851fe260a34dac70a112d831596a1f11889/bridge/CHANGELOG.md#L49"
  says: "Tokamak Network's own changelog lists this vault proxy at line 49 and its implementation at line 50"
  for: [project]
- id: channel-manager
  call: "0x992e2ae206620d811832a8f697c526c4f95974b6"
  fn: getChannelManager(uint256)(address)
  args: [108336797649051254585401751173864353497144788660297920004548699607442466523065]
  is: "0x3108d92a38bfb4b3396de7ad4d92318a8fbe61d7"
  says: the channel registry names this channel's manager, which the vault asks for the verifier
  for: [notes]
- id: channel-verifier
  call: "0x3108d92a38bfb4b3396de7ad4d92318a8fbe61d7"
  fn: grothVerifier()(address)
  is: "0xc1523baf508b5d45663cb69fc0ca7f35e82101eb"
  says: the channel's manager uses the Groth16Verifier at 0xc152…01eb
  for: [what, evidence-2]
- id: proof-gates-update
  source: "0xff78b4395e4e37e4d107c4ccc98380a51bd0febf"
  file: L1TokenVault.sol
  lines: [333, 335]
  has: "bool ok = context.channelManager.grothVerifier() .verifyProof(proof.pA, proof.pB, proof.pC, publicSignals); if (!ok) revert GrothProofRejected();"
  says: a channel vault update goes through only if the channel's Groth16 verifier accepts its proof
  for: [what, evidence-1, justification]
- id: withdraw-credits
  source: "0xff78b4395e4e37e4d107c4ccc98380a51bd0febf"
  file: L1TokenVault.sol
  line: 176
  has: _availableBalances[msg.sender] += amount;
  says: withdrawFromChannelVault credits the caller the amount the proven update takes out of the channel
  for: [what, evidence-1, justification]
- id: claim-pays
  source: "0xff78b4395e4e37e4d107c4ccc98380a51bd0febf"
  file: L1TokenVault.sol
  line: 267
  has: asset.safeTransfer(msg.sender, amount);
  says: claimToWallet pays a credited balance out in the vault's token
  for: [what, justification]
- id: join-by-toll
  source: "0xff78b4395e4e37e4d107c4ccc98380a51bd0febf"
  file: L1TokenVault.sol
  line: 127
  has: asset.safeTransferFrom(msg.sender, address(this), joinTollAmount);
  says: joinChannel registers any caller who pays the channel's toll
  for: [notes]
- id: bls12-381-pairing
  source: "0xc1523baf508b5d45663cb69fc0ca7f35e82101eb"
  file: Groth16Verifier.sol
  line: 195
  has: staticcall(sub(gas(), 2000), 0x0f, _pPairing, 1536, _pPairing, 0x20)
  says: the verifier decides with the BLS12-381 pairing precompile (EIP-2537, address 0x0f)
  for: [what, evidence-2]
- id: upgrade-by-owner
  source: "0xff78b4395e4e37e4d107c4ccc98380a51bd0febf"
  file: L1TokenVault.sol
  line: 346
  has: function _authorizeUpgrade(address) internal override onlyOwner { }
  says: the owner can upgrade the vault
  for: [justification, action]
- id: owner-safe
  call: "0xbe637160d21975ef1e0270d32bfc547c2ea8dcc3"
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe with a threshold of two
  for: [notes]
- id: asset-ton
  call: "0xf127aef661c815ad46c5159146078f6f1e9f5f61"
  fn: asset()(address)
  is: "0x2be5e8c109e2197d077d13a82daead6a9b3433c5"
  says: the vault's asset is TON (Tokamak Network Token)
  for: [what, notes]
- id: ton-held
  call: "0x2be5e8c109e2197d077d13a82daead6a9b3433c5"
  fn: balanceOf(address)(uint256)
  args: ["0xf127aef661c815ad46c5159146078f6f1e9f5f61"]
  is: 3099217100001000000001
  says: the vault holds 3,099.2 TON
  for: [notes]
- id: last-claims
  logs: "0xf127aef661c815ad46c5159146078f6f1e9f5f61"
  topic: "0x4fb0c8552ec9f12a4ec6cb36fe423b7cb7350fd73b26c54d00d586660ecdb911"
  from: 25299391
  to: 25299751
  min: 10
  says: users claimed balances out of the vault on 2026-06-12
  for: [notes]
- id: join-toll
  call: "0x3108d92a38bfb4b3396de7ad4d92318a8fbe61d7"
  fn: joinToll()(uint256)
  is: 4000000000000000000
  says: joining that channel costs 4 TON
  for: [notes]
- id: tolls-held
  call: "0xf127aef661c815ad46c5159146078f6f1e9f5f61"
  fn: tollTreasuryBalance()(uint256)
  is: 1047000000000000000000
  says: 1,047 TON of what the vault holds are join tolls
  for: [notes]
- id: tokamak-verifier
  call: "0x3108d92a38bfb4b3396de7ad4d92318a8fbe61d7"
  fn: tokamakVerifier()(address)
  is: "0xfc0bacc0628bafacb7ce52fde21680caaa3cc9e1"
  says: the channel's state updates are checked by the Tokamak verifier at 0xfc0b…c9e1
  for: [notes]
- id: tokamak-bls12-381
  bytecode: "0xfc0bacc0628bafacb7ce52fde21680caaa3cc9e1"
  has: "73eda753299d7d483339d80809a1d80553bda402fffe5bfeffffffff00000001"
  says: that verifier's code carries the BLS12-381 scalar-field modulus
  for: [notes]
- id: tokamak-gates-state
  source: "0x3108d92a38bfb4b3396de7ad4d92318a8fbe61d7"
  file: ChannelManager.sol
  line: 467
  has: if (!ok) revert TokamakProofRejected();
  says: a channel state update, which sets the root vector the vault checks, passes only if the Tokamak proof verifies
  for: [notes]
- id: team-line
  source: "0xff78b4395e4e37e4d107c4ccc98380a51bd0febf"
  file: src/BridgeStructs.sol
  line: 83
  has: "struct TokamakProofPayload {"
  says: the verified source names Tokamak's proof payload
  for: [project]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawFromChannelVault credits the difference (L1TokenVault.sol:176) once the immutable BLS12-381 grothVerifier accepts (333-335); claimToWallet pays TON (267); UUPS onlyOwner (346)"
  claims: "73791be7bc8b99d60ce57c571b933743a85e263418f427ab780c4d5d55fa0af8"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawFromChannelVault credits the difference (L1TokenVault.sol:176) once the immutable BLS12-381 grothVerifier accepts (333-335); claimToWallet pays TON (267); UUPS onlyOwner (346)"
  claims: "b2c28e5e96a52241c88671f6b05070286ea661879f6a77cec3f96c75897b36a4"
- who: "parithosh:01a25a43-beea, Anthropic (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawFromChannelVault credits once the immutable BLS12-381 Groth16 verifier accepts (L1TokenVault.sol:176, 333-335); claimToWallet pays from the TON held (267); owner upgrades (346)"
  claims: "01a6bf12b08d1101d0ccb0a729a04ebb497f51bc5c07f3607a533b66c5c3ab4d"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: Tokamak Network's own repository lists this address as the L1TokenVault proxy and 0xff78b439 as its implementa"
  claims: "bee45159e5a541ae81d9c007262477c770a990e2ff4f164c4a804dca997d31bd"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The team is pinned: Tokamak Network's own changelog lists this address as the L1TokenVault proxy and its implementation at a full commit; the vault's other checks re-run at the block."
  claims: "0d2e8694804741f652eafc55cb3721b529039b66194e05e33a518077e1fefc9c"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint and redeem accept a Groth16 proof over BLS12-381; the verified source names Tokamak's proof payload, which now backs the project"
  claims: "39583ad90aa4c4c01117136b0037d85e471f0393aea1b0bc44eadc24d392e5b9"
related: []
---

## What happens

This vault holds the TON that users bring into Tokamak's zk channels. A user takes value out of a channel with a Groth16 proof over the BLS12-381 curve, and the vault then pays the user. With the setup trapdoor, an attacker proves an unbacked withdrawal credit, paid up to the TON the vault holds.

## Evidence

- [withdrawFromChannelVault](https://etherscan.io/address/0xff78b4395e4e37e4d107c4ccc98380a51bd0febf#code) credits the caller once the channel's Groth16 verifier accepts the proof, and claimToWallet pays that balance out.
- [The channel's verifier](https://etherscan.io/address/0xc1523baf508b5d45663cb69fc0ca7f35e82101eb#code) decides with the BLS12-381 pairing precompile.

## Reviewer notes

### Mechanism

`withdrawFromChannelVault` (L1TokenVault.sol lines 166-179) takes the update's current and new user values, credits the difference (line 176), and calls `_verifyAndApplyChannelVaultUpdate`, which reverts unless the channel manager's `grothVerifier()` accepts the proof over five public signals: the current root, the new root, the user's key and both values (lines 326-335). `claimToWallet` (line 259) pays a credited balance in TON. `joinChannel` registers any caller who pays the toll (4 TON on channel 1083…3065). The verifier 0xc152…01eb is a Groth16 verifier on BLS12-381 (precompiles 0x0b, 0x0c, 0x0f; line 195 is the pairing). With the trapdoor, a prover satisfies the pairing for any public signals, so a forged update claims a balance no deposit backs. The verifier is immutable in each ChannelManager; the vault (UUPS, line 346) can be upgraded by its owner, a 2-of-3 Safe.

### Checks

- Block 26,588,000: the vault holds 3,099.2 TON, of which 1,047 TON are join tolls (`tollTreasuryBalance()`); TON is not in the price list, so `value.usd` reads 0.
- Two channels: 1083…3065 (manager 0x3108…61D7) and 4632…1087 (manager 0xc787…645c); both managers use the Groth16 verifier 0xc152…01eb and the Tokamak verifier 0xfC0B…C9E1 (unverified). The registry's newer verifiers (0x5618…eB55 and 0x21cf…87D5 for Groth16, 0x9fdb…2bd for the Tokamak proof) are used by no channel at the block.
- Activity: the last vault events Blockscout lists are claims on 2026-06-12; the 90-day count was not measured.
- The channel managers also move the root vector on a Tokamak proof (ChannelManager.sol line 467), checked by 0xfC0B…C9E1, unverified but carrying the BLS12-381 scalar-field modulus; a forged one would rewrite the token-vault tree the withdrawal proof starts from. Its proof system was not identified further.
- Team: Tokamak Network's own repository lists this address as the L1TokenVault proxy and 0xff78b439 as its implementation (tokamak-network/Tokamak-zk-EVM-contracts, bridge/CHANGELOG.md lines 49-50 at d6162851).

### History

- 2026-12-08: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: filed as a candidate, MEDIUM (exposure rubric: the fix is an upgrade). PQ-7's text names BN254; this verifier is the same break on BLS12-381.
- 2026-12-09: team name checked for #582.
