[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Debits purchases fail if the signing key's account takes real code

Contract: ChampionPool 0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 248 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694#code)

Why this severity: Nothing breaks unless the signing account takes real code, and the owner can replace the key with setSigner first.

What happens: ChampionPool hands out a Debits NFT for each purchase whose signature recovers to the key signer() returns. Any other key is refused with BadSignature. If that key's account takes real code, every purchase fails until the owner calls setSigner.

What the team can do: Replace the signing key with setSigner before that key's account takes real code.

Evidence:
- The [contract](https://etherscan.io/address/0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694#code) reverts with BadSignature unless the address it recovers from a purchase equals the key signer() returns.
- setSigner stores that key and reverts for every caller but the [owner](https://etherscan.io/address/0x02b165144c45f30452ccbbda356de42316b89626), which has sent 2,035 transactions.
- A [purchase](https://etherscan.io/tx/0xccbca18b2d6d7fce452e66a8d0961ff9da5e6645e6259efcea40f54b94fe3de9) at block 26,126,759 went through, so the signed path is in use.
