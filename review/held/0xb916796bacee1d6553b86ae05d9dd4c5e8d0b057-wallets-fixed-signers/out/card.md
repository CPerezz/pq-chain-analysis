[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ownbit 2-of-3 wallet holding 9,845 USDT locks once all fixed owners take code

Contract: OwnbitMultiSig 0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $10,053, users' funds (this address)
Activity: 5 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057#code)

Why this severity: Nothing breaks unless owners migrate; owners are fixed at deployment, so funds must move first.

What happens: This wallet spends when 2 of its 3 fixed owners sign with ECDSA. An owner whose account takes real code no longer counts; an EIP-7702 delegation still does. Two such owners stop spends until they are inactive 3,000,000 blocks (about 416 days); all three lock the funds.

What the team can do: Before a second owner takes real code, move this wallet's funds to one whose owners can be changed.

Evidence:
- [spend](https://etherscan.io/address/0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057#code) recovers each signature with ecrecover and requires distinct stored owners.
- [A relayed spend](https://etherscan.io/tx/0x5357b2a13a5aca0a8b8e9155702d2eff18a995149eb2e94933827f4ff7b18c52) succeeded; none of the three owners has sent a transaction or holds code.
- [The wallet](https://etherscan.io/address/0xb916796bacee1d6553b86ae05d9dd4c5e8d0b057) holds 9,844.99 USDT.
