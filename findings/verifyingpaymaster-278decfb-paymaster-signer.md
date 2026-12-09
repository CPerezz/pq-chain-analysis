---
id: verifyingpaymaster-278decfb-paymaster-signer
format: 2
title: A paymaster with one fixed ECDSA sponsor key a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: One immutable ECDSA key authorizes spending the deposit; only a new deployment fixes it, so MEDIUM.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-08
block: 26588900
contract:
  address: "0x278decfbf2992e5e492186d97f26b9ffca29436f"
  name: "VerifyingPaymaster"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x278decfbf2992e5e492186d97f26b9ffca29436f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xecbc06bd5e6ecebed60196e469b7559ffc584479"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a paymaster that verifies sponsorship with a post-quantum scheme, and fund it instead of this one.
evidence_level: source
checks:
- id: recover
  source: '0x278decfbf2992e5e492186d97f26b9ffca29436f'
  file: 'src/VerifyingPaymaster.sol'
  line: 93
  has: 'if (verifyingSigner != ECDSA.recover(hash, signature)) {'
  says: 'sponsorship is valid only if ECDSA recovers verifyingSigner'
  for:
  - what
  - evidence-1
- id: immutable
  source: '0x278decfbf2992e5e492186d97f26b9ffca29436f'
  file: 'src/VerifyingPaymaster.sol'
  line: 25
  has: 'address public immutable verifyingSigner;'
  says: 'the signer is fixed at deployment'
  for:
  - evidence-2
  - justification
  - action
- id: signer
  call: '0x278decfbf2992e5e492186d97f26b9ffca29436f'
  fn: 'verifyingSigner()(address)'
  is: '0xEcbC06bD5E6EceBed60196E469b7559fFC584479'
  says: 'the one key whose signature spends the deposit'
  for:
  - what
  - notes
- id: signer-exposed
  nonce: '0xecbc06bd5e6ecebed60196e469b7559ffc584479'
  is: 7
  says: 'the fixed signer has sent transactions, exposing its public key'
  for: [what, justification, notes]
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x278decfbf2992e5e492186d97f26b9ffca29436f'
  is: '0'
  says: 'the paymaster''s deposit at EntryPoint v0.7, which pays the gas of the operations it sponsors'
  for:
  - what
  - justification
  - evidence-3
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b947-72e8-b301-3725f781c131, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Immutable verifyingSigner gates sponsorship through ECDSA.recover; pinned checks show its exposed key and zero deposit, and entryPoint() confirms the cited EntryPoint."
  claims: "d5cff7684132789a1d5648ec67b335bde44180ec48cbbd22d07e556fe61b34b0"
related: []
---

## What happens

This ERC-4337 paymaster pays gas for a user operation when its paymaster data carries an ECDSA signature by one signer fixed at deployment. A quantum attacker who derives that key signs sponsorships for its own operations and spends whatever deposit the paymaster has.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x278decfbf2992e5e492186d97f26b9ffca29436f#code) fails the operation unless ECDSA recovers verifyingSigner.
- [verifyingSigner](https://etherscan.io/address/0x278decfbf2992e5e492186d97f26b9ffca29436f#code) is immutable, so no function replaces it.
- The paymaster's [deposit at EntryPoint v0.7](https://etherscan.io/address/0x0000000071727de22e5e9d8baf0edac6f37da032#readContract) is 0.0000 ETH at the block, what a forged sponsorship can spend.

## Reviewer notes

### Mechanism

The eth-infinitism VerifyingPaymaster sample. _validatePaymasterUserOp (line 75) hashes the operation and compares verifyingSigner with ECDSA.recover (line 93); on a match EntryPoint v0.7 charges the gas to the deposit. verifyingSigner is immutable (line 25) and is 0xEcbC06bD5E6EceBed60196E469b7559fFC584479 at the block. Nothing here asks an ERC-1271 contract or a post-quantum signer.

### Checks

- Found among the paymasters named in UserOperationEvent logs of EntryPoint v0.6, v0.7 and v0.8 (XATU, blocks 17,000,000 to 26,589,000), ranked by sponsored operations; none had a card, entry or row on main.
- Value: value.usd counts what the address holds; the deposit it can lose sits in the EntryPoint (check `deposit`).
- eth_getCode at block 26,588,900: 4,422 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,588,900: 0xecbc06bd5e6ecebed60196e469b7559ffc584479
- Sourcify/Blockscout for 0x278decfbf2992e5e492186d97f26b9ffca29436f: verified, name VerifyingPaymaster
- value at block 26,588,900: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588900.
