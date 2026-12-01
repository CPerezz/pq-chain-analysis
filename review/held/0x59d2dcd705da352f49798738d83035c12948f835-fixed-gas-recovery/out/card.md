[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
A dice and lottery game's fixed 3,000-gas recovery stops every draw for good

Contract: Game 0x59d2dcd705da352f49798738d83035c12948f835
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $4, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x59d2dcd705da352f49798738d83035c12948f835#code)

Why this severity: The gas is a literal in code, with no proxy and no setter; no live path restores the proof check itself.

What happens: A bet or lottery round here settles only once a 3,000-gas ecrecover checks Provable's randomDS proof; EIP-8151 breaks that, though the owner can still pull the ETH out. Provable's senders are unregistered, silent since 2022; a third answered here, also unregistered; the admin can re-register one.

What the team can do: Call getFund to refund the 0.002 ETH; deploy new games on code that gives the signature check all gas.

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x59d2dcd705da352f49798738d83035c12948f835#code#L1230) calls address 1 with a constant 3,000 gas.
- [getFund](https://etherscan.io/address/0x59d2dcd705da352f49798738d83035c12948f835#code#L1921) lets the owner transfer any amount out, no proof involved.
