# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Signed ETH payouts stop if the fixed signing key moves to real code

Contract: unnamed 0x53a449540d792dc8f848d8a050e003ef63e348cc
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $7,353, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x53a449540d792dc8f848d8a050e003ef63e348cc#code)

Why this severity: Breaks only if the key holder moves its own account to real code; its direct withdrawal keeps working.

What happens: This contract pays a caller the ETH amount in a message signed by one key fixed in its code, before a deadline block. If that key's account takes real code, signed payouts stop; an EIP-7702 delegation keeps working. The same key withdraws the 4.07 ETH by a direct call.

What the team can do: Deploy a payout contract with a replaceable signer before moving 0x0000db5c…0000 to real code; it can withdraw this balance at any time.

Evidence:
- [The contract's code](https://etherscan.io/address/0x53a449540d792dc8f848d8a050e003ef63e348cc#code) compares the recovered address with the constant 0x0000db5c…0000.
- [The bytecode](https://etherscan.io/address/0x53a449540d792dc8f848d8a050e003ef63e348cc#code) lets that address alone withdraw the whole balance with a full-gas call.

# Sentences of What happens

- what-1: This contract pays a caller the ETH amount in a message signed by one key fixed in its code, before a deadline block.  (checks: cmp, prefix, pay)
- what-2: If that key's account takes real code, signed payouts stop; an EIP-7702 delegation keeps working. The same key withdraws the 4.07 ETH by a direct call.  (checks: cmp, wd, wdok, bal)

# Other parts and their checks

- evidence-1: checks cmp, prefix
- evidence-2: checks wd, wdok, wdno
- justification: checks cmp, wd, wdok
- action: checks cmp, wd, wdok, key
- whose (operator): checks wd, wdok, wdno, bal
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] cmp: the recovered address is compared with the constant 0x0000db5c8b030ae20308ac975898e09741e70000
    {"bytecode": "0x53a449540d792dc8f848d8a050e003ef63e348cc", "has": "73ffffffffffffffffffffffffffffffffffffffff1671db5c8b030ae20308ac975898e09741e7000014"}
    found: present in 1,603 bytes
- [ok] prefix: the signed hash uses the eth_signed_message prefix
    {"bytecode": "0x53a449540d792dc8f848d8a050e003ef63e348cc", "has": "19457468657265756d205369676e6564204d6573736167653a0a3332"}
    found: present in 1,603 bytes
- [ok] pay: a valid signature pays the caller the amount plus msg.value with a full-gas call
    {"bytecode": "0x53a449540d792dc8f848d8a050e003ef63e348cc", "has": "3361009a843461057a565b604051600081818185875af1"}
    found: present in 1,603 bytes
- [ok] wd: withdraw() requires the caller to be the same constant
    {"bytecode": "0x53a449540d792dc8f848d8a050e003ef63e348cc", "has": "3371db5c8b030ae20308ac975898e09741e700001461043657"}
    found: present in 1,603 bytes
- [ok] wdok: the key's address withdraws the balance by a direct call
    {"call": "0x53a449540d792dc8f848d8a050e003ef63e348cc", "data": "0x3ccfd60b", "from": "0x0000db5c8b030ae20308ac975898e09741e70000", "is": "0x"}
    found: 0x
- [ok] wdno: any other caller is refused
    {"call": "0x53a449540d792dc8f848d8a050e003ef63e348cc", "data": "0x3ccfd60b", "from": "0x000000000000000000000000000000000000dead", "reverts_with": "invalid owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: invalid owner', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000)
- [ok] bal: the contract holds 4.07456 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x53a449540d792dc8f848d8a050e003ef63e348cc"], "is": "4074560000000000000"}
    found: 4074560000000000000
- [ok] key: the key's account is live
    {"nonce": "0x0000db5c8b030ae20308ac975898e09741e70000", "min": 119893}
    found: 119893
