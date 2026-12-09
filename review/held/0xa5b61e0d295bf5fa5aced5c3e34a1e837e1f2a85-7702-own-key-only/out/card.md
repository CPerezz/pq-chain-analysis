[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Account's batch logic accepts only its own key once it takes real code

Contract: unnamed 0xa5b61e0d295bf5fa5aced5c3e34a1e837e1f2a85
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $17, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x9d84c6044916078cd445562e4f7f4d711bcb5661#code)

Why this severity: Works as an EIP-7702 delegation; as real code its own signatures stop counting and its ETH is locked.

What happens: This account delegates to batch-call logic that runs a batch when the signature recovers to the account itself and approves messages the same way. As a delegation this keeps working. If the account takes this logic as real code, its signatures stop counting and the ETH it holds is locked.

What the team can do: Keep the EIP-7702 delegation, or move the ETH out, before this account takes real code.

Evidence:
- [execute](https://etherscan.io/address/0x9d84c6044916078cd445562e4f7f4d711bcb5661#code) requires the recovered signer to equal the account's own address.
