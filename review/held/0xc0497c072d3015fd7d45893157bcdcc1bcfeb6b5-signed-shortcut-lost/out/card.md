[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Holders of a dormant sfrxETH vault lose permit if accounts take real code

Contract: sfrxETH 0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5#code)

Why this severity: Breaks only if a holder moves its account to real code; a direct approve still works.

What happens: This sfrxETH vault lets a holder approve a spender by ECDSA signature (permit) or by a direct approve call. It is dormant: no shares or assets, and its frxETH has no minter until that token's owner adds one. A holder whose account takes real code loses permit; an EIP-7702 delegation still signs.

What the team can do: Tell holders to use approve instead of permit before their accounts take real code; EIP-7702 delegations keep working.

Evidence:
- [permit](https://etherscan.io/address/0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5#code) sets an allowance only when the recovered signer is the owner; approve does it by direct call.
- [The vault](https://etherscan.io/address/0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5#readContract) has no shares and no assets, and has never synced rewards.
- [Its frxETH](https://etherscan.io/address/0x67218f66a84809201cfba5c8b46dbd3ab95a42da#readContract) has no supply or minter; its owner, a Safe with threshold 3, or its timelock can add one.
