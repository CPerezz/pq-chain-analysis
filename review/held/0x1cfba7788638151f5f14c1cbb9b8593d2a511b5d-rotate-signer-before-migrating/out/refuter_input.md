# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Bridge wallet must set a new key before its account takes real code

Contract: unnamed 0x1cfba7788638151f5f14c1cbb9b8593d2a511b5d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $7, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x1cfba7788638151f5f14c1cbb9b8593d2a511b5d#code)

Why this severity: Claims stop if the bridge wallet's account takes real code; the wallet can still set a new key by a direct call.

What happens: This bridge mints wrapped tokens on a claim signed with ECDSA by one stored key, the bridge wallet. If that account takes real code, claims fail until the wallet sets a new key by a direct call; an EIP-7702 delegation keeps working.

What the team can do: Replace the bridge wallet key with setBridgeWallet before moving that account to real code.

Evidence:
- The [bridge code](https://etherscan.io/address/0xfb9777e2931f5d1218856f8c7f2a4576b990b42e#code) recovers the claim signer with ECDSA and reverts unless it is the stored bridge wallet, a plain key account.

# Sentences of What happens

- what-1: This bridge mints wrapped tokens on a claim signed with ECDSA by one stored key, the bridge wallet.  (checks: claim-fn, prefix, rec, cmp, wallet)
- what-2: If that account takes real code, claims fail until the wallet sets a new key by a direct call; an EIP-7702 delegation keeps working.  (checks: cmp, inv, no-1271, no-1271-legacy, setter, setter-fn)

# Other parts and their checks

- evidence-1: checks rec, cmp, inv, wallet, eoa, nonce
- justification: checks rec, cmp, setter, setter-fn
- action: checks setter, setter-fn, wallet
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"admin": "0x2d2ebda4332b80450d3acb461879cc5964d30b25"}

# The author's checks, as run

- [ok] claim-fn: the code has claim, the function the signed path enters through
    {"selector": "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e", "fn": "claim(string,uint256,address,uint256,uint8,bytes)"}
    found: 0x26073e67 present
- [ok] prefix: the claim hash is wrapped in the eth_sign message prefix before recovery
    {"bytecode": "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e", "has": "7f19457468657265756d205369676e6564204d6573736167653a0a333200000000"}
    found: present in 8,986 bytes
- [ok] rec: the code calls the ecrecover precompile with all remaining gas
    {"bytecode": "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e", "has": "60015afa"}
    found: present in 8,986 bytes
- [ok] cmp: the recovered address is compared with the address stored in slot 0, and a mismatch jumps to the revert
    {"bytecode": "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e", "has": "5b5f546001600160a01b039081169116036110e757"}
    found: present in 8,986 bytes
- [ok] inv: the mismatch target reverts with InvalidSignature
    {"bytecode": "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e", "has": "5b638baa579f60e01b"}
    found: present in 8,986 bytes
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e", "has": "1626ba7e", "absent": true}
    found: absent in 8,986 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e", "has": "20c13b0b", "absent": true}
    found: absent in 8,986 bytes
- [ok] setter-fn: the code has setBridgeWallet
    {"selector": "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e", "fn": "setBridgeWallet(address)"}
    found: 0xcc9351b6 present
- [ok] setter: setBridgeWallet goes on only when the caller is the address stored in slot 0, the bridge wallet
    {"bytecode": "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e", "has": "5b81546001600160a01b038116913383900361027357"}
    found: present in 8,986 bytes
- [ok] upgrade: upgradeToAndCall goes on only when the caller is the stored bridge wallet
    {"bytecode": "0xfb9777e2931f5d1218856f8c7f2a4576b990b42e", "has": "610b775781546001600160a01b03163303610b69"}
    found: present in 8,986 bytes
- [ok] wallet: the stored bridge wallet at the block
    {"call": "0x1cfba7788638151f5f14c1cbb9b8593d2a511b5d", "fn": "bridgeWallet()(address)", "is": "0x2d2eBdA4332B80450d3aCb461879cC5964d30b25"}
    found: 0x2d2ebda4332b80450d3acb461879cc5964d30b25
- [ok] eoa: the bridge wallet has no code at the block
    {"code": "0x2d2ebda4332b80450d3acb461879cc5964d30b25", "is": "empty"}
    found: empty, 0 bytes
- [ok] nonce: the bridge wallet key has sent transactions, so it is live
    {"nonce": "0x2d2ebda4332b80450d3acb461879cc5964d30b25", "is": 7}
    found: 7
