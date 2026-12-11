---
id: oraclev1-895a57ed-oracle-report-quorum
format: 2
title: LsETH's reward report lands on three forgeable oracle keys
status: candidate
severity: MEDIUM
justification: A forged quorum re-prices all LsETH; the oracle is upgradeable and its member list is set by an admin Safe.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-11
block: 26604000
contract:
  address: "0x895a57ed71025d51fe4080530a3489d92e230683"
  name: "OracleV1"
  project: liquid-collective
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2a0cd2854d1f20b93487f438012d7045e398880d#code
  proxy_of: "0x2a0cd2854d1f20b93487f438012d7045e398880d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1fea87dbc20f8c4846ac7d69f48d379da8be91f2"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the oracle members to post-quantum accounts and have the admin Safe plan a report path that checks them.
evidence_level: source
checks:
- id: member-check
  source: '0x2a0cd2854d1f20b93487f438012d7045e398880d'
  file: contracts/src/Oracle.1.sol
  line: 167
  has: 'int256 memberIndex = OracleMembers.indexOf(msg.sender);'
  says: a report is counted against the caller's entry in the member list, not against a signature
  for:
  - evidence-1
  - what
- id: quorum-push
  source: '0x2a0cd2854d1f20b93487f438012d7045e398880d'
  file: contracts/src/Oracle.1.sol
  line: 213
  has: 'river.setConsensusLayerData(_report);'
  says: at quorum the report lands on River and re-prices LsETH
  for:
  - evidence-2
  - what
  - action
- id: quorum-slot
  storage: '0x895a57ed71025d51fe4080530a3489d92e230683'
  slot: '0xffa4a5d927096d2bbb9d71111d7c9929ecbdcbe9bffc8d35f55b642e81698eba'
  is: 3
  says: the report quorum is three members
  for:
  - what
  - justification
- id: members-count
  storage: '0x895a57ed71025d51fe4080530a3489d92e230683'
  slot: '0xc4aba040293e5848600dd7b64a390db880c4a70937c23383e6c5b6619689863a'
  is: 5
  says: the oracle member list holds five addresses
  for:
  - what
- id: admin-slot
  storage: '0x895a57ed71025d51fe4080530a3489d92e230683'
  slot: '0xb5b37715a3e346e996104f0086703f19825def429233930fd9399c38e05fb112'
  is: '0x0000000000000000000000009842a4ef1968b7fcb0eb970d6b9840cd061f2ab7'
  says: a Safe holds the oracle's admin, which sets members and the quorum
  for:
  - justification
- id: river-guard
  source: '0x0056f9ed62daa4dc3f972340c92326accddd1a9d'
  file: contracts/src/components/OracleManager.1.sol
  line: 261
  has: 'if (msg.sender != OracleAddress.get()) {'
  says: only the oracle may push a consensus report into River
  for:
  - what
- id: project
  source: '0x2a0cd2854d1f20b93487f438012d7045e398880d'
  file: contracts/src/Oracle.1.sol
  line: 19
  has: '/// @author Alluvial Finance Inc.'
  says: the verified source names the team behind Liquid Collective
  for:
  - project
- id: member-nonce
  nonce: '0xf2edd51c56cd43fbc9244c78f226b69da6f50a6b'
  is: 607
  says: an oracle member has sent hundreds of transactions on chain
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

Liquid Collective's oracle members report the validators' balances; three identical reports push the report to River,
which re-prices every LsETH holder. A quantum computer recovers members' keys, forges the quorum and re-prices LsETH,
so redemptions pay more than the validators back.

## Evidence

- [OracleV1.reportConsensusLayerData](https://etherscan.io/address/0x2a0cd2854d1f20b93487f438012d7045e398880d#code)
  counts each report against the caller's entry in its member list, and at quorum pushes the report into River.
- [River.setConsensusLayerData](https://etherscan.io/address/0x0056f9ed62daa4dc3f972340c92326accddd1a9d#code) takes a
  report only from the oracle and updates the consensus balance that sets LsETH's conversion rate.

## Reviewer notes

### Mechanism

A member calls reportConsensusLayerData (contracts/src/Oracle.1.sol, line 165). The caller must be in the member
list (OracleMembers.indexOf(msg.sender), line 167), the epoch must be current and not already reported. The report's
checksum is voted per variant, and when variantVotes + 1 reaches the stored quorum (line 207) the oracle clears the
frame and calls river.setConsensusLayerData(_report) (line 213). River (contracts/src/components/
OracleManager.1.sol, line 259) takes the report only from the stored OracleAddress (line 261), checks the epoch and
monotonic exited/skimmed balances, pulls exited funds to the redeem path and stores the report; the new total
underlying balance is bounded per report by ReportBounds' max increase (line 341). That stored consensus balance is
what sets LsETH's conversion rate, so a forged report re-prices the whole token, and redemptions and deposits settle
at it.

The quorum and member list live in the proxy's storage at fixed slots: quorum 3 (keccak("river.state.quorum") - 1),
five members (the length of the array at keccak("river.state.oracleMembers") - 1), and the admin slot
(keccak("river.state.administratorAddress") - 1) holds the Safe 0x9842a4ef, which alone can addMember, removeMember
and setQuorum (lines 118, 130, 156, onlyAdmin). The proxy is a TUP whose admin slot holds 0x1fea87db, the ProxyAdmin
that upgrades the implementation. A quantum computer recovers three of the five member keys from their public keys
and re-prices LsETH in one report; the members can each move their own account to post-quantum authorization, and
the Safe can re-cut the committee.

### Checks

- The quorum, member count and admin read from the proxy's fixed storage slots at the block (see checks).
- Only the oracle address may push a report into River, so the oracle is the root of the token's price.
- The member nonce shows the committee acts from plain keys on chain.
- Ruled out: the epoch checks and per-report balance bounds slow a forgery but the frames repeat.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26604000.
