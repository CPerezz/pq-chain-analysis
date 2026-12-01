[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
EtherFlip's fixed 3,000-gas recovery means no flip can pay out after EIP-8151

Contract: EtherFlip 0xe5a04d98538231b0fab9aba60cd73ce4ff3039df
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $1,359,029, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code)

Why this severity: The 3,000 gas given to the signature check is a constant in the code, and the contract has no proxy or upgrade path.

What happens: EtherFlip pays a flip only if Provable's proof recovers with a fixed 3,000 gas. Under EIP-8151 every proof fails and each bet is refunded; the owner can still move its 753 ETH. Provable's two known callback senders, silent since early 2022, are unregistered today; its admin can register one.

What the team can do: Close betting with updateMaxMinComparables (a maximum below the minimum) before EIP-8151 activates, since after it no flip can pay out.

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code) refunds the bet when the proof fails; only a passed proof pays a win.
- [refundTransfer](https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code) lets the owner, an account with no code, send any amount of ETH without a signature.
