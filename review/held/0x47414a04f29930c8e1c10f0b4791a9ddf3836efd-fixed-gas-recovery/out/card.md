[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
EthLottery's fixed 3,000-gas recovery stops every draw for good

Contract: EthLottery 0x47414a04f29930c8e1c10f0b4791a9ddf3836efd
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $50, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x47414a04f29930c8e1c10f0b4791a9ddf3836efd#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: EthLottery's prize callback checks its Oraclize proof with a 3,000-gas recovery. Under EIP-8151 every proof fails and lottery 1's 0.0276 ETH stays locked. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x47414a04f29930c8e1c10f0b4791a9ddf3836efd#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x47414a04f29930c8e1c10f0b4791a9ddf3836efd#code) reverts on a failed proof; withdraw pays only credited amounts.
