[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Henesis custody wallet keys rotatable; both migrating would lock its ETH

Contract: unnamed 0x576a89c793d1210ba9fdd4fe15f0e9a2e2bc5363
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $17,396, whose funds not established (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x3907e7da7b9f909e2d217412b3a38e60b35bfd33989311f9563c5d9ab95a1da3.sol)

Why this severity: Either key signs a payout; migrating a key loses only its signature, since a self-call can set new keys first.

What happens: This wallet pays out on an ECDSA signature from its account key or backup key, relayed by an allow-listed caller as a self-call. A self-call signed by either key can also set new keys, so a holder rotates its key before migrating; only an unprepared move of both keys at once would lock the funds.

What the team can do: Have one of the keys sign a self-call to the key-setter before both keys move to real code.

Evidence:
- [A real payout](https://etherscan.io/tx/0xe5736429851eccb1db180e4afe9602a433d20626709470fa8adf64d0aa7a81b8) recovered the account key's signature; its payload is a self-call, as every signed operation must target the wallet itself.
- [Selector 0x72494bd6](https://etherscan.io/address/0x769afe5a4775b56fae0a1882e62ca3faea5fef84#code), reachable only by the wallet calling itself, overwrites the stored account key and backup key.
