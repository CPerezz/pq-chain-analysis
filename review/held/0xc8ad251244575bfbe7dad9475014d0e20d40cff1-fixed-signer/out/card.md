[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Minimal relayer wallet locks its funds once its one fixed key gets real code

Contract: unnamed 0xc8ad251244575bfbe7dad9475014d0e20d40cff1 · deployed by Ethane.app: Relayer 1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $111, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x71790ba2157000c44aaa95e9ec7807c409d6a0766daacec656bacad2f8703668.sol)

Why this severity: Works until the key moves to real code; the key cannot be replaced and every payout still needs its ECDSA signature.

What happens: This clone delegatecalls a shared implementation that checks an ECDSA signature against one key packed in its own storage, then calls out with value. A direct call from the key still needs that signature, only skipping the deadline; with real code no signature recovers, so no one can pay out.

What the team can do: Holder of key 0xadc9…5bb5: sweep this clone's funds while the key is still a plain EOA.

Evidence:
- [The clone](https://etherscan.io/address/0xc8ad251244575bfbe7dad9475014d0e20d40cff1#code) delegatecalls 0x938097d8…5d83, whose only STATICCALL is the ecrecover precompile forwarding all gas.
- [The key](https://etherscan.io/address/0xadc961647d940c4c49ac25c8aae3b026fa055bb5) is packed with nonce 2 in storage, holds no code, and has sent 2 transactions.
