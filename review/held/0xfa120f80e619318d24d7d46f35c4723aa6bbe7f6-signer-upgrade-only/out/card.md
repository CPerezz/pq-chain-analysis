[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Subscription tickets stop if the ticket signer's account takes real code

Contract: AdminUpgradeabilityProxy 0xfa120f80e619318d24d7d46f35c4723aa6bbe7f6
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $701, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519#code)

Why this severity: Breaks only if the ticket signer's account takes real code; that same account is the proxy admin and can upgrade first.

What happens: This subscription contract accepts a new subscription, a plan change or an extension only with a ticket signed by its ticket signer, set once at setup. If that signer's account takes real code these calls revert until an upgrade; a 7702 delegation keeps working. Unsubscribe, withdraw need no ticket.

What the team can do: Before account 0x69cf…402e takes real code, use its proxy admin role to upgrade to code that can replace the ticket signer, then replace it.

Evidence:
- [_validateTicket](https://etherscan.io/address/0x5f92a7a57d36008fb4af2583de2cf0b4b74c5519#code) recovers the signer with ecrecover and reverts unless it is the stored ticket provider.
- The [ticket signer](https://etherscan.io/address/0x69cf20bc28fbc0632f95529e4410a0c2ba25402e) has no code and is also this proxy's admin, which can call upgradeTo.
