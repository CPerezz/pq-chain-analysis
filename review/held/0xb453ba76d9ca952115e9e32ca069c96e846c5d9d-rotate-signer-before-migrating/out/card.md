[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FoxConnect signer must rotate its key before its account takes real code

Contract: FoxConnect 0xb453ba76d9ca952115e9e32ca069c96e846c5d9d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 8 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb453ba76d9ca952115e9e32ca069c96e846c5d9d#code)

Why this severity: Signed batches stop passing if the signer's account takes real code; the owner can replace the signer first.

What happens: FoxConnect runs a signed batch token transfer only if the signature recovers, with ECDSA, to the stored signer. A signer whose account takes real code stops matching. The owner can replace the signer. At the block no batch operator is listed, so the path is dormant until the owner adds one.

What the team can do: Replace the signer with setSignerAddress before the signer's account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [multiSend](https://etherscan.io/address/0xb453ba76d9ca952115e9e32ca069c96e846c5d9d#code) recovers the signature and requires it to equal the stored signer.
