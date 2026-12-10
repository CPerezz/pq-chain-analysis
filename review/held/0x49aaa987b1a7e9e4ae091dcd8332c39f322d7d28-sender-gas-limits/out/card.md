[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Tight-limit orders reaching TransitStation run out of gas under EIP-8151

Contract: TransitStation 0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $0
Activity: 3,690 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28#code)

Why this severity: A real order passes today and reverts under EIP-8151 with its sender's limit; whoever sets the limit can raise it.

What happens: TransitStation checks a backend-signed quote with ECDSA on every order and gives that recovery all remaining gas. One real order, sent through the LI.FI diamond with a 645,202 gas limit, passes today and reverts under EIP-8151, which raises the recovery's price.

What the team can do: Have the apps and senders that submit orders reaching this station re-estimate their gas limits under EIP-8151.

Evidence:
- [_verifyAndCollect](https://etherscan.io/address/0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28#code) recovers the quote signature with ECDSA and requires the stored quoteSigner.
- [This order](https://etherscan.io/tx/0xc34c14ecdf1fd6759b5955175a1129fb81fb3b177d0dd0ac78531f0bcb3937b5) passes today and reverts under EIP-8151 with its 645,202 gas limit.
