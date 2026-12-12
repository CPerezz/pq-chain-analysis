[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Identity owners whose accounts take real code lose signed DID updates

Contract: EthereumDIDRegistry 0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc#code)

Why this severity: Signed updates stop for an owner that moves to real code; that owner still makes them by direct call.

What happens: This registry lets an identity's owner change its owner, delegates and attributes by direct call or by an ECDSA signature anyone may submit. An owner whose account takes real code loses the signed path; an EIP-7702 delegation keeps it. Direct calls still work.

What the team can do: Tell identity owners that once their accounts take real code, signed updates fail and they must send changes by direct call.

Evidence:
- [checkSignature](https://etherscan.io/address/0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc#code) recovers the signer with ECDSA and reverts with bad_signature unless it is the identity's owner.
- The [direct functions](https://etherscan.io/address/0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc#code) make the same five changes when the caller is the identity's owner, with no signature.
