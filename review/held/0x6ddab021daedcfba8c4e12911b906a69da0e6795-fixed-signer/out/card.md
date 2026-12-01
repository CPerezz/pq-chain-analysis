[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
RFQ pool's trades stop once its fixed quoting key takes real code

Contract: unnamed 0x6ddab021daedcfba8c4e12911b906a69da0e6795
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $9,252,349, the operator's own
Activity: 108,260 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x3e0b76230ec33fb63b82a3db13ffbddab9a2b99e6c8618936b045e3eb9daf879.sol)

Why this severity: rfqSigner is a constant in the code with no setter function; only a new deployment can replace it.

What happens: Every trade against this pool needs a quote signed by rfqSigner, a key fixed in the code with no setter. Once that key's account takes real code, no quote recovers; an EIP-7702 delegation keeps working. The owner can still move the pool's own inventory out directly, without any signature.

What the team can do: Deploy a new pool with a fresh signer, and move the inventory there, before the rfqSigner key's account takes real code.

Evidence:
- [rfqSigner](https://etherscan.io/address/0x6ddab021daedcfba8c4e12911b906a69da0e6795#code) returns a constant address; no function sets it.
- [A real quote](https://etherscan.io/tx/0x4499f1683aaea837b56725be4fd3f7b24bc07b07af8740a021b2a69af65e3d7b) passes today and under EIP-8151, but fails once rfqSigner has real code.
- [withdraw](https://etherscan.io/address/0x6ddab021daedcfba8c4e12911b906a69da0e6795#code) checks only that the caller is the owner, an unrelated key.
