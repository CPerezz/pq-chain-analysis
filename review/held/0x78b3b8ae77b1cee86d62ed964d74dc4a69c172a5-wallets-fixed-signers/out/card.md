[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
2-of-3 wallet clone locks its USDT if all its owners move to real code

Contract: WalletSimple 0x78b3b8ae77b1cee86d62ed964d74dc4a69c172a5
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $24,965, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xdcd6f2f38823977c2a1e949daadd09947dfc024a#code)

Why this severity: A migrated owner still approves by calling directly; funds lock only once every owner has real code.

What happens: This wallet pays out when one owner calls it directly and a second owner's ECDSA signature approves. Its owners are set once, at creation. An owner whose account takes real code can still call, but its signature is no longer recovered; an EIP-7702 delegation keeps working.

What the team can do: Have any owner move the USDT to a wallet with changeable owners before every owner account takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xdcd6f2f38823977c2a1e949daadd09947dfc024a#code) lets a listed owner call directly and checks a second owner's signature with ECDSA.
- [A known owner](https://etherscan.io/address/0x74a6a30200b700edd686b5b314eb0ab21136d896) holds no code; the wallet holds 24,990 USDT.
