---
id: axelarservicegovernance-7acbae6c-governance-executor
format: 2
title: Axelar's service governance can upgrade its gateway on forgeable messages
status: candidate
severity: MEDIUM
justification: Forged operator signatures pass governance calls that upgrade the gateway and token service; the fix needs a vote.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x7acbae6cba67d78aaf69e47000884ae00f9b2525"
  name: "AxelarServiceGovernance"
  project: axelar
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7acbae6cba67d78aaf69e47000884ae00f9b2525#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move Axelar's operators and this contract's operator to post-quantum keys, and upgrade the gateway's auth module.
evidence_level: source
checks:
- id: gateway
  call: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  fn: gateway()(address)
  is: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  says: the contract trusts Axelar's Ethereum gateway 0x4f449524 to approve its messages
  for:
  - what
  - evidence-1
- id: validate
  source: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  file: contracts/executable/AxelarExecutable.sol
  line: 46
  has: if (!gateway().validateContractCall(commandId, sourceChain, sourceAddress, payloadHash))
  says: execute runs a message only when the gateway has approved it
  for:
  - what
  - evidence-1
- id: auth
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: authModule()(address)
  is: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  says: the gateway approves calls on batches checked by the auth module 0x3d3c73e9
  for:
  - what
  - evidence-1
- id: weighted
  source: '0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0'
  file: contracts/auth/AxelarAuthWeighted.sol
  line: 105
  has: address signer = ECDSA.recover(messageHash, signatures[i]);
  says: the auth module recovers each operator signature with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: source-check
  source: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  file: contracts/governance/InterchainGovernance.sol
  lines:
  - 58
  - 61
  has: ') revert NotGovernance();'
  says: the only other check is that the approved message names the Axelar governance chain and address
  for:
  - notes
- id: timelock
  call: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  fn: minimumTimeLockDelay()(uint256)
  is: 259200
  says: a scheduled proposal waits at least three days before anyone can execute it
  for:
  - notes
- id: approve
  source: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  file: contracts/governance/AxelarServiceGovernance.sol
  lines:
  - 131
  - 132
  has: operatorApprovals[proposalHash] = true;
  says: a governance message can also approve a proposal for the operator, with no delay
  for:
  - what
  - notes
- id: operator-exec
  source: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  file: contracts/governance/AxelarServiceGovernance.sol
  lines:
  - 79
  - 82
  has: if (!operatorApprovals[proposalHash]) revert NotApproved();
  says: the operator executes an approved proposal at once
  for:
  - notes
- id: operator
  call: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  fn: operator()(address)
  is: '0xc8a8399c3d1207f4e109673be7047604737c1d56'
  says: the operator is 0xc8a8399c
  for:
  - notes
- id: operator-eoa
  code: '0xc8a8399c3d1207f4e109673be7047604737c1d56'
  is: empty
  says: the operator is an account without code, so an ECDSA key acts for it
  for:
  - notes
  - action
- id: gov-of-gateway
  call: '0x4f4495243837681061c4743b74b3eedf548d56a5'
  fn: governance()(address)
  is: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  says: this contract is the gateway's governance, which alone can upgrade it
  for:
  - what
  - evidence-2
  - whose
- id: owner-of-its
  call: '0xb5fb4be02232b1bba4dc8f81dc24c26980de9e3c'
  fn: owner()(address)
  is: '0x7acbae6cba67d78aaf69e47000884ae00f9b2525'
  says: this contract owns the Interchain Token Service
  for:
  - what
  - evidence-3
- id: its-upgrade
  source: '0x1b13a9baf8d3116c56ccdf3aa9049ad532a9c03d'
  file: '@axelar-network/axelar-gmp-sdk-solidity/contracts/upgradable/Upgradable.sol'
  line: 48
  has: ') external override onlyOwner {'
  says: the token service's owner can upgrade it
  for:
  - evidence-3
  - justification
- id: deploy
  ref: https://github.com/axelarnetwork/axelar-contract-deployments/blob/aabb4cec92b6a6af9acc2908191f99dfd6930c97/axelar-chains-config/info/mainnet.json
  says: Axelar's own deployment file lists this address as AxelarServiceGovernance on Ethereum, with governance chain axelar
  for:
  - project
sources:
- who: "skylenet:T-01a260b2-1ae4-70b5-80bc-56e07cfd48bd"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related:
- axelargatewayproxymultisig-4f449524-operator-quorum
---

## What happens

Axelar's service governance runs calls the Axelar network sends through its Ethereum gateway, which approves them on ECDSA signatures from Axelar's operators. It can upgrade the gateway and the token service. Forged operator keys can pass a call that upgrades them and drains what they hold.

## Evidence

- [execute](https://etherscan.io/address/0x7acbae6cba67d78aaf69e47000884ae00f9b2525#code) runs a message only once the gateway approves it; the gateway's [auth module](https://etherscan.io/address/0x3d3c73e91b1b0c243f1437f2d8363b1d5b093bd0#code) checks ECDSA operator signatures.
- It is the governance of [Axelar's gateway](https://etherscan.io/address/0x4f4495243837681061c4743b74b3eedf548d56a5#code), which holds tokens locked for users and which only governance can upgrade.
- It owns the [Interchain Token Service](https://etherscan.io/address/0xb5fb4be02232b1bba4dc8f81dc24c26980de9e3c#code), whose owner can upgrade it.

## Reviewer notes

### Mechanism

execute(commandId, sourceChain, sourceAddress, payload) asks the gateway to validateContractCall (AxelarExecutable line 46); the gateway approved that call in a command batch whose ECDSA operator signatures reached the weighted threshold in the auth module 0x3d3c73e9. onlyGovernance then compares the source with the stored governance chain "axelar" and address (lines 58-61). A ScheduleTimeLockProposal command sets an ETA at least minimumTimeLockDelay (259,200 s) away, after which anyone calls executeProposal; an ApproveOperatorProposal command marks a proposal approved, and the operator 0xc8a8399c, an account without code, executes it at once (executeOperatorProposal, onlyOperator). Either way the call goes to any target with any calldata and value. The contract is immutable and has no admin. It administers the gateway (governance(), upgrade onlyGovernance) and the Interchain Token Service (owner(), upgrade onlyOwner), and through the service its token manager proxies, which take their code from it. A forger of the operator quorum can schedule an upgrade and execute it after three days, while the real network could send a cancel in that window; with the operator key also forged, an approved proposal runs at once.

### Checks


- eth_getCode at block 26,600,000: 6,248 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0x7acbae6cba67d78aaf69e47000884ae00f9b2525: verified, name AxelarServiceGovernance
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0

- The gateway already has a card (axelargatewayproxymultisig-4f449524-operator-quorum, $17.3M held at its block), and the auth module has its own; this card covers the governance executor that can upgrade them. The token service's lock-and-unlock token managers are release contracts of the bridge task.
- Rated MEDIUM by step 2: the fix is Axelar's operators moving to post-quantum keys and a governance upgrade of the gateway's auth module, which this contract then trusts (several parties). This contract cannot change; the gateway can name new governance.
- No card or review row on this address before (find.py: no hit).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
