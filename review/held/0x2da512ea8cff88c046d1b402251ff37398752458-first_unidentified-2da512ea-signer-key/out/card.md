[MEDIUM] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Market-maker Safe's fallback handler trusts one forgeable ECDSA key

Contract: unnamed 0x2da512ea8cff88c046d1b402251ff37398752458
Found by: top-callers-classification · Trusts one operator's signing key to move value; a quantum computer could forge that key.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 43,476 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xec5b97cf6af5d05d9ea0f9a5778479c94685b4e015e091420e2300d22c1e7efb.sol)

Why this severity: The handler's own code has no ERC-1271 fallback; MEDIUM, only a new handler deployment fixes it.

What happens: The handler holds nothing; the Safe it serves holds Permit2 approvals for unlimited WETH and USDC. It recovers the signer with ECDSA and checks a mapping of authorised addresses, with no ERC-1271 fallback. Whoever forges the authorised key can sign Permit2 transfers that pull the Safe's tokens.

What the team can do: Deploy a fallback handler with post-quantum verification and point the Safe at it with setFallbackHandler.

Evidence:
- The [contract](https://etherscan.io/address/0x2da512ea8cff88c046d1b402251ff37398752458#code) recovers the signer with ECDSA, looks it up in a mapping, and returns the ERC-1271 magic value only when it is marked authorised.
- The [Safe](https://etherscan.io/address/0xb7131fc8cdc43060a6210257f537dba5fcae6aed) stores this contract as its fallback handler and lets Permit2 spend all of its WETH and USDC.
- setSigner is gated to a [2-of-3 Safe](https://etherscan.io/address/0x11f0d0818aa278cce4b1c42240772ee48f4260cd), not a single EOA.
