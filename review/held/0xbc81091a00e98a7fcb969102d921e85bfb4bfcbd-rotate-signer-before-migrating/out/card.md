[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Unused oracle: ECDSA validators whose accounts take real code stop counting

Contract: unnamed 0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd#code)

Why this severity: Nothing breaks unless an ECDSA validator moves to real code; the ward can replace that key, and none is set today.

What happens: This price oracle takes an update signed by a quorum of stored ECDSA validators, or one Schnorr signature of stored validator keys. An ECDSA validator whose account takes real code stops counting; Schnorr keys and EIP-7702 delegations still work. No validator is set and no update was ever accepted.

What the team can do: Replace an ECDSA validator through the ward, or add its key to the Schnorr set, before its account takes real code.

Evidence:
- The [verified source](https://eth.blockscout.com/address/0xbc81091a00e98a7fcb969102d921e85bfb4bfcbd?tab=contract) recovers each ECDSA signer with ecrecover and requires it to be the stored validator for its id.
