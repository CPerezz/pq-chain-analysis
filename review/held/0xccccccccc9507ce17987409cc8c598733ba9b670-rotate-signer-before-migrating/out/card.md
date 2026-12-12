[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Coin's signed mint stops if its signer's account takes real code

Contract: Coin 0xccccccccc9507ce17987409cc8c598733ba9b670
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 100 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xccccccccc9507ce17987409cc8c598733ba9b670#code)

Why this severity: Nothing breaks unless the signer's account takes real code, and the owner can replace that key first.

What happens: Coin mints to a caller with a signature from its stored signer key. If that account takes real code, every mint fails the signature check until the owner sets a new key; an EIP-7702 delegation still works. The owner can replace the key, reopen the closed window, and mint without a signature check.

What the team can do: Replace the signer with setSigner before that account takes real code, and reopen the mint only with a signer that has no real code.

Evidence:
- [mint](https://etherscan.io/address/0xccccccccc9507ce17987409cc8c598733ba9b670#code) recovers the signature with ECDSA and accepts it only when the recovered address equals the stored signer.
- [setSigner](https://etherscan.io/address/0xccccccccc9507ce17987409cc8c598733ba9b670#code) and setMintEnd are owner-only; the [owner](https://etherscan.io/address/0x56d7303fb0d0781c2fbef962d7f9461bf416916f) is an account with no code that has sent 186 transactions.
- The [contract](https://etherscan.io/address/0xccccccccc9507ce17987409cc8c598733ba9b670#code) rejects every mint with MintClosed at this block, and the owner can reopen the window with setMintEnd.
