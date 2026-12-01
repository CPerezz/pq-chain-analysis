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
