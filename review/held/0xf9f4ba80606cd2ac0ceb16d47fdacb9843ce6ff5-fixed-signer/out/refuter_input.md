# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
PrimaBlock pool: its cosigning key is fixed in code

Contract: unnamed 0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $9,273, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5#code)

Why this severity: Breaks only if key 0xaa0afc85 takes real code; the pool's code fixes it with no setter.

What happens: This PrimaBlock pool holds 5.14 ETH from investors; admin calls need a cosignature from 0xaa0afc85, an address fixed in its code. If 0xaa0afc85 takes real code, cosigned calls stop for good (an EIP-7702 delegation keeps working); an investor payout anyone can call needs no signature.

What the team can do: Holder of 0xaa0afc85: cosign any needed pool admin calls before moving that account to real code.

Evidence:
- [Bytecode](https://etherscan.io/address/0xc87d2f7fc840c3c70b029f2d75b49a052de241fa#code): the code the pool delegates to holds 0xaa0afc85 as a constant and the 'signByAdmin' marker.
- [Deposit](https://etherscan.io/tx/0xfe3fec1bbd03d1a44588a793b6d8f7d051c7532e1bf713de34f5dd1edd3a90bf): an investor paid in with a signed deposit.

# Sentences of What happens

- what-1: This PrimaBlock pool holds 5.14 ETH from investors; admin calls need a cosignature from 0xaa0afc85, an address fixed in its code.  (checks: bal, deposit, proxy, signer, cosign)
- what-2: If 0xaa0afc85 takes real code, cosigned calls stop for good (an EIP-7702 delegation keeps working); an investor payout anyone can call needs no signature.  (checks: signer, pay, state)

# Other parts and their checks

- evidence-1: checks proxy, signer, cosign
- evidence-2: checks deposit
- justification: checks proxy, signer, signerlive
- action: checks signer, admin, signerlive
- whose (users): checks deposit, bal
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] bal: the pool holds 5.14 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5"], "is": "5138541762946548218"}
    found: 5138541762946548218
- [ok] proxy: the pool delegates to a constant implementation address
    {"bytecode": "0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5", "has": "c87d2f7fc840c3c70b029f2d75b49a052de241fa"}
    found: present in 107 bytes
- [ok] signer: the implementation pushes 0xaa0afc85 as a constant
    {"bytecode": "0xc87d2f7fc840c3c70b029f2d75b49a052de241fa", "has": "73aa0afc85bc509270345bb579e6b3f4dffe4d8777"}
    found: present in 21,684 bytes
- [ok] cosign: the implementation carries the signByAdmin cosigning marker
    {"bytecode": "0xc87d2f7fc840c3c70b029f2d75b49a052de241fa", "has": "7369676e427941646d696e"}
    found: present in 21,684 bytes
- [ok] signerlive: the signing key is a live EOA
    {"nonce": "0xaa0afc85bc509270345bb579e6b3f4dffe4d8777", "min": 223}
    found: 223
- [ok] admin: the pool's admin
    {"storage": "0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5", "slot": "0x7", "is": "0x0000000000000000000000009d074aa01645617264aa5302b7d509bab6241ac2"}
    found: 0x0000000000000000000000009d074aa01645617264aa5302b7d509bab6241ac2
- [ok] state: the deal is in state 2
    {"storage": "0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000020100"}
    found: 0x0000000000000000000000000000000000000000000000000000000000020100
- [ok] pay: the investor payout runs from any caller without a signature
    {"call": "0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5", "data": "0xfffe58a2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000002099f97a83e6fb076333ada1121b5ddc433ad53f", "from": "0x3333333333333333333333333333333333333333", "is": "0x"}
    found: 0x
- [ok] deposit: an investor deposited into the pool
    {"tx": "0xfe3fec1bbd03d1a44588a793b6d8f7d051c7532e1bf713de34f5dd1edd3a90bf", "to": "0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5", "ok": true}
    found: block 8,518,514, to 0xf9f4ba80606cd2ac0ceb16d47fdacb9843ce6ff5, succeeded
