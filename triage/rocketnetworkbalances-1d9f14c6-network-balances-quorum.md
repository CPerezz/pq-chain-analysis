---
id: rocketnetworkbalances-1d9f14c6-network-balances-quorum
format: 2
title: rETH's backing report lands on five forgeable oDAO keys
status: candidate
severity: MEDIUM
justification: A forged quorum sets the rETH rate; the oDAO can replace the contract through its upgrade path, which is the fix.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-11
block: 26604000
contract:
  address: "0x1d9f14c6bfd8358b589964bad8665add248e9473"
  name: "RocketNetworkBalances"
  project: rocket-pool
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1d9f14c6bfd8358b589964bad8665add248e9473#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x9290aa076a2f1418a4e414e3d83ae03ca8e1ad10"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the oDAO report path to post-quantum keys, and rotate the trusted nodes' accounts meanwhile.
evidence_level: source
checks:
- id: submitter
  source: '0x1d9f14c6bfd8358b589964bad8665add248e9473'
  file: contracts/contract/network/RocketNetworkBalances.sol
  line: 109
  has: 'onlyLatestContract("rocketNetworkBalances", address(this)) onlyTrustedNode(msg.sender)'
  says: only a trusted node may submit network balances
  for:
  - evidence-1
  - what
- id: consensus
  source: '0x1d9f14c6bfd8358b589964bad8665add248e9473'
  file: contracts/contract/network/RocketNetworkBalances.sol
  line: 137
  has: 'if (calcBase * submissionCount / rocketDAONodeTrusted.getMemberCount() >= rocketDAOProtocolSettingsNetwork.getNodeConsensusThreshold()) {'
  says: the report lands when trusted-node submissions reach the consensus threshold
  for:
  - evidence-2
  - what
- id: member-count
  call: '0xb8e783882b11ff4f6cef3c501ea0f4b960152cc9'
  fn: getMemberCount()(uint256)
  is: '9'
  says: the oDAO has nine members
  for:
  - what
- id: threshold
  call: '0x67fd03a5095197d1ad1f932bc55e022c420b1153'
  fn: getNodeConsensusThreshold()(uint256)
  is: '510000000000000000'
  says: consensus needs 51% of the oDAO, five members today
  for:
  - what
  - justification
- id: enabled
  call: '0x67fd03a5095197d1ad1f932bc55e022c420b1153'
  fn: getSubmitBalancesEnabled()(bool)
  is: 'true'
  says: submitting balances is enabled, so the path is open
  for:
  - what
- id: live
  call: '0x1d9f14c6bfd8358b589964bad8665add248e9473'
  fn: getBalancesBlock()(uint256)
  is: '26597862'
  says: the balances were last updated shortly before the block, so the report path is in use
  for:
  - what
- id: reth-rate
  source: '0xae78736cd615f374d3085123a210448e74fc6393'
  file: /contracts/contract/token/RocketTokenRETH.sol
  line: 68
  has: 'uint256 totalEthBalance = rocketNetworkBalances.getTotalETHBalance();'
  says: rETH's exchange rate reads this contract's reported balances
  for:
  - what
  - action
- id: upgrade-path
  source: '0x9290aa076a2f1418a4e414e3d83ae03ca8e1ad10'
  file: contracts/contract/dao/node/RocketDAONodeTrustedUpgrade.sol
  line: 162
  has: 'setAddress(keccak256(abi.encodePacked("contract.address", _name)), _contractAddress);'
  says: the oDAO's upgrade contract, on a passing trusted-node proposal, swaps a network contract's address in storage
  for:
  - upgradeable
  - admin
  - justification
- id: project
  source: '0x1d9f14c6bfd8358b589964bad8665add248e9473'
  file: contracts/contract/network/RocketNetworkBalances.sol
  line: 23
  has: '*  Authored by the Rocket Pool Core Team'
  says: the verified source names the team
  for:
  - project
- id: member-nonce
  nonce: '0xd7f94c53691afb5a616c6af96e7075c1ffa1d8ee'
  is: 3860
  says: an oDAO member has sent thousands of transactions on chain
  for:
  - what
sources:
- who: "skylenet:T-01a263ab-e7a5-7169-8360-edd83918a4bf"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Rocket Pool's oDAO reports the network's total ETH and rETH supply; when five of nine trusted nodes agree, the
report lands and sets rETH's exchange rate. A quantum computer recovers members' keys, forges the quorum and reports
inflated balances, so burning rETH pays out more than the network holds.

## Evidence

- [RocketNetworkBalances.submitBalances](https://etherscan.io/address/0x1d9f14c6bfd8358b589964bad8665add248e9473#code)
  counts each submission against the caller's trusted-node membership and lands the report at the consensus threshold.
- [RocketTokenRETH.getEthValue](https://etherscan.io/address/0xae78736cd615f374d3085123a210448e74fc6393#code) prices
  rETH from the reported total ETH and supply.

## Reviewer notes

### Mechanism

A trusted node calls submitBalances (contracts/contract/network/RocketNetworkBalances.sol, line 109), gated by
onlyLatestContract and onlyTrustedNode, while getSubmitBalancesEnabled() is true. The submission is stored per node
per report variant, and when the share of submissions reaches the 51% consensus threshold (line 137,
getNodeConsensusThreshold = 51%) _updateBalances stores the totals (line 138). RocketTokenRETH reads those totals for
its exchange rate (getEthValue and getRethValue), so rETH minting, burning and withdrawals settle at the reported
numbers; RocketNetworkPrices follows the same pattern for the RPL price. getBalancesBlock at the pin is 26,597,862,
about 6,100 blocks before it, so the path is in use.

No signature is verified: a submission is a call from a trusted node's plain key. A quantum computer recovers five
of the nine oDAO keys from their public keys and reports any totals. Burning rETH against an inflated total drains
the token contract's balance and the deposit pool's excess; the oDAO can also penalize minipools and change prices
with the same keys. The contract is not a proxy: the oDAO replaces its address in RocketStorage through
RocketDAONodeTrustedUpgrade (line 162), reached by a passing trusted-node proposal, so the oDAO itself can swap in a
post-quantum report path — the same quorum it must protect.

### Checks

- The oDAO count, the 51% threshold, the enabled flag and the last update block read from the chain at the pin (see
  checks).
- The upgrade path is a verified source line in the oDAO's upgrade contract, which also backs the admin field.
- The member nonce shows the oDAO acts from plain keys on chain.
- Ruled out: submissions are per-block and per-variant, and the totals' only bound is stakingEth <= totalEth, so a
  forged report's limits are the oDAO's own settings.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26604000.
