---
id: agent-d803472c-beefy-validator-signatures
format: 2
title: 'Snowbridge''s vault pays out on Polkadot votes a quantum computer could forge'
status: confirmed
severity: MEDIUM
justification: Forged BEEFY votes make the gateway empty this vault; the fix is a gateway upgrade sent from Polkadot.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0xd803472c47a87d7b63e888de53f03b4191b846a8"
  name: "Agent"
  project: snowbridge
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd803472c47a87d7b63e888de53f03b4191b846a8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin: '0x27ca963c279c93801941e1eb8799c23f407d68e7'
value:
  usd: 8618798
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the BEEFY light client to post-quantum validator signatures and upgrade the gateway to trust it.
evidence_level: source
checks:
- id: gateway
  call: '0xd803472c47a87d7b63e888de53f03b4191b846a8'
  fn: GATEWAY()(address)
  is: '0x27ca963c279c93801941e1eb8799c23f407d68e7'
  says: only the Snowbridge gateway may call this agent
  for:
  - what
  - evidence-1
  - admin
- id: onlygw
  source: '0xd803472c47a87d7b63e888de53f03b4191b846a8'
  file: Agent.sol
  line: 30
  has: if (msg.sender != GATEWAY) {
  says: invoke rejects any other caller
  for:
  - what
  - evidence-1
- id: delegate
  source: '0xd803472c47a87d7b63e888de53f03b4191b846a8'
  file: Agent.sol
  line: 33
  has: return executor.delegatecall(data);
  says: the agent runs whatever the gateway sends in its own context, with no other admin
  for:
  - what
  - upgradeable
- id: agentof
  call: '0x27ca963c279c93801941e1eb8799c23f407d68e7'
  fn: agentOf(bytes32)(address)
  args:
  - '0x81c5ab2571199e3188135178f3c2c8e2d268be1313d029b30f534fa579b69b79'
  is: '0xd803472c47a87d7b63e888de53f03b4191b846a8'
  says: the gateway names this address as the Asset Hub agent, which unlock commands pay from
  for:
  - what
  - whose
- id: unlock
  source: '0x4ad0577c76afaef8aac23c661974340bb131426f'
  file: Gateway.sol
  line: 510
  has: HandlersV2.unlockNativeToken(AGENT_EXECUTOR, command.payload);
  says: an unlock command in a proven message pays from the agent to any recipient
  for:
  - what
  - evidence-2
  - justification
- id: client
  call: '0x27ca963c279c93801941e1eb8799c23f407d68e7'
  fn: BEEFY_CLIENT()(address)
  is: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  says: the gateway proves messages against the BEEFY client at 0xbcbebc20
  for:
  - evidence-2
- id: ecdsa
  source: '0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f'
  file: BeefyClient.sol
  line: 313
  has: if (ECDSA.recover(commitmentHash, proof.v, proof.r, proof.s) != proof.account) {
  says: that client checks Polkadot validators' votes with ECDSA
  for:
  - what
  - evidence-2
  - justification
- id: upgrade
  source: '0x4ad0577c76afaef8aac23c661974340bb131426f'
  file: Gateway.sol
  line: 506
  has: HandlersV2.upgrade(command.payload);
  says: the gateway changes only through an upgrade command in a proven message
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd803472c47a87d7b63e888de53f03b4191b846a8'
  is: '391847051733329196601'
  says: the agent holds 391.85 ETH
  for:
  - evidence-3
- id: docs
  ref: https://github.com/Snowfork/snowbridge/blob/cd4ad3288245b22eff3490dc13ae6aa6866d1162/docs/resources/infrastructure.md
  says: Snowbridge's own docs list this address as the Asset Hub sovereign account on Ethereum
  for:
  - project
  - evidence-3
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd803472c47a87d7b63e888de53f03b4191b846a8'
  is: '471486243101050016176'
  says: the agent holds 471.49 WETH
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd803472c47a87d7b63e888de53f03b4191b846a8'
  is: '584089932501'
  says: the agent holds 584,089.93 USDC
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd803472c47a87d7b63e888de53f03b4191b846a8'
  is: '379365125693'
  says: the agent holds 379,365.13 USDT
  for:
  - evidence-3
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
- id: enaallowance
  call: '0x57e114b691db790c35207b2e685d4a43181e6061'
  fn: allowance(address,address)(uint256)
  args:
  - '0xd803472c47a87d7b63e888de53f03b4191b846a8'
  - '0x96b481c22ee3d6c3667f8c7f60c9e00212799f50'
  is: '0'
  says: the agent's one recorded approval, on ENA, is zero at the block
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: GATEWAY, onlygw, delegate, agentof, unlock and ecdsa show the vault pays whatever the gateway sends, on messages proven against ECDSA BEEFY votes"
  claims: "f2766cac6bc227c71163494bbacbffba93a1eeaef7532f46aa23f6a9efeeede9"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Agent.sol:30-33 lets only GATEWAY delegatecall; Gateway.sol:510 unlock pays from agentOf(AssetHub)=this address; BeefyClient.sol:313 checks validator votes by ECDSA.recover"
  claims: "481e00919369ee9915c01f813cdb3ca7653ae49ed8d7388f6593adc048dd3151"
related:
- gateway202602-27ca963c-beefy-validator-signatures
---

## What happens

This agent holds the tokens and ether users bridge from Ethereum to Polkadot's Asset Hub, and pays them out whenever the Snowbridge gateway tells it to. The gateway acts on messages proven against Polkadot validators' ECDSA votes, so a quantum attacker who derives enough of their keys can empty it.

## Evidence

- The [agent](https://etherscan.io/address/0xd803472c47a87d7b63e888de53f03b4191b846a8#code) runs any call from the [gateway](https://etherscan.io/address/0x27ca963c279c93801941e1eb8799c23f407d68e7) and from nobody else.
- The gateway's [unlock command](https://etherscan.io/address/0x4ad0577c76afaef8aac23c661974340bb131426f#code) pays from it once a message is proven against the [BEEFY client](https://etherscan.io/address/0xbcbebc20a0fdf9efd53b5852a71869b0cf25283f#code), which checks votes with ECDSA.
- Snowbridge's [docs](https://github.com/Snowfork/snowbridge/blob/cd4ad3288245b22eff3490dc13ae6aa6866d1162/docs/resources/infrastructure.md) name it the Asset Hub sovereign account; it holds 391.85 ETH, 471.49 WETH, 584,090 USDC and 379,365 USDT.

## Reviewer notes

### Mechanism

Agent.invoke(executor, data) requires msg.sender == GATEWAY (immutable, the Snowbridge gateway proxy) and delegatecalls the executor. The gateway's v2_dispatchCommand handles UnlockNativeToken by resolving the Asset Hub agent (agentOf(ASSET_HUB_AGENT_ID) is this address) and having it send ether or tokens to the recipient in the command (HandlersV2.unlockNativeToken, through AgentExecutor). A command runs only inside a message that v2_submit or submitV1 proved into a root the BEEFY client stored, and the client stores roots after checking a sample of Polkadot validators' secp256k1 BEEFY votes with ECDSA.recover against at least two thirds of the set. The agent has no admin, owner or upgrade of its own: what it pays is decided by the gateway, whose only upgrade path is an Upgrade command in a proven message.

### Checks

- eth_getCode at block 26,598,000: 899 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,598,000: no answer
- Sourcify/Blockscout for 0xd803472c47a87d7b63e888de53f03b4191b846a8: verified, name Agent
- value at block 26,598,000: 391.85 ETH + 15 priced tokens = $8,618,798
- Value: the header's $8,618,798 is what this address holds (ETH and priced tokens); unpriced bridged tokens are not counted.
- Not counted in activity: the agent is called only internally by the gateway; the gateway had 1,145 successful transactions in the 90 days to the block (XATU).
- No other way out: the agent's one recorded token approval (ENA, to 0x96b481c2) is zero at the block.
- Rated MEDIUM like the gateway: money leaves only through the gateway, whose fix is an upgrade sent by Polkadot governance over the same BEEFY votes (last used 2026-11-09) plus post-quantum validator keys (several parties).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: reviewed for #1273: the governance upgrade path and its last use backed by checks; MEDIUM kept.
