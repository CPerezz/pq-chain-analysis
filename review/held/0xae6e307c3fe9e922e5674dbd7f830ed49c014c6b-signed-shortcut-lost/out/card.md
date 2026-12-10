[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
CREDI holders whose accounts take real code lose permit and signed transfers

Contract: CredefiToken 0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds
Activity: 3,191 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b#code)

Why this severity: Only the signed shortcut is lost: approve and transfer stay open to the holder's own account.

What happens: The CREDI token lets holders approve by signed permit and move tokens by a signed transfer authorization, both checked with ECDSA against the holder. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and approve and transfer still work.

What the team can do: Before moving an account to real code, plan to call approve and transfer directly; signed permits stop counting.

Evidence:
- [_validateSignedData](https://etherscan.io/address/0xae6e307c3fe9e922e5674dbd7f830ed49c014c6b#code) recovers the signer with ecrecover and requires it to equal the holder; there is no ERC-1271 path.
