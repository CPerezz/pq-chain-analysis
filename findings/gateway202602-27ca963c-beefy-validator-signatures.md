---
id: gateway202602-27ca963c-beefy-validator-signatures
format: 2
title: Snowbridge releases funds on Polkadot votes a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: Forged Polkadot validator votes unlock the bridge's funds and can upgrade it; the fix is an upgrade sent from Polkadot.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x27ca963c279c93801941e1eb8799c23f407d68e7"
  name: "Gateway202602"
  project: snowbridge
  label:
  code: verified
  code_url: https://etherscan.io/address/0x27ca963c279c93801941e1eb8799c23f407d68e7#code
  proxy_of: "0x4ad0577c76afaef8aac23c661974340bb131426f"
  copies: 1
  family:
  upgradeable: 'yes'
  admin:
value:
  usd: 44
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Have Polkadot's validators sign bridge votes with post-quantum keys, and upgrade the gateway to a light client that checks them.
evidence_level: source
checks:
- id: client
  call: '0x27ca963c279c93801941e1eb8799c23f407d68e7'
  fn: BEEFY_CLIENT()(address)
  is: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  says: the gateway trusts the BEEFY light client at 0xbcbebc20
  for:
  - what
  - evidence-1
- id: ecdsa
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: BeefyClient.sol
  line: 313
  has: if (ECDSA.recover(commitmentHash, proof.v, proof.r, proof.s) != proof.account) {
  says: the light client checks each Polkadot validator's BEEFY vote with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: quorum
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: BeefyClient.sol
  line: 644
  has: return numValidators - (numValidators - 1) / 3;
  says: a commitment must claim signatures from two thirds of the validator set
  for:
  - what
- id: handover
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: BeefyClient.sol
  line: 427
  has: currentValidatorSet = nextValidatorSet;
  says: the next validator set is taken from a commitment the current set signed
  for:
  - notes
- id: verify
  source: '0x4ad0577c76afaef8aac23c661974340bb131426f'
  file: Verification.sol
  line: 132
  has: return BeefyClient(beefyClient).verifyMMRLeafProof(
  says: a message is accepted when its proof leads to a root the BEEFY client accepted
  for:
  - what
  - evidence-1
- id: submit
  source: '0x4ad0577c76afaef8aac23c661974340bb131426f'
  file: Gateway.sol
  line: 421
  has: if (!_verifyCommitment(commitment, headerProof, true)) {
  says: v2_submit dispatches a message only after that check
  for:
  - what
- id: unlock
  source: '0x4ad0577c76afaef8aac23c661974340bb131426f'
  file: Gateway.sol
  line: 510
  has: HandlersV2.unlockNativeToken(AGENT_EXECUTOR, command.payload);
  says: a message can unlock tokens and ether to any recipient
  for:
  - what
  - evidence-2
  - justification
- id: upgrade
  source: '0x4ad0577c76afaef8aac23c661974340bb131426f'
  file: Gateway.sol
  line: 506
  has: HandlersV2.upgrade(command.payload);
  says: the gateway is upgraded only by a command inside a proven message
  for:
  - upgradeable
  - justification
  - action
  - evidence-3
- id: agent
  call: '0x27ca963c279c93801941e1eb8799c23f407d68e7'
  fn: agentOf(bytes32)(address)
  args:
  - '0x81c5ab2571199e3188135178f3c2c8e2d268be1313d029b30f534fa579b69b79'
  is: '0xd803472c47a87d7b63e888de53f03b4191b846a8'
  says: the Asset Hub agent, which holds the bridged tokens, is 0xd803472c
  for:
  - evidence-2
  - whose
- id: agenteth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd803472c47a87d7b63e888de53f03b4191b846a8'
  is: '391847051733329196601'
  says: the agent holds 391.85 ETH
  for:
  - evidence-2
- id: mode
  call: '0x27ca963c279c93801941e1eb8799c23f407d68e7'
  fn: operatingMode()(uint8)
  is: '0'
  says: the gateway runs in its normal mode, not halted
  for:
  - notes
- id: docs
  ref: https://github.com/Snowfork/snowbridge/blob/cd4ad3288245b22eff3490dc13ae6aa6866d1162/docs/resources/infrastructure.md
  says: Snowbridge's own docs list this address as its Gateway
  for:
  - project
- id: finaltx
  tx: '0x718a096903812a88d19f686379bd39458db34ee1d347dfcd5c24a65d93ec793b'
  to: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  ok: true
  says: a relayer submits validator votes to the light client hours before the block
  for:
  - evidence-1
  - notes
- id: lastupgrade
  logs: '0x27ca963c279c93801941e1eb8799c23f407d68e7'
  topic: '0xbc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b'
  topics:
  - '0x0000000000000000000000004ad0577c76afaef8aac23c661974340bb131426f'
  from: 26377387
  to: 26377387
  count: 1
  says: the gateway switched to its current code in block 26,377,387, on 2026-11-09
  for:
  - justification
  - notes
- id: governance
  ref: https://github.com/Snowfork/snowbridge/blob/cd4ad3288245b22eff3490dc13ae6aa6866d1162/docs/architecture/governance.md
  says: Snowbridge's docs say Polkadot governance upgrades the gateway by a cross-chain message secured by the bridge itself
  for:
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: client, ecdsa, quorum, verify, submit, unlock and upgrade show proven messages unlock funds and upgrade the gateway on ECDSA validator votes"
  claims: "5bcb45e8b5ef31380c46e95c64ad0f3aee57885e44f07a3ff84b46a8af071ad1"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: v2_submit (Gateway.sol:421) dispatches Upgrade/UnlockNativeToken (506-510) only after a proof into BEEFY roots set by ECDSA validator votes (BeefyClient.sol:313); no admin upgrade path"
  claims: "e6c7facb56316e69d48ceea38ca6fe83520597cc40b46253c9c292ccc4eed5fb"
related:
- agent-d803472c-beefy-validator-signatures
---

## What happens

Snowbridge's gateway carries out messages from Polkadot, such as unlocking bridged tokens to any recipient, once they are proven against a light client that checks Polkadot validators' ECDSA votes. A quantum attacker who derives two thirds of their keys can prove a false message and take the funds.

## Evidence

- Messages are proven against the [BEEFY client](https://etherscan.io/address/0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f#code), which checks each validator's vote with ECDSA.
- An [unlock command](https://etherscan.io/address/0x4ad0577c76afaef8aac23c661974340bb131426f#code) pays out of the [Asset Hub agent](https://etherscan.io/address/0xd803472c47a87d7b63e888de53f03b4191b846a8), which holds 391.85 ETH and the bridged tokens.
- The gateway is upgraded only by a [command](https://etherscan.io/address/0x4ad0577c76afaef8aac23c661974340bb131426f#code) in a proven message, so a forged vote can also replace its code.

## Reviewer notes

### Mechanism

v2_submit (and submitV1) checks the message nonce, then _verifyCommitment: the commitment must be in a BridgeHub parachain header whose MMR leaf proves into the root held by BEEFY_CLIENT (0xbcbebc20, Verification.sol 131). The client stores a root only after submitInitial/submitFinal: commitments claim at least two thirds of the current or next validator set in a bitfield, and a random sample of the claimed signatures is checked with ECDSA.recover against validator addresses proven into the set's Merkle root (line 313). The next set comes from an MMR leaf of a signed commitment (line 427): a handover signed by the old set, with no admin. v2_dispatchCommand (onlySelf) runs Upgrade, SetOperatingMode, UnlockNativeToken (agent pays ETH or tokens via AgentExecutor), MintForeignToken and CallContract commands, so a forged commitment can pay out, mint and upgrade. Validators sign BEEFY votes with secp256k1 keys whose public keys are in the set.

### Checks

- eth_getCode at block 26,598,000: 357 bytes
- EIP-1967 implementation slot at block 26,598,000: 0x4ad0577c76afaef8aac23c661974340bb131426f
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify/Blockscout for 0x27ca963c279c93801941e1eb8799c23f407d68e7: verified, name GatewayProxy
- Sourcify/Blockscout for 0x4ad0577c76afaef8aac23c661974340bb131426f: verified, name Gateway202602
- value at block 26,598,000: 0.03 ETH + 0 priced tokens = $44
- Gateway is a proxy; the BEEFY client is fixed per implementation (immutable BEEFY_CLIENT), so changing it takes an upgrade command from Polkadot governance.
- The two BEEFY client addresses (0xbcbebc20, the live one, and the older 0x6ed05baa) are rows of the EIP-8151 review and are left to their lanes; no card on this address before.
- In use: 1,145 successful transactions to it in the 90 days to the block (XATU), mostly sendToken and v2_sendMessage, with 7 submitV1; the client got 428, the last a submitFinal.
- Value: the header's $44 is the gateway's own; the funds sit in the Asset Hub agent, filed separately.
- Rated MEDIUM: the fix is a gateway upgrade sent by Polkadot governance, proven against the same BEEFY votes; today's honest validators sign it, as they did for the upgrade of 2026-11-09, and validators must move to post-quantum keys (several parties). A forged upgrade after a CRQC is part of the impact.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: reviewed for #1273: the governance upgrade path and its last use backed by checks; MEDIUM kept.
