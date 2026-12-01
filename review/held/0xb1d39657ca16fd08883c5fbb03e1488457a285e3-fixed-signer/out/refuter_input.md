# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
CoW order key 0xcfe5… loses its signature path once its account has code

Contract: unnamed 0xb1d39657ca16fd08883c5fbb03e1488457a285e3
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 2 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x9ef552ad510c855c8aa448e6b83b056431abe873339560e41ff712089b18c35e.sol)

Why this severity: Its order signature stops once the key has real code; the key can still pre-sign the same order by a direct call.

What happens: This contract answers ERC-1271 for CoW orders, recovering the signature and accepting only key 0xcfe5…, fixed in its code. Once that key has real code the signed order fails, but the same key can still pre-sign the order with a direct call.

What the team can do: Have key 0xcfe5… call setPreSignature on its orders before moving its account to real code.

Evidence:
- [isValidSignature](https://etherscan.io/address/0xb1d39657ca16fd08883c5fbb03e1488457a285e3#code) recovers the signer with ecrecover and reverts unless it is 0xcfe5…, a constant in the bytecode.
- [setPreSignature](https://etherscan.io/address/0xb1d39657ca16fd08883c5fbb03e1488457a285e3#code) forwards to the CoW settlement contract when the caller is 0xcfe5…, with no signature.

# Sentences of What happens

- what-1: This contract answers ERC-1271 for CoW orders, recovering the signature and accepting only key 0xcfe5…, fixed in its code.  (checks: recover, cmp)
- what-2: Once that key has real code the signed order fails, but the same key can still pre-sign the order with a direct call.  (checks: cmp, presign)

# Other parts and their checks

- evidence-1: checks recover, cmp, revert
- evidence-2: checks presign, revert
- justification: checks cmp, presign
- action: checks presign, keyeoa
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] recover: isValidSignature lays out hash, v, r, s in memory and calls the ecrecover precompile (address 1) with STATICCALL
    {"bytecode": "0xb1d39657ca16fd08883c5fbb03e1488457a285e3", "has": "9360809260ff5f9560405194855216868401526040830152606082015282805260015afa"}
    found: present in 3,079 bytes
- [ok] cmp: the recovered address is compared with the constant 0xcfe5660d… and the mismatch path jumps to the revert helper at 0x7cc
    {"bytecode": "0xb1d39657ca16fd08883c5fbb03e1488457a285e3", "has": "5b6001600160a01b038181167f000000000000000000000000cfe5660d6c55906ec8c488a466bd4f77f77eec88909116146107cc56"}
    found: present in 3,079 bytes
- [ok] presign: setPreSignature checks CALLER == 0xcfe5660d…, then calls the CoW settlement with selector setPreSignature, no signature
    {"bytecode": "0xb1d39657ca16fd08883c5fbb03e1488457a285e3", "has": "337f000000000000000000000000cfe5660d6c55906ec8c488a466bd4f77f77eec886001600160a01b031681146107cc565b7f0000000000000000000000009008d19f58aabd9ed0d60971565aa8510560ab416001600160a01b0316803b15610146575f928361075e936040519687958694859363ec6cb13f60e0"}
    found: present in 3,079 bytes
- [ok] revert: the shared compare helper reverts with selector 0x472511eb when the two addresses do not match
    {"bytecode": "0xb1d39657ca16fd08883c5fbb03e1488457a285e3", "has": "5b156107d45750565b63472511eb"}
    found: present in 3,079 bytes
- [ok] keyeoa: the fixed key holds no code (an EOA) at the block
    {"code": "0xcfe5660d6c55906ec8c488a466bd4f77f77eec88", "is": "empty"}
    found: empty, 0 bytes
