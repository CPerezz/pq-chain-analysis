[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Relayer wallet: the key keeps calling directly once its account takes real code

Contract: unnamed 0xc8ad251244575bfbe7dad9475014d0e20d40cff1 · deployed by Ethane.app: Relayer 1
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $111, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x71790ba2157000c44aaa95e9ec7807c409d6a0766daacec656bacad2f8703668.sol)

Why this severity: A direct call from the key skips the signature entirely; real code on the key only breaks the relayed path.

What happens: This clone delegatecalls a shared implementation that checks an ECDSA signature against a stored key before paying out with value. A call from the key itself skips that check and the deadline, jumping straight into the payout loop; only a relayed call still needs a signature.

What the team can do: Holder of key 0xadc9…5bb5: submit directly once your account has real code; relayed/signed submissions will stop.

Evidence:
- [The implementation](https://etherscan.io/address/0x938097d831678e93f3a1608b74d08b5a434e5d83#code) jumps to 0x617, right past the recovery and nonce write, when CALLER equals the stored key.
- [The key](https://etherscan.io/address/0xadc961647d940c4c49ac25c8aae3b026fa055bb5) is packed with nonce 2 in storage, holds no code, and has sent 2 transactions.
