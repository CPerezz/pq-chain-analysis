[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
A dice game's fixed 3,000-gas recovery turns every bet into a refund for good

Contract: Game 0x47ff79b11cb1470329567360a9e065587d956ba3
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $3, users' and the operator's
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x47ff79b11cb1470329567360a9e065587d956ba3#code)

Why this severity: A literal 3,000-gas call, no proxy, no setter: nothing live restores the proof check.

What happens: Bets settle when a 3,000-gas ecrecover checks Provable's proof; under EIP-8151 it fails, so every bet only refunds its stake. Its sender 0x00004242712d…69ab, silent since 2021, and Provable's two known senders, silent since early 2022, are unregistered; the admin can register one.

What the team can do: Call getFund to pay out and settle owed prizes; give the signature check all gas in new games.

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x47ff79b11cb1470329567360a9e065587d956ba3#code#L1230) calls address 1 with a constant 3,000 gas.
- [__callback](https://etherscan.io/address/0x47ff79b11cb1470329567360a9e065587d956ba3#code#L1941) pays the stake back when the proof check fails, instead of drawing.
