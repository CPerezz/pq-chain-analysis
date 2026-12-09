---
id: ransomware-17bde857-key-reward
format: 2
title: A key-ransom escrow pays whoever reveals the key behind a public key it stores
status: confirmed
severity: HIGH
justification: "A quantum computer derives the key from the deposited public key and takes the deposit; nobody can change the code."
category: quantum-exposure
pattern: PQ-36
study:
as_of: 2026-12-09
block: 26588900
contract:
  address: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  name: "Ransomware"
  project:
  label:
  code: verified
  code_url: https://sourcify.dev/#/lookup/0x17bde857ee3b61613b3f231efcbb71f291fe76db
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Tell users not to deposit: the contract cannot be changed and pays whoever reveals the deposited key."
evidence_level: source
checks:
- id: deposit-pubkey
  source: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  file: Ransomware.sol
  line: 44
  has: "function depositFunds(uint256 x, uint256 y) external payable {"
  says: a deposit names the public key, both coordinates, in its calldata
  for: [what, evidence-1]
- id: deposit-address
  source: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  file: Ransomware.sol
  line: 50
  has: "address addr = address(uint160(uint256(keccak256(abi.encodePacked(x, y)))));"
  says: the deposit is filed under the address the public key's two coordinates hash to
  for: [what, evidence-1, notes]
- id: reveal-mul
  source: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  file: Ransomware.sol
  line: 158
  has: "address addr = ecrecover(0, 27, bytes32(G), bytes32(mulmod(G, privateKey, N)));"
  says: the reveal turns the private key into its address with ecrecover used as multiplication by the generator
  for: [what, evidence-2, notes]
- id: reveal-commit
  source: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  file: Ransomware.sol
  line: 164
  has: "require(commit.timestamp < block.timestamp,"
  says: the reveal needs a commit the same caller made in an earlier block
  for: [notes]
- id: reveal-window
  source: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  file: Ransomware.sol
  line: 177
  has: "block.timestamp < deposit.timestamp + SAFE_PERIOD,"
  says: the key can be revealed for a deposit until shortly before its lock ends
  for: [what, notes]
- id: reveal-pays
  source: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  file: Ransomware.sol
  line: 184
  has: "(bool sent,) = msg.sender.call{value: value}(\"\");"
  says: the reveal pays the deposits to the caller who revealed the key
  for: [what, evidence-2, justification]
- id: lock
  source: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  file: Ransomware.sol
  line: 11
  has: "uint256 public constant LOCK_PERIOD = 1 days;"
  says: a depositor can take its deposit back only after one day
  for: [notes]
- id: reveal-window-constant
  source: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  file: Ransomware.sol
  line: 13
  has: "uint256 public constant SAFE_PERIOD = LOCK_PERIOD - REVEAL_WINDOW;"
  says: the reveal window ends fifteen minutes before the depositor's own withdrawal opens
  for: [notes]
- id: code-size
  code: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  is: contract
  bytes: 5189
  says: the address runs 5,189 bytes of its own code, not a delegation
  for: [notes]
- id: no-proxy-impl
  storage: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [justification, notes]
- id: no-proxy-admin
  storage: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: the EIP-1967 admin slot is empty
  for: [justification, notes]
- id: no-proxy-beacon
  storage: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  slot: "0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50"
  is: 0
  says: the beacon slot is empty
  for: [justification, notes]
- id: no-owner
  selector: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  fn: "owner()"
  absent: true
  says: the code has no owner function
  for: [justification, notes]
- id: no-admin
  selector: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  fn: "admin()"
  absent: true
  says: the code has no admin function
  for: [justification, notes]
- id: no-upgrade
  selector: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  fn: "upgradeTo(address)"
  absent: true
  says: the code has no upgrade function
  for: [justification, action, notes]
- id: no-upgrade-and-call
  selector: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: the code has no upgrade-and-call function either
  for: [justification, notes]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover(0, 27, Gx, Gx*k) returns k*G, the point a deposit is filed under, and the reveal pays the caller; no owner, admin or upgrade exists to change it."
  claims: "81f38a133183f52b4a3347beea05a2db85ee84c24b7c4dbefcd36b15f45350f2"
related: []
---

## What happens

This escrow files a deposit under the address of a secp256k1 public key given with it, and pays the deposit to whoever
reveals the matching private key within about a day. A quantum computer can derive that key from the public key and
collect the deposit instead of the key's holder.

## Evidence

- [depositFunds](https://sourcify.dev/#/lookup/0x17bde857ee3b61613b3f231efcbb71f291fe76db), line 50: a deposit is filed under the address the public key's two coordinates hash to.
- [revealPrivateKey](https://sourcify.dev/#/lookup/0x17bde857ee3b61613b3f231efcbb71f291fe76db), line 158: ecrecover(0, 27, G, G·k) turns the revealed key into that address, and line 184 sends the deposits to the caller.

## Reviewer notes

### Mechanism

depositFunds (line 44) takes a public key (x, y), checks it is on the curve and files the deposit under
keccak256(x, y) cut to an address (line 50). revealPrivateKey (line 152) needs a hash of (msg.sender, privateKey)
committed in an earlier block (lines 163-169), derives addr = ecrecover(0, 27, G, G·k mod n) (line 158), and pays
the deposits filed under addr to the caller (line 184) while each listed deposit is younger than SAFE_PERIOD
(line 177). The identity is exact: with r = Gx, s = Gx·k, z = 0 and R = G, recovery returns r⁻¹·s·G = k·G, the point
whose coordinates the deposit was tagged with. The depositor's only way out is withdrawFunds, after LOCK_PERIOD, one
day (line 11), and only to the deposit's sender. The public key is in the deposit's calldata, so a quantum computer
derives the private key during the window, commits, reveals and is paid.

### Checks

- the code at block 26,588,900 is 5,189 bytes of contract code, not a delegation.
- at that block the EIP-1967 implementation and admin slots and the beacon slot are zero, and the runtime code has no
  owner(), admin(), upgradeTo or upgradeToAndCall selector.
- the reveal window is SAFE_PERIOD = LOCK_PERIOD − REVEAL_WINDOW: one day less fifteen minutes, 85,500 s, required at
  line 177, so a reveal is refused from fifteen minutes before the depositor's own withdrawal opens.
- value at the block: 0.00 ETH + 0 priced tokens = $0; Blockscout counts no transaction to or from the address apart
  from its creation at block 20,149,728.
- ruled out: a gate to a named claimer (any caller's commit is paid), an owner or pause, and a second way out for the
  depositor (withdrawFunds pays only the deposit's own sender, after the lock).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588900.
- 2026-12-09: confirmed for #674, at the block's own date (the card said 2026-12-08; block 26,588,900 is 2026-12-09).
  Rating kept at HIGH: deposits are filed per public key, so revealing one key takes the deposits tagged to that key
  and not a pool, and the card's own question about CRITICAL is answered no. Checks added for the code size, the
  admin and beacon slots, the owner, admin and upgradeToAndCall selectors, the address the deposit is filed under,
  the commit rule and SAFE_PERIOD; the open question is answered and removed, and the links moved to Sourcify.
