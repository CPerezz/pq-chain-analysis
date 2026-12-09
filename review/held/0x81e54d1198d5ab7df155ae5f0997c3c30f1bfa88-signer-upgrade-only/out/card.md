[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Proxy signers must be replaced by upgrade before moving to real code

Contract: unnamed 0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88#code)

Why this severity: Works until a signer moves to real code; only an upgrade the signers approve replaces a signer.

What happens: This proxy runs a call only when ECDSA signatures recover to addresses in its stored signer set. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. The set changes only by an upgrade, which itself needs the signers.

What the team can do: Approve an upgrade that replaces any signer before that signer moves its account to real code.

Evidence:
- The [proxy's bytecode](https://etherscan.io/address/0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88#code) calls the ECDSA precompile and checks the result against a stored signer mapping.
- Its [upgrade functions](https://etherscan.io/address/0x81e54d1198d5ab7df155ae5f0997c3c30f1bfa88#code) accept only calls from the proxy itself.
