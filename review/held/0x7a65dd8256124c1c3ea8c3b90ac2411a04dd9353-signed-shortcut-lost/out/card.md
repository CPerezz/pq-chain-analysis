[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Vote-escrowed UB holders whose accounts take real code lose signed delegation

Contract: unnamed 0x7a65dd8256124c1c3ea8c3b90ac2411a04dd9353
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 26 transactions in 90 days
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0x7a65dd8256124c1c3ea8c3b90ac2411a04dd9353#code)

Why this severity: Only a way of signing is lost: a holder with real code can still delegate votes by a direct call.

What happens: This upgradeable voting token lets a holder delegate votes by an ECDSA signature or by calling delegate directly; the signed path has no pause. Under EIP-8151 a holder whose account takes real code loses the signed form only; an EIP-7702 delegation keeps working.

What the team can do: Tell holders whose accounts will take real code to delegate their votes with delegate, since delegateBySig stops working for them.

Evidence:
- The [implementation's code](https://etherscan.io/address/0xe5bd4b8802ce25c696537c5af7b92d150dbf4a91#code) makes the address recovered in delegateBySig the delegator and asks no ERC-1271; delegate uses the caller.
