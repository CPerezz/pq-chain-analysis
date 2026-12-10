[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Relayed token transfers can run out of gas once signature checks cost more

Contract: unnamed 0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $0
Activity: 3,546 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100#code)

Why this severity: A real relayed transfer fails under EIP-8151 with nobody migrating; whoever sends it sets its gas limit.

What happens: Relayers submit users' signed token transfers here; the contract checks each signature with ECDSA, or by ERC-1271 when the signer has real code. A real relayed USDC transfer that succeeds today fails under EIP-8151 with nobody migrating; the check is given all remaining gas.

What the team can do: Re-estimate the gas limit of relayed transfers under EIP-8151 pricing before activation, and keep a margin above it.

Evidence:
- This [relayed USDC transfer](https://etherscan.io/tx/0x603246d35bfbf58963fa53fe94ddb912cbe9002bc8981e9bb191d1752f2163e6) succeeds today and reverts when replayed under EIP-8151, also with an EIP-7702 delegation at the signer.
- The [contract code](https://etherscan.io/address/0xd00e17bfdc40d4bc9e54befd6f646c3e66a50100#code) calls the recovery precompile with all remaining gas, and asks ERC-1271 when the signer has real code.
