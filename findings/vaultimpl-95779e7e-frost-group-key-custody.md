---
id: vaultimpl-95779e7e-frost-group-key-custody
format: 2
title: Bridge vault pays out custody on one Schnorr key a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: A forged group signature releases all custody; the group can fix it only by a signed upgrade to another verifier.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x95779e7e1c943042255b8a78273fe6de4823cf06"
  name: "VaultImpl"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x95779e7e1c943042255b8a78273fe6de4823cf06#code
  proxy_of: "0x5376beedba9ba7f5b0396d28bd75473027b8bd55"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 3322
  whose: users
  basis: held
activity:
  txs_90d: 189
  last: 2026-12-08
impact: funds-loss
action: Upgrade the vault, by a group-signed call, to verify a post-quantum signature before custody depends on this key.
evidence_level: source
checks:
- id: verify-then-call
  source: "0x5376beedba9ba7f5b0396d28bd75473027b8bd55"
  file: VaultImpl.sol
  lines: [739, 744]
  has: "if (!_verifySignature(message, signature)) revert InvalidSignature();"
  says: authenticatedCall runs a call as the vault only after the group signature over it verifies
  for: [what, evidence-1]
- id: self-call
  source: "0x5376beedba9ba7f5b0396d28bd75473027b8bd55"
  file: VaultImpl.sol
  line: 744
  has: "(bool success, bytes memory returnData) = address(this).call(data);"
  says: the verified call is made by the vault to itself
  for: [what, evidence-1]
- id: only-auth
  source: "0x5376beedba9ba7f5b0396d28bd75473027b8bd55"
  file: VaultImpl.sol
  lines: [468, 470]
  has: "if (msg.sender != address(this)) revert NotSelf();"
  says: onlyAuth admits only the vault itself, that is, a call that passed the group signature
  for: [what, evidence-1, justification]
- id: withdraw-auth
  source: "0x5376beedba9ba7f5b0396d28bd75473027b8bd55"
  file: VaultImpl.sol
  lines: [774, 780]
  has: ") external onlyAuth nonReentrant {"
  says: withdrawFromBridge, which pays custody out, is onlyAuth
  for: [what, evidence-1]
- id: strategy-auth
  source: "0x5376beedba9ba7f5b0396d28bd75473027b8bd55"
  file: VaultImpl.sol
  line: 934
  has: "function withdrawAllFromStrategy(uint8 assetId) external onlyAuth {"
  says: pulling the custody back from the yield strategy is onlyAuth too
  for: [what, notes]
- id: upgrade-auth
  source: "0x5376beedba9ba7f5b0396d28bd75473027b8bd55"
  file: VaultImpl.sol
  line: 1152
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyAuth {"
  says: an upgrade needs the same group signature
  for: [what, justification, action, evidence-1]
- id: key-auth
  source: "0x5376beedba9ba7f5b0396d28bd75473027b8bd55"
  file: VaultImpl.sol
  line: 1009
  has: "function setDefaultPublicKey(bytes32 newPublicKey) external onlyAuth {"
  says: the group key can be replaced, but only by another BIP-340 key
  for: [justification, notes]
- id: bip340
  source: "0x5376beedba9ba7f5b0396d28bd75473027b8bd55"
  file: VaultImpl.sol
  line: 1168
  has: "return Bip340NaiveLib.verify(uint256(defaultPublicKey), rx, s, message);"
  says: the signature is a BIP-340 Schnorr signature by defaultPublicKey
  for: [what, evidence-2]
- id: secp256k1
  source: "0x5376beedba9ba7f5b0396d28bd75473027b8bd55"
  file: Bip340NaiveLib.sol
  lines: [61, 64]
  has: "EllipticCurve.jacMul(e, px, py, 1, Secp256k1.AA, Secp256k1.PP);"
  says: the verifier computes s*G - e*P on secp256k1 in Solidity
  for: [what, evidence-2]
- id: implementation
  storage: "0x95779e7e1c943042255b8a78273fe6de4823cf06"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x5376beedba9ba7f5b0396d28bd75473027b8bd55"
  says: the vault runs VaultImpl
  for: [what, evidence-1]
- id: group-key
  call: "0x95779e7e1c943042255b8a78273fe6de4823cf06"
  fn: defaultPublicKey()(bytes32)
  is: "0xb6a6cf5121ae3aca081160fe538dc4981f92ffa206088603aa481baea26d2d31"
  says: the group's public key is stored on chain
  for: [what, evidence-2]
- id: signed-calls
  call: "0x95779e7e1c943042255b8a78273fe6de4823cf06"
  fn: authNonce()(uint256)
  is: 77
  says: the group has signed 77 calls to this vault
  for: [notes, evidence-3]
- id: payout-tx
  tx: "0x30760be2e32d46d293c5ff595a610ebb72519500962fe01c0ad2a22fd2f66c81"
  to: "0x95779e7e1c943042255b8a78273fe6de4823cf06"
  ok: true
  says: a relayer submitted a group-signed withdrawFromBridge in block 26,586,984
  for: [evidence-3]
- id: usdc
  call: "0x95779e7e1c943042255b8a78273fe6de4823cf06"
  fn: assets(uint8)(address)
  args: [0]
  is: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  says: asset 0 is USDC
  for: [what, notes]
- id: usdt
  call: "0x95779e7e1c943042255b8a78273fe6de4823cf06"
  fn: assets(uint8)(address)
  args: [1]
  is: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: asset 1 is USDT
  for: [what, notes]
- id: usdc-total
  call: "0x95779e7e1c943042255b8a78273fe6de4823cf06"
  fn: totalAssets(uint8)(uint256)
  args: [0]
  is: 457048038
  says: the vault controls 457.05 USDC, in the vault and its strategy
  for: [notes]
- id: usdt-total
  call: "0x95779e7e1c943042255b8a78273fe6de4823cf06"
  fn: totalAssets(uint8)(uint256)
  args: [1]
  is: 104074459013
  says: the vault controls 104,074.46 USDT, in the vault and its strategy
  for: [notes]
- id: relayer
  call: "0x95779e7e1c943042255b8a78273fe6de4823cf06"
  fn: isRelayer(address)(bool)
  args: ["0x896f346bc711a8fd2cda87ea6c84de85bdd52e7c"]
  is: true
  says: the account that submitted the payout is an authorised relayer
  for: [notes]
- id: relayer-eoa
  nonce: "0x896f346bc711a8fd2cda87ea6c84de85bdd52e7c"
  is: 80
  says: the relayer is an ordinary account that has sent 80 transactions
  for: [notes]
- id: relayer-admin
  call: "0x95779e7e1c943042255b8a78273fe6de4823cf06"
  fn: relayerAdmin()(address)
  is: "0x943210016467e6e93b579eb22c55f8ad795bf9a8"
  says: the relayer admin, which can add relayers
  for: [notes]
- id: relayer-admin-eoa
  code: "0x943210016467e6e93b579eb22c55f8ad795bf9a8"
  is: empty
  says: the relayer admin is an account without code
  for: [notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-08
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b01a-70da-93c6-bf0cbb4c2557, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: VaultImpl gates payouts and UUPS upgrades on the stored BIP-340 group key; verified source, pinned state and the signed withdrawal establish forgeable custody and a signed upgrade path."
  claims: "38a0de0692c77897ced93952900ba0fc48b04ea09b2577c070ae9c6377a72cb9"
related: []
---

## What happens

This bridge vault holds USDC and USDT backing a Bitcoin-side asset. It pays them out, upgrades itself and replaces its
key only on a BIP-340 Schnorr signature by one FROST group key, stored on chain. A quantum computer that recovers that
key's secret signs any of these and takes the custody.

## Evidence

- [VaultImpl](https://etherscan.io/address/0x5376beedba9ba7f5b0396d28bd75473027b8bd55#code) runs a call only after the
  group signature over it verifies; withdrawals, upgrades and key changes accept only such calls.
- The signature is checked in Solidity on secp256k1 against `defaultPublicKey`, which the
  [vault](https://etherscan.io/address/0x95779e7e1c943042255b8a78273fe6de4823cf06#readProxyContract) stores.
- The group signs live payouts: a [withdrawal](https://etherscan.io/tx/0x30760be2e32d46d293c5ff595a610ebb72519500962fe01c0ad2a22fd2f66c81)
  in block 26,586,984 is one of 77 calls it has signed.

## Reviewer notes

### Mechanism

`authenticatedCall` (VaultImpl.sol lines 732-751) hashes the calldata with `authNonce`, the chain id and the vault's
address, requires `_verifySignature` (line 740), then calls the vault itself (line 744). Every function that moves
custody or changes control is `onlyAuth`, which admits only the vault as caller (lines 468-470): `withdrawFromBridge`
(774-780), the strategy withdrawals (926, 934), `setStrategy`, `setDefaultPublicKey` (1009) and `_authorizeUpgrade`
(1152). `_verifySignature` (1168) runs `Bip340NaiveLib.verify` against `defaultPublicKey`: s·G − e·P on secp256k1 in
Solidity (Bip340NaiveLib.sol 56-90), with no curve precompile. The key is a FROST group key, but it verifies as one x-only
secp256k1 key, so its secret is one discrete log a quantum computer can take from the stored public key. Submission is
limited to relayers (`onlyRelayer`): two are set, and the payout's relayer and the relayer admin are ordinary accounts
whose keys have signed transactions, so the same attacker recovers one of them too; with no relayer set, the gate is
open. With the group secret an attacker signs `withdrawAllFromStrategy` and `withdrawFromBridge` to its own address, or
an upgrade.

Pattern: PQ-11, which names Schnorr and FROST threshold signatures. Not PQ-5: no m-of-n set of keys is checked on
chain, only the one aggregate key. Not PQ-4: the scheme is Schnorr in curve arithmetic, not `ecrecover` ECDSA. Rated as
the Chainflip KeyManager card (PQ-11, MEDIUM): the group can replace the verifier by signing an upgrade, a contract
upgrade (rubric step 3); `setDefaultPublicKey` only moves to another secp256k1 key and fixes nothing.

### Checks

- Block 26,588,000: implementation VaultImpl; `defaultPublicKey` 0xb6a6…2d31; `authNonce` 77; asset 0 USDC with 457.05
  and asset 1 USDT with 104,074.46 under `totalAssets` (vault plus strategy 0x5c5d…0100); two relayers.
- `value.usd` counts only what the proxy itself holds; most of the custody sits in the strategy.
- Not filed: the earlier beacon topology. FrostBeacon 0xdb7f086b8004016f25d0479c59a597e355a53673 (unverified,
  `beaconPublicKey` the same key, implementation 0x0b838640fcea883bcf2499500a6c231af0f1740b) and its two BeaconProxies
  0x2f7b7b32618ce7e775f6e6c3ebc821cfa1a25332 (USDT) and 0x881b8539f7fc5017896c67581783afa8db4659fa (USDC) hold
  nothing and have `authNonce` 0. VaultImpl's own comment says the UUPS vault replaces that topology: retired copies.
- Header facts from the scaffold at the block; activity counts calls in XATU's traces of the 90 days to it.

### History

- 2026-12-08: filed from issue #247 (lead from #205) by parithosh:01a257ba-645f.
