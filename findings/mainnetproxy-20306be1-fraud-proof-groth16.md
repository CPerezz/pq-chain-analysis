---
id: mainnetproxy-20306be1-fraud-proof-groth16
format: 2
title: "ZeroPool rollup's fraud proofs rest on Groth16 proofs a quantum computer forges"
status: confirmed
severity: MEDIUM
justification: "A forged proof stops the rollup and rolls it back, locking later withdrawals; the admin can hard-fork it."
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x20306be1fbb05064956514aa687f6ab1bee54e7d"
  name: "MainnetProxy"
  project: zeropool
  label:
  code: verified
  code_url: https://etherscan.io/address/0x20306be1fbb05064956514aa687f6ab1bee54e7d#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xf0ff9f63037a7f210b23db7a22957c69654b5ffb"
value:
  usd: 1325
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Have the admin hard-fork this rollup to fraud proofs that do not rest on Groth16, or let users withdraw first."
evidence_level: source
checks:
- id: tree-challenge
  source: "0x7fbdd39b5ad7bbfe014135b8ba64e0f1e4eea040"
  file: "Zeropool.sol"
  line: 754
  has: "require(groth16verify(get_tree_update_vk(), cur.item.ctx.proof, inputs));"
  says: "a tree-update challenge needs a valid Groth16 proof"
  for: [what, evidence-1]
- id: stop
  source: "0x7fbdd39b5ad7bbfe014135b8ba64e0f1e4eea040"
  file: "Zeropool.sol"
  lines: [706, 708]
  has: "set_alive(false); if (get_rollup_tx_num() > lastvalid) set_rollup_tx_num(lastvalid);"
  says: "a successful challenge stops the rollup and cuts it back"
  for: [what, evidence-1, justification]
- id: tx-challenge
  source: "0x7fbdd39b5ad7bbfe014135b8ba64e0f1e4eea040"
  file: "Zeropool.sol"
  line: 730
  has: "!groth16verify(get_tx_vk(), cur.item.ctx.proof, inputs) ||"
  says: "a transaction challenge succeeds only if the transaction's proof fails"
  for: [what, evidence-1]
- id: pairing
  source: "0x7fbdd39b5ad7bbfe014135b8ba64e0f1e4eea040"
  file: "Zeropool.sol"
  line: 164
  has: "success := staticcall(sub(gas(), 2000), 8, add(p_input, 0x20), 768, out, 0x20)"
  says: "the proof check ends in the BN254 pairing precompile 0x08"
  for: [what, evidence-1]
- id: withdraw
  source: "0x7fbdd39b5ad7bbfe014135b8ba64e0f1e4eea040"
  file: "Zeropool.sol"
  lines: [636, 637]
  has: "uint256 state = get_withdraw_state(withdraw_hash); require(state < get_rollup_tx_num() && state != 0);"
  says: "a withdrawal pays only if it lies before the rollup's tip"
  for: [what, justification]
- id: impl
  call: "0x20306be1fbb05064956514aa687f6ab1bee54e7d"
  fn: "implementation()(address)"
  is: "0x7fbdd39b5ad7bbfe014135b8ba64e0f1e4eea040"
  says: "the proxy runs this implementation"
  for: [evidence-2]
- id: hardfork
  source: "0x20306be1fbb05064956514aa687f6ab1bee54e7d"
  file: "MainnetProxy.sol"
  line: 143
  has: "function hardfork(address new_impl, bytes calldata init_call) external onlyAdmin returns(bool) {"
  says: "the admin can replace the implementation"
  for: [evidence-2, justification, action]
- id: admin
  call: "0x20306be1fbb05064956514aa687f6ab1bee54e7d"
  fn: "admin()(address)"
  is: "0xf0ff9f63037a7f210b23db7a22957c69654b5ffb"
  says: "the proxy's admin, who can hard-fork it"
  for: [justification, action]
- id: team
  source: "0x20306be1fbb05064956514aa687f6ab1bee54e7d"
  file: "MainnetProxy.sol"
  line: 98
  has: "// zeropool.proxy.admin"
  says: "the source names ZeroPool"
  for: [notes, project]
- id: alive
  call: "0x20306be1fbb05064956514aa687f6ab1bee54e7d"
  fn: "alive()(bool)"
  is: true
  says: "the rollup is still alive"
  for: [notes]
- id: admin-nonce
  nonce: "0xf0ff9f63037a7f210b23db7a22957c69654b5ffb"
  is: 16
  says: "the admin has sent transactions, and is not a dead or zero key"
  for: [justification, action]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257f1, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Zeropool.sol 730/754 gate both challenges on BN254 Groth16 (0x08, line 164); stopRollup (706-709) cuts the tip that withdraw needs (637); admin hardfork (proxy 143) is live"
  claims: "045691a03468a0e47e4581212d059b420589a1aa1809fc9e6a45ad40e8a845ae"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: `project: zeropool` is now backed by the existing `team` source check (line 98: \"// zeropool.proxy.admin\"), which re-runs ok at the block."
  claims: "874a0f30e671af02aa438aa8b463a3543a27868cd44d6f75ae6314209978a16e"
related: []
---

## What happens

This ZeroPool optimistic rollup lets anyone challenge a published block with Groth16 proofs over BN254. A proof of a correct tree update stops and rolls back the rollup; a valid transaction proof blocks a challenge. With the setup's trapdoor a quantum computer forges either one.

## Evidence

- In the [verified source](https://etherscan.io/address/0x7fbdd39b5ad7bbfe014135b8ba64e0f1e4eea040#code), challengeUTXOTreeUpdate stops the rollup on a Groth16 proof (pairing precompile 0x08), and challengeTx succeeds only when the proof fails.
- The [proxy](https://etherscan.io/address/0x20306be1fbb05064956514aa687f6ab1bee54e7d#code) runs that implementation, holds deposited ETH, and lets its admin hard-fork it.

## Reviewer notes

### Mechanism

Blocks are published by the relayer only (publishBlock 645-650) without proofs; anyone may challenge. challengeUTXOTreeUpdate (740-760) requires a valid tree-update proof that the block's new root is wrong (754), then stopRollup (706-709) sets alive to false and cuts rollup_tx_num back to the challenged block, so withdrawals recorded after it no longer pay (634-643). challengeTx (713-738) succeeds only if a transaction's proof fails (730). With the trapdoor, anyone proves a false tree update against any honest block, stopping the rollup and voiding later withdrawals; the relayer could also publish invalid transactions whose forged proofs no challenge refutes. Verifying keys are constants in the implementation (784-853). The admin 0xf0ff9f63 can hardfork to a new implementation (MainnetProxy 143): MEDIUM.

### Checks

- eth_getCode at block 26,588,000: 1,443 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- admin() at block 26,588,000: 0xf0ff9f63037a7f210b23db7a22957c69654b5ffb
- Sourcify/Blockscout for 0x20306be1fbb05064956514aa687f6ab1bee54e7d: verified, name MainnetProxy
- value at block 26,588,000: 0.92 ETH + 1 priced token = $1,325
- Implementation from the proxy at block 26,588,000; source lines from the verified proxy and implementation.

### History

- 2026-12-09: team name checked for #926: `project` is now backed by the source check quoted above.
- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #419.
- 2026-12-09: checked for #681 by CPerezz:01a257f1; closed the open question: alive() is still true and the admin
  0xf0ff9f63 has sent transactions (nonce 16, no code), so is presumed live under the admin-liveness rule; rating
  MEDIUM unchanged.
