[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Vault owners whose accounts take real code lose signed automation orders

Contract: PrivateVaultAutomator 0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 3,726 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089#code)

Why this severity: Works until a vault owner moves to real code; that owner then loses automation but still calls the vault directly.

What happens: Operators of this automator run a multicall on a user's vault when the vault owner signed an order or allowance with ECDSA. An owner whose account takes real code stops passing that check; an EIP-7702 delegation keeps working. The owner can still call the vault directly.

What the team can do: Ask vault owners to call their vault directly before their account takes real code, or accept ERC-1271 approvals from them.

Evidence:
- [executeMulticallWithUserOrder](https://etherscan.io/address/0x0fb6e8ecd8ca55c79122f4e114fb46afe1924089#code) requires the order's ECDSA signer to equal the vault's owner.
- An operator [ran a multicall](https://etherscan.io/tx/0xd68df703826129327d463de35743d067fbe02c8c72cb9647bc54bfa33fee5831) under an agent allowance signed by its vault's owner, who can also call that vault directly.
