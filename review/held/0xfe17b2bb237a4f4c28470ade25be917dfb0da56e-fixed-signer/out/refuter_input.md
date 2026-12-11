# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Trading contract's fixed signer key fails if its account takes real code

Contract: unnamed 0xfe17b2bb237a4f4c28470ade25be917dfb0da56e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 8 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xfe17b2bb237a4f4c28470ade25be917dfb0da56e#code)

Why this severity: Breaks only if its one signer moves its account to real code; the key is a constant and cannot be replaced.

What happens: This contract runs Uniswap v4 trades and withdrawals on orders signed by one key written into its code. If that key's account takes real code, the contract rejects its orders; the EIP-7702 delegation it has today keeps working.

What the team can do: Deploy a new contract with a new signer before the signer's account takes real code; this one's signer cannot be replaced.

Evidence:
- In the [contract's bytecode](https://etherscan.io/address/0xfe17b2bb237a4f4c28470ade25be917dfb0da56e#code) the recovered signer is compared with a constant address, with no ERC-1271 fallback.
- This [signed withdrawal](https://etherscan.io/tx/0x5e26205cc9097ca2929a836cdb035efecbe5f1abb1d34ee713f06b1334b135ba) succeeds today and reverts when the signer has real code.

# Sentences of What happens

- what-1: This contract runs Uniswap v4 trades and withdrawals on orders signed by one key written into its code.  (checks: owner-cmp, recover, tx-withdraw, tx-trade)
- what-2: If that key's account takes real code, the contract rejects its orders; the EIP-7702 delegation it has today keeps working.  (checks: replay-code, replay-delegated, signer-delegated, no-1271)

# Other parts and their checks

- evidence-1: checks owner-cmp, recover, no-1271
- evidence-2: checks tx-withdraw, replay-code
- justification: checks owner-cmp, owner-call, signer-delegated
- action: checks owner-cmp, owner-call
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level executed

# The author's checks, as run

- [ok] owner-cmp: the recovered address is compared with the constant 0x4c078f5c...58d5 and the order is refused on mismatch
    {"bytecode": "0xfe17b2bb237a4f4c28470ade25be917dfb0da56e", "has": "7f0000000000000000000000004c078f5c6d8ae27109385dec542e21781d4f58d5169116036104c557"}
    found: present in 10,654 bytes
- [ok] recover: the code calls the ecrecover precompile with all remaining gas
    {"bytecode": "0xfe17b2bb237a4f4c28470ade25be917dfb0da56e", "has": "60015afa"}
    found: present in 10,654 bytes
- [ok] owner-call: the contract's owner constant is the signer key
    {"call": "0xfe17b2bb237a4f4c28470ade25be917dfb0da56e", "fn": "OWNER()(address)", "is": "0x4c078f5c6d8AE27109385DEc542e21781d4F58D5"}
    found: 0x4c078f5c6d8ae27109385dec542e21781d4f58d5
- [ok] signer-delegated: the signer is an account with an EIP-7702 delegation, not real code
    {"code": "0x4c078f5c6d8ae27109385dec542e21781d4f58d5", "is": "delegation", "target": "0x595481d5e74cf6c8c6c7d1db8889f0cf0cc66b63"}
    found: delegation, 23 bytes, delegated to 0x595481d5e74cf6c8c6c7d1db8889f0cf0cc66b63
- [ok] no-1271: the contract never asks a signer through ERC-1271
    {"selector": "0xfe17b2bb237a4f4c28470ade25be917dfb0da56e", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] tx-withdraw: a signed order sent by a relayer succeeded
    {"tx": "0x5e26205cc9097ca2929a836cdb035efecbe5f1abb1d34ee713f06b1334b135ba", "to": "0xfe17b2bb237a4f4c28470ade25be917dfb0da56e", "ok": true}
    found: block 26,428,852, to 0xfe17b2bb237a4f4c28470ade25be917dfb0da56e, succeeded
- [ok] replay-code: under EIP-8151 with real code at the signer, the same order reverts
    {"replay": "0x5e26205cc9097ca2929a836cdb035efecbe5f1abb1d34ee713f06b1334b135ba", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replay-delegated: under EIP-8151 with an EIP-7702 delegation at the signer, the order still succeeds
    {"replay": "0x5e26205cc9097ca2929a836cdb035efecbe5f1abb1d34ee713f06b1334b135ba", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
- [ok] tx-trade: a signed trade order (0x60b9af76) sent by a relayer succeeded and swapped in a Uniswap v4 pool
    {"tx": "0x156ccb11930b2df65418e68dcf4ac4cf3c1fbc6b10a44e423d4244de1bdb04e9", "to": "0xfe17b2bb237a4f4c28470ade25be917dfb0da56e", "ok": true}
    found: block 26,428,478, to 0xfe17b2bb237a4f4c28470ade25be917dfb0da56e, succeeded
