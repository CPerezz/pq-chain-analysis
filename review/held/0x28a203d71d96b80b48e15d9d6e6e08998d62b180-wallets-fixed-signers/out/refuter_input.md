# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Unused two-of-three fixed-owner wallet locks if two owners take real code

Contract: unnamed 0x28a203d71d96b80b48e15d9d6e6e08998d62b180
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x530005e5ded8ac67415e95320de9f18c2e49103872f210f86bedf7fa5a410fe1.sol)

Why this severity: Breaks only if owners move their accounts to real code; before that, two owners can sign the ETH out.

What happens: This wallet pays out only when two of its three owners sign with ECDSA; no function changes the owners and the caller never counts. It never paid out. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 0.001 ETH is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the ETH to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x28a203d71d96b80b48e15d9d6e6e08998d62b180#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.

# Sentences of What happens

- what-1: This wallet pays out only when two of its three owners sign with ECDSA; no function changes the owners and the caller never counts. It never paid out.  (checks: dispatch, thr, cnt, o3, order, ecrec, sstore, nonce)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 0.001 ETH is locked.  (checks: ecrec, order, no1271a, no1271b, thr, bal)

# Other parts and their checks

- evidence-1: checks ecrec, order, thr
- justification: checks thr, cnt, order, ecrec, c0, c1, c2
- action: checks thr, o0, o1, o2, o3, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists eight functions; none sets owners or threshold
    {"bytecode": "0x28a203d71d96b80b48e15d9d6e6e08998d62b180", "has": "60806040526004361061007c575f3560e01c8063a67dd5091161004c578063a67dd50914610146578063affed0e0146101c0578063d01aa318146101d5578063ed516d51146101e8575f80fd5b8063025e7c27146100875780630db02622146100d05780632f54bf6e146100f357806342cde4e814610131575f80fd"}
    found: present in 2,564 bytes
- [ok] ecrec: each signature is recovered by the precompile with all remaining gas
    {"bytecode": "0x28a203d71d96b80b48e15d9d6e6e08998d62b180", "has": "602081039080840390855afa158015"}
    found: present in 2,564 bytes
- [ok] order: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 1)
    {"bytecode": "0x28a203d71d96b80b48e15d9d6e6e08998d62b180", "has": "8573ffffffffffffffffffffffffffffffffffffffff168573ffffffffffffffffffffffffffffffffffffffff16118015610646575073ffffffffffffffffffffffffffffffffffffffff85165f9081526001602052604090205460ff16"}
    found: present in 2,564 bytes
- [ok] sstore: execute increments the nonce in slot 4
    {"bytecode": "0x28a203d71d96b80b48e15d9d6e6e08998d62b180", "has": "5b600480549192505f6102ba8361094e565b9190505550"}
    found: present in 2,564 bytes
- [ok] thr: two owner signatures are needed
    {"call": "0x28a203d71d96b80b48e15d9d6e6e08998d62b180", "fn": "threshold()(uint256)", "is": 2}
    found: 2
- [ok] cnt: the wallet has three owners
    {"call": "0x28a203d71d96b80b48e15d9d6e6e08998d62b180", "fn": "ownerCount()(uint256)", "is": 3}
    found: 3
- [ok] nonce: no signed payout has run
    {"call": "0x28a203d71d96b80b48e15d9d6e6e08998d62b180", "fn": "nonce()(uint256)", "is": 0}
    found: 0
- [ok] o0: owner 1
    {"call": "0x28a203d71d96b80b48e15d9d6e6e08998d62b180", "fn": "owners(uint256)(address)", "args": [0], "is": "0x5210f72ae9d90138a091c21f4284d209a69847db"}
    found: 0x5210f72ae9d90138a091c21f4284d209a69847db
- [ok] o1: owner 2
    {"call": "0x28a203d71d96b80b48e15d9d6e6e08998d62b180", "fn": "owners(uint256)(address)", "args": [1], "is": "0x6166dafabb70051c794e183b183fe5d64c046daa"}
    found: 0x6166dafabb70051c794e183b183fe5d64c046daa
- [ok] o2: owner 3
    {"call": "0x28a203d71d96b80b48e15d9d6e6e08998d62b180", "fn": "owners(uint256)(address)", "args": [2], "is": "0xb15c804f1765bb85ad02efd98bcb797d93700c46"}
    found: 0xb15c804f1765bb85ad02efd98bcb797d93700c46
- [ok] o3: there is no fourth owner
    {"call": "0x28a203d71d96b80b48e15d9d6e6e08998d62b180", "fn": "owners(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] bal: the wallet holds 0.001 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x28a203d71d96b80b48e15d9d6e6e08998d62b180"], "is": "1000000000000000"}
    found: 1000000000000000
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0x28a203d71d96b80b48e15d9d6e6e08998d62b180", "has": "1626ba7e", "absent": true}
    found: absent in 2,564 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x28a203d71d96b80b48e15d9d6e6e08998d62b180", "has": "20c13b0b", "absent": true}
    found: absent in 2,564 bytes
- [ok] c0: owner 1 has no code
    {"code": "0x5210f72ae9d90138a091c21f4284d209a69847db", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 2 has no code
    {"code": "0x6166dafabb70051c794e183b183fe5d64c046daa", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 3 has no code
    {"code": "0xb15c804f1765bb85ad02efd98bcb797d93700c46", "is": "empty"}
    found: empty, 0 bytes
