[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three spend wallet locks once two of its fixed owners take real code

Contract: unnamed 0x8a996346c16619398c1f229c55c65aa7a84e77c8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $22,584, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xc1eb652889732907420adb39143d5af7cf3f79f58df2c09380735a273babaa39.sol)

Why this severity: Nothing replaces an owner; funds must move out before a second of its three owners takes real code.

What happens: This wallet pays an ETH or token transfer once two different owners of its three fixed owners sign it with ECDSA. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so two owners taking real code lock it.

What the team can do: Move this wallet's funds to a wallet with replaceable signers before two of its three owners' accounts take real code.

Evidence:
- [A real spend](https://etherscan.io/tx/0x9ad622d70b68aec9c2e0c1757491beab5851c0480ec296070e5c520e9fedba3b) on this wallet recovered two of its stored owners.
- [The wallet](https://etherscan.io/address/0x8a996346c16619398c1f229c55c65aa7a84e77c8) holds 12.5 ETH; [its deployment](https://etherscan.io/tx/0xa15fa0ec0ec2746b8db767ab70fc1e83ac14b49743a04bf6e105ce343b995d25) set three owners, none holding code.
