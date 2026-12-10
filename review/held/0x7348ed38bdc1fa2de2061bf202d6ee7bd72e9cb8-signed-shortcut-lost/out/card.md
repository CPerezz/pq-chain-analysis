[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Signed token transfers stop for holders whose accounts take real code

Contract: unnamed 0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 1,713 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8#code)

Why this severity: Only the signed transfer is lost; holders keep their tokens and an EIP-7702 delegation keeps working.

What happens: It moves a holder's approved tokens when the holder signs the token, recipient, amount and next nonce with ECDSA. A holder whose account takes real code can no longer sign here; an EIP-7702 delegation keeps working, and the holder can still move its tokens with the token itself.

What the team can do: Tell holders who sign transfers here to send tokens with the token itself once their accounts take real code.

Evidence:
- The [contract's code](https://etherscan.io/address/0x7348ed38bdc1fa2de2061bf202d6ee7bd72e9cb8#code) recovers the signer with ECDSA, reverts with "bad signature" unless it is the holder, then calls transferFrom.
- A [real transfer](https://etherscan.io/tx/0xac86664643531ac0fef17671a724aded171315635c8f7739ef9b2e4743db7759) of USDT succeeds today and under the change, and reverts when the holder's account has real code.
