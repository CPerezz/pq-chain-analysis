[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Payment quote signer must rotate its key before its account takes real code

Contract: unnamed 0x85fbc426381c95cbbc3909bb9f866b454dd9262f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 8 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x85fbc426381c95cbbc3909bb9f866b454dd9262f#code)

Why this severity: Quotes work until the signer's account takes real code; the owner can replace the key first.

What happens: A payment function accepts a quote only if it is signed by the stored quote-signer key. The signer has no code and has sent nothing. The owner can replace the key; if the signer's account takes real code, quotes stop counting. An EIP-7702 delegation keeps working.

What the team can do: Call the quote-signer setter with a new key before the current signer's account takes real code.

Evidence:
- [Contract bytecode](https://etherscan.io/address/0x85fbc426381c95cbbc3909bb9f866b454dd9262f#code): a quote signed by the stored key passes the check; the same quote by another key reverts.
