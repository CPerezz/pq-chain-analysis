[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Payment contract's signed call stops if its fixed signer takes real code

Contract: unnamed 0xeb46d489a5e0e75c79587b164f3ec396bf211989
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $71, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x732b1137cef3959a6085e9954bebba3ec52c469ecd99543f1008604b3b9f1ebd.sol)

Why this severity: Breaks only if the holder of the signing key moves that account to real code; the key is a constant in the code.

What happens: This payment contract runs its signed function 0xe27693b1 only with an ECDSA signature from 0x6cff9a61…, an address written into its code. If that key's account takes real code, the function reverts for everyone; an EIP-7702 delegation keeps working.

What the team can do: Keep signing key 0x6cff9a61… off real code, or deploy a new payment contract with a new signer before moving it.

Evidence:
- [The contract's code](https://etherscan.io/address/0xeb46d489a5e0e75c79587b164f3ec396bf211989#code) passes the constant signer to a check that reverts with 'signature invalid' on a mismatch.
- [A signed call](https://etherscan.io/tx/0x3e64277e7215b78cd395143f589277dbe6dd41fd3216b4430c988f15bbd6a8da) to the function succeeded.
