---
id: ransomware-17bde857-key-reward
format: 2
title: A key-ransom escrow pays whoever reveals the key behind a public key it stores
status: candidate
severity: HIGH
justification: A quantum computer derives the key from the deposited public key and takes the deposit; nobody can change the code.
category: quantum-exposure
pattern: PQ-36
study:
as_of: 2026-12-08
block: 26588900
contract:
  address: "0x17bde857ee3b61613b3f231efcbb71f291fe76db"
  name: "Ransomware"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x17bde857ee3b61613b3f231efcbb71f291fe76db#code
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
action: Make no new deposits here; the contract cannot be changed and pays any revealer of the key.
evidence_level: source
checks:
- id: deposit-pubkey
  source: '0x17bde857ee3b61613b3f231efcbb71f291fe76db'
  file: Ransomware.sol
  line: 44
  has: 'function depositFunds(uint256 x, uint256 y) external payable {'
  says: a deposit names the public key, both coordinates, in its calldata
  for:
  - what
  - evidence-1
- id: reveal-mul
  source: '0x17bde857ee3b61613b3f231efcbb71f291fe76db'
  file: Ransomware.sol
  line: 158
  has: 'address addr = ecrecover(0, 27, bytes32(G), bytes32(mulmod(G, privateKey, N)));'
  says: the reveal turns the private key into its address with ecrecover used as multiplication by the generator
  for:
  - what
  - evidence-1
  - notes
- id: reveal-window
  source: '0x17bde857ee3b61613b3f231efcbb71f291fe76db'
  file: Ransomware.sol
  line: 177
  has: 'block.timestamp < deposit.timestamp + SAFE_PERIOD,'
  says: the key can be revealed for a deposit until shortly before its lock ends
  for:
  - what
  - notes
- id: reveal-pays
  source: '0x17bde857ee3b61613b3f231efcbb71f291fe76db'
  file: Ransomware.sol
  line: 184
  has: '(bool sent,) = msg.sender.call{value: value}("");'
  says: the reveal pays the deposits to the caller who revealed the key
  for:
  - what
  - evidence-2
  - justification
- id: lock
  source: '0x17bde857ee3b61613b3f231efcbb71f291fe76db'
  file: Ransomware.sol
  line: 11
  has: 'uint256 public constant LOCK_PERIOD = 1 days;'
  says: a depositor can take its deposit back only after one day
  for:
  - notes
- id: no-proxy
  storage: '0x17bde857ee3b61613b3f231efcbb71f291fe76db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x17bde857ee3b61613b3f231efcbb71f291fe76db'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
  - action
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This escrow locks a deposit to a secp256k1 public key given with it, and pays the deposit to whoever reveals the matching private key within about a day. A quantum computer can derive that key from the public key and collect the deposit instead of the key's holder.

## Evidence

- [depositFunds](https://etherscan.io/address/0x17bde857ee3b61613b3f231efcbb71f291fe76db#code) takes the public key's coordinates, and revealPrivateKey checks a revealed key against them with ecrecover.
- [revealPrivateKey](https://etherscan.io/address/0x17bde857ee3b61613b3f231efcbb71f291fe76db#code) sends the deposits to the caller who revealed the key.

## Reviewer notes

### Mechanism

depositFunds (line 44) takes a public key (x, y), checks it is on the curve and files the deposit under the key's address. revealPrivateKey (line 152) turns the revealed scalar into an address with ecrecover(0, 27, G, G·k mod n) (line 158), finds the deposits filed under that address, requires a hash committed one block earlier by the same caller, and pays the listed deposits to the caller (line 184) while they are inside the reveal window (line 177). The depositor gets a deposit back only after LOCK_PERIOD, one day (line 11). The public key is in the deposit's calldata, so a quantum computer derives the private key during the window, commits, reveals and is paid.

### Checks

- Header facts at block 26,588,900: no proxy slot, no upgrade selector, no owner or admin answer.
- Ruled out: an atomic-swap style release gated to a named claimer. Any caller with a matching commit is paid.
- Activity: no transaction has called it since deployment at block 20,149,728 (XATU transactions); it holds no ETH at the block.

### Questions

- Severity: HIGH rests on reading the depositors' funds as users' own funds in a contract that cannot change. Could an owner read it as pooled funds and rate CRITICAL? It holds nothing today.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588900.
