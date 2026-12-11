[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
CouncilStone mint signer must rotate its key before moving to real code

Contract: CouncilStone 0x688c91412f079cd6c9aeaa637b75dadd86febeef
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 8 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x688c91412f079cd6c9aeaa637b75dadd86febeef#code)

Why this severity: The free mint works until the signer's account takes real code; the owner can replace the signer first.

What happens: The free mint is open and 305 of 340 stones are minted. It mints to a caller who brings a signature from the stored signer key, checked with ECDSA. The signer has no code and has sent no transaction. If its account takes real code, its signature stops counting; an EIP-7702 delegation still counts.

What the team can do: Call setSignerAddress with a new key before the signer's account moves to real code.

Evidence:
- [The free mint](https://etherscan.io/address/0x688c91412f079cd6c9aeaa637b75dadd86febeef#code) requires the mint to be on, supply under the cap and a signature from the stored signer.
- [The signer setter](https://etherscan.io/address/0x688c91412f079cd6c9aeaa637b75dadd86febeef#code) is owner-only; the owner is an account with no code.
