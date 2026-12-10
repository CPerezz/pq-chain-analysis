[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Pool share permits stop working for holders whose accounts take real code

Contract: FlashLoanV1Pool 0x0055bcbd1eec6ba8a796874894aa61486e5be6c1
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0055bcbd1eec6ba8a796874894aa61486e5be6c1#code)

Why this severity: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.

What happens: This flash loan pool for NBOT issues shares that holders can approve by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Today its only shares are the 1,000 units locked at the zero address.

What the team can do: Tell share holders to approve spenders directly, not by permit, once their accounts take real code.

Evidence:
- [permit](https://etherscan.io/address/0x0055bcbd1eec6ba8a796874894aa61486e5be6c1#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.
