[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
EthLottery's fixed 3,000-gas recovery stops every draw for good

Contract: EthLottery 0x47414a04f29930c8e1c10f0b4791a9ddf3836efd
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $50, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x47414a04f29930c8e1c10f0b4791a9ddf3836efd#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: EthLottery credits the prize only from an Oraclize callback whose proof is checked by signature recovery. That recovery gets a fixed 3,000 gas, so under EIP-8151 every proof fails and the 0.0276 ETH of lottery 1's tickets stays locked. The oracle's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x47414a04f29930c8e1c10f0b4791a9ddf3836efd#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x47414a04f29930c8e1c10f0b4791a9ddf3836efd#code) reverts on a failed proof; withdraw pays only credited amounts.
