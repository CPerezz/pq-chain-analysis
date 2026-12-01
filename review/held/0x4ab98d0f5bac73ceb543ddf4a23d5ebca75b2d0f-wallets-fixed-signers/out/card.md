[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Ownbit multisig wallet locks its USDT once all owners take real code

Contract: OwnbitMultiSig 0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $987, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f#code)

Why this severity: Only ECDSA signatures from three fixed owners move funds; the wallet locks once none can still sign.

What happens: This wallet pays out when enough of its three fixed owners sign with ECDSA; spend() never checks who calls it. All three owners have been inactive over a year, so today just one signature suffices; funds lock only once all three owner accounts take real code.

What the team can do: Because inactivity already dropped the required signatures to one, move the USDT out before all three owners take real code.

Evidence:
- [spend()](https://etherscan.io/address/0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f#code) requires getRequiredWithoutInactive() distinct ECDSA signatures and never reads msg.sender.
- [getRequiredWithoutInactive()](https://etherscan.io/address/0x4ab98d0f5bac73ceb543ddf4a23d5ebca75b2d0f#code) returns 1: all three owners passed MAX_INACTIVE_TIME without a fresh signature.
