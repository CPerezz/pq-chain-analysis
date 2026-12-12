[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
namko token holders whose accounts take real code lose permit

Contract: __Token__ 0x8b7933181d57f4323d24ab43a402e94abe677606
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' and the operator's (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8b7933181d57f4323d24ab43a402e94abe677606#code)

Why this severity: A holder loses permit only after moving its account to real code, and it can still call approve.

What happens: The namko (nam) token lets a holder set an allowance by a direct approve call or by an ECDSA-signed permit, which is open today. A holder whose account takes real code can no longer use permit and keeps approve; an EIP-7702 delegation keeps permit working.

What the team can do: Tell holders whose accounts will take real code to approve spenders with a direct approve call instead of permit.

Evidence:
- [permit](https://etherscan.io/address/0x8b7933181d57f4323d24ab43a402e94abe677606#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x8b7933181d57f4323d24ab43a402e94abe677606#code) sets the caller's allowance for a spender with no signature.
