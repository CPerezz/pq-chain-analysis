# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three fixed-owner wallet locks once two owners move to real code

Contract: unnamed 0xa7e0da1fd27a14adb887cf805d27770e03581514
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xa7e0da1fd27a14adb887cf805d27770e03581514#code)

Why this severity: Breaks only if owners move their accounts to real code; before that, any two of the three owners can sign the funds out.

What happens: This wallet moves funds only on ECDSA signatures of two of its three owners, which no function can change; the caller never counts. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 1 USDT is locked.

What the team can do: Before a second owner moves its account to real code, have two owners sign a transfer of the USDT to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xa7e0da1fd27a14adb887cf805d27770e03581514#code) recovers each signature with ecrecover and requires two distinct stored owners.

# Sentences of What happens

- what-1: This wallet moves funds only on ECDSA signatures of two of its three owners, which no function can change; the caller never counts.  (checks: dispatch, owners, req, reqc, ecrec, isown, distinct, sstore)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners do, its 1 USDT is locked.  (checks: ecrec, isown, no1271a, no1271b, req, usdt)

# Other parts and their checks

- evidence-1: checks ecrec, isown, distinct, reqc, req
- justification: checks owners, req, reqc, ecrec, c0, c1, c2
- action: checks owners, req, usdt, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists eight functions; none sets owners
    {"bytecode": "0xa7e0da1fd27a14adb887cf805d27770e03581514", "has": "806301173672146100de5780630940a279146102145780631398a5f6146102aa57806385b2566a146102d55780639d2180aa146103eb578063a0e67e2b1461052e578063c6a2a9f11461059a578063d74f8edd146105c557"}
    found: present in 4,776 bytes
- [ok] reqc: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
    {"bytecode": "0xa7e0da1fd27a14adb887cf805d27770e03581514", "has": "5b600180549050875111151515610ede57600080fd5b600254875110151515610ef057600080fd"}
    found: present in 4,776 bytes
- [ok] ecrec: each signature is recovered by a call forwarding all remaining gas
    {"bytecode": "0xa7e0da1fd27a14adb887cf805d27770e03581514", "has": "60206040516020810390808403906000865af115"}
    found: present in 4,776 bytes
- [ok] isown: each recovered address must be flagged as an owner
    {"bytecode": "0xa7e0da1fd27a14adb887cf805d27770e03581514", "has": "16815260200190815260200160002060009054906101000a900460ff1615156111e357600080fd"}
    found: present in 4,776 bytes
- [ok] distinct: a recovered address equal to another one is rejected
    {"bytecode": "0xa7e0da1fd27a14adb887cf805d27770e03581514", "has": "16141561125757600080fd"}
    found: present in 4,776 bytes
- [ok] sstore: a signed call increments the nonce in slot 3
    {"bytecode": "0xa7e0da1fd27a14adb887cf805d27770e03581514", "has": "5b600160035401600381905550"}
    found: present in 4,776 bytes
- [ok] owners: the wallet has three owners
    {"call": "0xa7e0da1fd27a14adb887cf805d27770e03581514", "fn": "getOwners()(address[])", "is": ["0x68c14b6839a9487d656d4af8a19b2c11c743ce62", "0x1478dfb64a74016d3bc63e726f68e4c0a45b83da", "0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0"]}
    found: ('0x68c14b6839a9487d656d4af8a19b2c11c743ce62', '0x1478dfb64a74016d3bc63e726f68e4c0a45b83da', '0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0')
- [ok] req: two owner signatures are needed
    {"call": "0xa7e0da1fd27a14adb887cf805d27770e03581514", "fn": "getRequired()(uint256)", "is": 2}
    found: 2
- [ok] usdt: the wallet holds 1 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xa7e0da1fd27a14adb887cf805d27770e03581514"], "is": 1000000}
    found: 1000000
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0xa7e0da1fd27a14adb887cf805d27770e03581514", "has": "1626ba7e", "absent": true}
    found: absent in 4,776 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0xa7e0da1fd27a14adb887cf805d27770e03581514", "has": "20c13b0b", "absent": true}
    found: absent in 4,776 bytes
- [ok] c0: owner 1 has no code
    {"code": "0x68c14b6839a9487d656d4af8a19b2c11c743ce62", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 2 has no code
    {"code": "0x1478dfb64a74016d3bc63e726f68e4c0a45b83da", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 3 has no code
    {"code": "0xb7f192ee414e3a66e1fb7a66cdd1d83ba7ab83f0", "is": "empty"}
    found: empty, 0 bytes
