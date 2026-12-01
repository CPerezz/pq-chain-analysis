# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
PrimaBlock pool: its operator key is set once by the factory

Contract: unnamed 0xd4001a2bee20bcad4775d47499a3fc3516e93a08
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2,637, the operator's own (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xd4001a2bee20bcad4775d47499a3fc3516e93a08#code)

Why this severity: Breaks only if key 0xaa0afc85 takes real code; only the factory sets it, at creation.

What happens: This PrimaBlock pool (state 2) holds 1.46 ETH; signed transfers and an admin call need key 0xaa0afc85, set only by the factory. If that key takes real code its signed steps stop (an EIP-7702 delegation keeps working); it still moves the recorded ETH directly; payouts need no signature.

What the team can do: Holder of 0xaa0afc85: sign any needed pool transfers or admin calls before moving that account to real code.

Evidence:
- [Pool](https://etherscan.io/address/0xd4001a2bee20bcad4775d47499a3fc3516e93a08#code): stores key 0xaa0afc85 in slot 0x14; only the key runs 0x12d7e533 directly.
- [Deposit](https://etherscan.io/tx/0x3218fb6bc1f4d863e277a5201c2f486c62feaf39fbded3789c5e2ca5ee921c96): an investor paid in with a key-signed call.

# Sentences of What happens

- what-1: This PrimaBlock pool (state 2) holds 1.46 ETH; signed transfers and an admin call need key 0xaa0afc85, set only by the factory.  (checks: state, eth, signer, factory, tsig)
- what-2: If that key takes real code its signed steps stop (an EIP-7702 delegation keeps working); it still moves the recorded ETH directly; payouts need no signature.  (checks: owed, fees-key, fees-other, pay)

# Other parts and their checks

- evidence-1: checks signer, fees-key, fees-other
- evidence-2: checks deposit
- justification: checks signer, factory, factorycode, signereoa
- action: checks signer, signernonce
- whose (operator): checks eth, owed, fees-key
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] signer: the pool stores the operator key that its signed functions compare with
    {"storage": "0xd4001a2bee20bcad4775d47499a3fc3516e93a08", "slot": "0x14", "is": "0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777"}
    found: 0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777
- [ok] signereoa: the operator key is a plain key account
    {"code": "0xaa0afc85bc509270345bb579e6b3f4dffe4d8777", "is": "empty"}
    found: empty, 0 bytes
- [ok] signernonce: the operator key has sent transactions
    {"nonce": "0xaa0afc85bc509270345bb579e6b3f4dffe4d8777", "min": 223}
    found: 223
- [ok] factory: the only caller allowed to replace the signer is the factory
    {"storage": "0xd4001a2bee20bcad4775d47499a3fc3516e93a08", "slot": "0x17", "is": "0x00000000000000000000000023c4af28b3f1e519cc6b8e981f88a74d5959ca56"}
    found: 0x00000000000000000000000023c4af28b3f1e519cc6b8e981f88a74d5959ca56
- [ok] state: the pool is in state 2
    {"storage": "0xd4001a2bee20bcad4775d47499a3fc3516e93a08", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000002"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000002
- [ok] eth: the pool holds 1.46125 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xd4001a2bee20bcad4775d47499a3fc3516e93a08"], "is": "1461250000000000000"}
    found: 1461250000000000000
- [ok] factorycode: the factory's entry is createPool
    {"bytecode": "0x23c4af28b3f1e519cc6b8e981f88a74d5959ca56", "has": "1bb1850e"}
    found: present in 6,307 bytes
- [ok] owed: the pool records 1.46125 ETH, its whole balance, in slot 0x11
    {"storage": "0xd4001a2bee20bcad4775d47499a3fc3516e93a08", "slot": "0x11", "is": "0x000000000000000000000000000000000000000000000000144767220a0a2000"}
    found: 0x000000000000000000000000000000000000000000000000144767220a0a2000
- [ok] fees-key: the key runs the fee withdrawal 0x12d7e533 by a direct call
    {"call": "0xd4001a2bee20bcad4775d47499a3fc3516e93a08", "data": "0x12d7e5330000000000000000000000000000000000000000000000000000000000000000", "from": "0xaa0afc85bc509270345bb579e6b3f4dffe4d8777", "is": "0x"}
    found: 0x
- [ok] fees-other: another caller cannot
    {"call": "0xd4001a2bee20bcad4775d47499a3fc3516e93a08", "data": "0x12d7e5330000000000000000000000000000000000000000000000000000000000000000", "from": "0x3333333333333333333333333333333333333333", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] pay: the investor payout runs from any caller with no signature
    {"call": "0xd4001a2bee20bcad4775d47499a3fc3516e93a08", "data": "0xfffe58a200000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000c2c96f1d7eacca955bf628b9f554828bb412a26b", "from": "0x3333333333333333333333333333333333333333", "is": "0x"}
    found: 0x
- [ok] deposit: an investor deposited with a call the key signed
    {"tx": "0x3218fb6bc1f4d863e277a5201c2f486c62feaf39fbded3789c5e2ca5ee921c96", "to": "0xd4001a2bee20bcad4775d47499a3fc3516e93a08", "ok": true}
    found: block 6,635,476, to 0xd4001a2bee20bcad4775d47499a3fc3516e93a08, succeeded
- [ok] tsig: the library has the operator-signed transfer entry
    {"bytecode": "0xb380e09911e8694d193514cabfeae4074e41b308", "has": "6c324928"}
    found: present in 18,497 bytes
- [ok] no1271: no ERC-1271 selector in the library
    {"bytecode": "0xb380e09911e8694d193514cabfeae4074e41b308", "has": "1626ba7e", "absent": true}
    found: absent in 18,497 bytes
