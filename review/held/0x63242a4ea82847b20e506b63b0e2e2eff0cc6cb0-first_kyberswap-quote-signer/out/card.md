[LOW] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
KyberSwap executor trusts ECDSA quote signers its admin can revoke

Contract: unnamed 0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0 · project kyberswap
Found by: top-callers-classification · Trusts one operator's signing key to move value; a quantum computer could forge that key.
Holds in ETH and priced tokens: $0
Activity: 100 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xfc0f2df2614d0de542805849c0a1905dc417b15ff306a72c9656c4016a7da98d.sol)

Why this severity: LOW: the default admin, one live account, can revoke the signer role by a call; the executor holds only dust.

What happens: Anyone can call the executor's callBytes; before acting on a quote it checks a deadline, a rate bound and an ECDSA signature by a signer-role holder, with no ERC-1271 path. A quantum attacker who recovers a signer key can sign quotes it accepts, until the admin revokes that key's role.

What the team can do: Revoke SIGNER_ROLE from ECDSA keys and grant it only to a post-quantum signer, or retire this executor.

Evidence:
- The [runtime code](https://etherscan.io/address/0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0#code) calls the ecrecover precompile and has no isValidSignature.
- [revokeRole](https://etherscan.io/address/0x63242a4ea82847b20e506b63b0e2e2eff0cc6cb0#code) succeeds from the default admin and reverts from any other caller.
