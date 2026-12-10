[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
RedStone weETH price feed refuses oracle keys moved to real code

Contract: MergedAdapterWithRoundsWeethV1 0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136 · project redstone
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 899 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a#code)

Why this severity: Nothing breaks unless oracle keys move to real code; the five keys can be replaced only by upgrading the code.

What happens: RedStone's weETH price feed accepts a price only when two of five oracle keys set in its code sign it. A key moved to real code makes updates carrying its signature revert; an EIP-7702 delegation keeps working. With fewer than two plain keys, updates stop until the feed is upgraded.

What the team can do: Upgrade the feed to a new signer list before any of its five oracle keys moves its account to real code.

Evidence:
- The [verified code](https://etherscan.io/address/0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a#code) recovers each signature with ecrecover, accepts five fixed addresses, reverts on any other, and needs two.
- The feed is a proxy of an [admin contract](https://etherscan.io/address/0x8223a6271d1e0bda019ee55d545d7b86eff1f573) owned by a [2-of-3 multisig](https://etherscan.io/address/0x6906f3a09bcc1b7cd3b0c8626724299618df4472), which can upgrade it.
- A [signed update](https://etherscan.io/tx/0xee073f5cac58f7b4804724d8d1ec4405ab17d59d3e90d97e7546412159cf1ef0) succeeded and still does under the change, but reverts when one of its signers has real code.
