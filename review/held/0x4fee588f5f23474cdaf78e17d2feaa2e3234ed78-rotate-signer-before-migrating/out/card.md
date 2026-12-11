[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Multisig owners must be replaced before their accounts take real code

Contract: MultiSigWallet 0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78#code)

Why this severity: Breaks only if owners move their accounts to real code; two owners can replace an owner first.

What happens: This 2-of-3 multisig moves funds only through execute, which counts ECDSA signatures from its three owner keys. An owner whose account takes real code no longer counts; an EIP-7702 delegation keeps working. If two owners move unprepared, nothing can leave the wallet. It holds no ETH.

What the team can do: Replace an owner through execute with removeOwner and addOwner before that owner's account takes real code.

Evidence:
- [execute](https://etherscan.io/address/0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78#code) recovers each signature with ECDSA and counts it only if the address is a stored owner.
- [addOwner and removeOwner](https://etherscan.io/address/0x4fee588f5f23474cdaf78e17d2feaa2e3234ed78#code) can only be called by the wallet itself, through execute with two owners' signatures.
