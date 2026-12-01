[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
A lottery game's fixed 3,000-gas recovery stops its pending draw for good

Contract: Game 0x7409a88f44ac96cfae981f444d377b025002906a
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $2, users' and the operator's
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x7409a88f44ac96cfae981f444d377b025002906a#code)

Why this severity: A literal 3,000-gas call, no proxy, no setter: nothing live restores the proof check.

What happens: A lottery round is open and waiting on a 3,000-gas proof check; EIP-8151 fails it, so the pending draw can never complete and bets only refund. Its sender 0x00004242bda3…7af2e, silent since 2021, and Provable's two known senders, silent since early 2022, are unregistered; the admin can register one.

What the team can do: Call getFund to pay out and settle owed prizes; give the signature check all gas in new games.

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x7409a88f44ac96cfae981f444d377b025002906a#code#L1230) calls address 1 with a constant 3,000 gas.
- [__callback](https://etherscan.io/address/0x7409a88f44ac96cfae981f444d377b025002906a#code#L1951) requires the lottery proof to pass before it can pick a winner.
