[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
2-of-3 wallet with fixed signers locks once all three move to real code

Contract: unnamed 0xe4d6dc6f51a952216be259c8fbe3221f677be25e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $5, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xe4e31fcdb3fbaa0368af8fcc8c90fe1aec97d45c82896e9103a942ab2eb203a8.sol)

Why this severity: A signer with real code can still call; funds lock only once all three signers have real code.

What happens: This wallet pays out when one of its three fixed signers calls it and a second signer's ECDSA signature approves. A signer with real code can still call, but is no longer recovered as the second signer; a delegation keeps working. Once all three have real code, its ETH locks.

What the team can do: Have two signers send the ETH to a wallet whose signers can change before the third signer's account takes real code.

Evidence:
- [The wallet's code](https://etherscan.io/address/0xe4d6dc6f51a952216be259c8fbe3221f677be25e#code) checks the caller is a signer and recovers a second, different signer with ecrecover.
- [A signed spend](https://etherscan.io/tx/0x657b1815a3a5bf49076461cd32d9bbfcdd5d3795e20847d6d24b9c47822f619e) on this wallet succeeded.
