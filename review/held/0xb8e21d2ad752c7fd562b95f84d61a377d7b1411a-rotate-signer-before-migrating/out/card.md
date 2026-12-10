[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bitcoin price oracle stops updating if its keys move to real code

Contract: ValueWBTCUSD 0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a · deployed by USDD: Deployer 1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a#code)

Why this severity: Breaks only if an oracle key's account takes real code; the admin can replace that key first.

What happens: This WBTC/USD oracle takes a new price only when 5 keys of its oracle set sign it with ECDSA. An oracle key whose account takes real code stops counting; an EIP-7702 delegation keeps working. It was last updated on 2026-06-05, so its price is stale.

What the team can do: Replace an oracle key with drop and lift before that key's account moves to real code.

Evidence:
- [poke](https://etherscan.io/address/0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a#code) recovers each signed price with ecrecover, requires its signer in the oracle set, and takes exactly bar (5) prices.
- [lift and drop](https://etherscan.io/address/0xb8e21d2ad752c7fd562b95f84d61a377d7b1411a#code) let a ward replace oracle keys; the pause proxy 0x045a1b4c is a ward.
- [A Safe transaction through the pause](https://etherscan.io/tx/0x338b11659239c4b27f27f96e96c2cd090640cc7bc70876b9cd1888d4cf4db7e8) changed this oracle's ttl in September 2026.
