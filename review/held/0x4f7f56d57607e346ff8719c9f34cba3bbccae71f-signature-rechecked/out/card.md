[CRITICAL] Breaks when another party migrates · confirmed  (as of 2026-11-18)
Celer ledger peers moving to real code can void co-signed channel states

Contract: CelerLedger 0x4f7f56d57607e346ff8719c9f34cba3bbccae71f · project celer-network
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 6 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x4f7f56d57607e346ff8719c9f34cba3bbccae71f#code)

Why this severity: A peer that relied on a co-signed state loses what it was paid, and nobody can change the ledger.

What happens: Celer's ledger settles a payment channel from a state both peers signed with ECDSA; one peer alone can start a settlement from the empty state. A payer that starts a settlement and then moves its account to real code voids the newer co-signed state, so the old balances are paid.

What the team can do: Have peers snapshot or settle their channels' latest co-signed states before EIP-8151 activates.

Evidence:
- [intendSettle](https://etherscan.io/address/0x4f7f56d57607e346ff8719c9f34cba3bbccae71f#code) needs ECDSA signatures that recover to both peers for any non-empty state.
- [confirmSettle](https://etherscan.io/address/0x4f7f56d57607e346ff8719c9f34cba3bbccae71f#code) pays the stored balances from the channel wallet (about 383 ETH) after the deadline with no signature.
