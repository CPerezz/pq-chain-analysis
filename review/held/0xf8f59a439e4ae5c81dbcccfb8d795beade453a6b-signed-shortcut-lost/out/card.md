[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Trading bot's signed entry refuses listed senders whose accounts take real code

Contract: unnamed 0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 53 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b#code)

Why this severity: Only the signed entry needs a signature; listed senders keep the unsigned entry, so nothing is locked.

What happens: This unverified trading contract lets allow-listed senders run a trade through two entries; one also needs the sender's own ECDSA signature. A sender whose account takes real code fails that check; the unsigned entry, used in the latest call, keeps working. Both entries work today.

What the team can do: Send trades through the unsigned entry for any listed sender that moves its account to real code.

Evidence:
- [The deployed code](https://etherscan.io/address/0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b#code) recovers the sender's signature in the signed entry and requires it to be the transaction's sender.
- [The latest call](https://etherscan.io/tx/0xdb2c2db654766be7e423e89bc0902de992476a08458c1474f663ffdbe1d402a3) uses the unsigned entry from a listed sender and succeeds.
