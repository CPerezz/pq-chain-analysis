---
id: contract-ed1c9ced-signer-upgrade-only
format: 2
title: Account's signing key stops working if that key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Stops validating once the key's account takes real code; only an upgrade replaces the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xed1c9cedd5172101717c36e407965e20afbe603c'
  label: 'deployed by Pimlico: ERC-4337 Bundler 214'
  code: bytecode
  code_url: https://etherscan.io/address/0xed1c9cedd5172101717c36e407965e20afbe603c#code
  proxy_of: '0x2eff34eb555d45e7a855513ee6047151be4db150'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5ac63abeba52e2afd5e90805ed468d57a0a7fe89'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Upgrade the account to a new signing key (upgradeToAndCall, sent by the key) before that key's account takes
  real code.
evidence_level: executed
checks:
- id: ecrecover
  bytecode: '0x2eff34eb555d45e7a855513ee6047151be4db150'
  has: 60019060a0016020604051602081039080840390855afa
  says: the account staticcalls precompile 0x01 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x2eff34eb555d45e7a855513ee6047151be4db150'
  has: 6001549091506001600160a01b0390811690821603611149575f9150506104e2
  says: the recovered address is compared with storage slot 1; a match returns success
  for:
  - evidence-1
  - justification
  - what
- id: slot1
  storage: '0xed1c9cedd5172101717c36e407965e20afbe603c'
  slot: '0x1'
  is: '0x5ac63abeba52e2afd5e90805ed468d57a0a7fe89'
  says: slot 1, the key operations are checked against, holds 0x5ac6...fe89
  for:
  - action
  - what
- id: dispatch
  bytecode: '0x2eff34eb555d45e7a855513ee6047151be4db150'
  has: 60806040526004361061013f575f3560e01c806352d1902d116100b3578063bc197c811161006d578063bc197c81146103d7578063c399ec8814610405578063c4d66de814610419578063d087d28814610438578063f1fffdcb1461044c578063f23a6e611461046b575f80fd5b806352d1902d146102e057806370480275146102f45780638da5cb5b14610313578063ad3cb1cc14610349578063b0d691fe14610386578063b61d27f6146103b8575f80fd5b806331ae450b1161010457806331ae450b1461024757806334fcd5be1461026857806347e1da2a146102875780634a58db19146102a65780634d44560d146102ae5780634f1ef286146102cd575f80fd5b806301ffc9a71461014a578063150b7a021461017e5780631785f53c146101c257806319822f7c146101e357806324d7806c14610210575f80fd5b366101465700
  says: the account's whole function list; none sets the key except initialize, already run
  for:
  - justification
  - what
- id: init
  storage: '0xed1c9cedd5172101717c36e407965e20afbe603c'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x1'
  says: 'the initializer slot holds version 1 and not ''initializing'': initialize has already run and cannot run
    again'
  for:
  - what
- id: init-write
  bytecode: '0x2eff34eb555d45e7a855513ee6047151be4db150'
  has: 5f80546001600160a01b038089166001600160a01b03199283168117845560018054909316811790925560
  says: initialize writes slot 0 and slot 1 from its one argument
  for:
  - what
- id: upgrade-auth
  bytecode: '0x2eff34eb555d45e7a855513ee6047151be4db150'
  has: 6001546001600160a01b03163314806114655750333014
  says: an upgrade is allowed to the caller that equals slot 1, or to the account itself
  for:
  - action
  - justification
  - what
- id: upgrade-sel
  selector: '0x2eff34eb555d45e7a855513ee6047151be4db150'
  fn: upgradeToAndCall(address,bytes)
  says: the code has upgradeToAndCall
  for:
  - action
  - what
- id: impl
  storage: '0xed1c9cedd5172101717c36e407965e20afbe603c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x2eff34eb555d45e7a855513ee6047151be4db150'
  says: the account runs the code at 0x2eff...4db150
  for:
  - what
- id: op
  tx: '0x86573824b7bc64b0caaee3d65fe6fd74958e60b846cd7e777778da140c56788f'
  to: '0x0000000071727De22E5E9d8BAf0edAc6f37da032'
  ok: true
  says: a bundle with one operation for this account went through the entry point and succeeded
  for:
  - evidence-2
  - what
- id: today
  replay: '0x86573824b7bc64b0caaee3d65fe6fd74958e60b846cd7e777778da140c56788f'
  run: eip8151
  ok: true
  says: under EIP-8151 with the key as it is, the operation passes
  for:
  - evidence-2
  - what
- id: real-code
  replay: '0x86573824b7bc64b0caaee3d65fe6fd74958e60b846cd7e777778da140c56788f'
  run: eip8151_signer_code
  ok: false
  says: with real code at the key, the operation reverts
  for:
  - evidence-2
  - what
- id: delegated
  replay: '0x86573824b7bc64b0caaee3d65fe6fd74958e60b846cd7e777778da140c56788f'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the key, the operation passes
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xed1c9cedd5172101717c36e407965e20afbe603c'
  is: 0
  says: the account holds no ETH
  for:
  - what
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0xed1c9cedd5172101717c36e407965e20afbe603c'
  is: 0
  says: the account has no deposit at the entry point
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ed1c9ced, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: 'agree: what-1 minor: the code also accepts admin-mapping signers for a restricted selector set, but getAdmins()
    is empty at the block, so the sentence holds'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Account''s signing key stops working if that key''s account takes real code. This ERC-4337 account
    accepts an operation when its signature recovers to the one stored key. Only an upgrade can replace that key.
    If the key''s own account takes real code, its operations stop validating; an EIP-7702 delegation keeps working.
    It holds no ETH. Upgrade the account to a new signing key (upgradeToAndCall, sent by the key) before that key''s
    account takes INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This ERC-4337 account accepts an operation when its signature recovers to the one stored key. Only an upgrade can replace that key. If the key's own account takes real code, its operations stop validating; an EIP-7702 delegation keeps working. It holds no ETH.

## Evidence

- [The account's code](https://etherscan.io/address/0x2eff34eb555d45e7a855513ee6047151be4db150#code) recovers the signer and compares it with the stored key (bytecode page).
- [A real operation](https://etherscan.io/tx/0x86573824b7bc64b0caaee3d65fe6fd74958e60b846cd7e777778da140c56788f) passed; replayed with real code at the key it reverts, with a delegation it passes.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy (implementation 0x2eff...4db150, unverified). validateUserOp (selector 0x19822f7c) accepts only the entry point as caller, hashes the operation with the Ethereum signed-message prefix, calls ecrecover (precompile 0x01) with all gas and compares the result with storage slot 1 (bytecode offset 0x1128): equal returns success. Otherwise it looks the recovered address up in a mapping of extra keys (slot 2, set through addAdmin); those keys pass only execute/executeBatch calls whose target is not the account itself (offsets 0x15ae-0x1770), so they cannot replace the key. Slot 0 (owner) and slot 1 are written only by initialize(address) (offset 0xf19), already run (initializer version 1 at the proxy); the function list at the start of the code has no setter for either. upgradeToAndCall is authorised for caller == slot 1 or the account itself (0x144e); the account itself is reachable through execute by the entry point (after a valid signature) or by slot 0. At the block slot 0 and slot 1 both hold 0x5ac6...fe89, getAdmins() is empty, the account has no ETH and no entry point deposit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the only STATICCALLs are the entry point's balanceOf, the UUPS check in upgrade and the ecrecover call; the recovered address is only compared (offset 0x1128), never asked.
- Ruled out: a function that replaces the key: none in the function list (dispatch check); initialize is spent (init check).
- Ruled out: a direct path: the key's address is also the account's owner (slot 0), so it can call execute or upgradeToAndCall as the sender. A key account whose real code makes such calls keeps that control; one that cannot loses every signed operation. The key has no code and nonce 0 at the block, so it has never sent a transaction.
- Ruled out: a breakage with nobody migrating: replays today and under EIP-8151 with the key as it is both pass (297,141 against 290,941 gas); the real-code run reverts and the delegated run passes. The same transaction's paymaster does not accept this key (signers(key) is false), so the revert is this account's own check.
- Ruled out: who holds the key: not shown on chain (never sent a transaction); the label comes from the explorer and names the deployer, not the key holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
