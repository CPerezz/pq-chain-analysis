# The card, as a reader sees it

[HIGH] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
PrivateDEX deposits rest on BN254 proofs a quantum attacker could forge

Contract: unnamed 0xc434c6f25ed88f5365465bd6ff9bf04d1d944500
Found by: top-callers-classification · Uses elliptic-curve maths for randomness or group signatures; a quantum computer could pick the result or sign for the group.
Holds in ETH and priced tokens: $4, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0x2b4cbbd2b55836c723ccbf74afa1c7226a290990d47cca4ca85e1fed1743ac5e.sol)

Why this severity: The proof library is fixed in code with no proxy; the owner only edits a whitelist, so only a redeploy fixes it.

What happens: This PrivateDEX releases a token deposit to any address on a Schnorr-style proof over BN254 curve points, checked with the curve add and multiply precompiles. A quantum attacker who solves a deposit's discrete log can produce such a proof and withdraw that deposit.

What the team can do: Redeploy with a post-quantum ownership proof and ask depositors to withdraw from this contract.

Evidence:
- [Runtime code](https://etherscan.io/address/0xc434c6f25ed88f5365465bd6ff9bf04d1d944500#code) matches verified PrivateDEX 0xa88bead2 except the linked library, whose code is the same.
- [VerifyProof](https://etherscan.io/address/0xa88bead2811b26b5d01c8dc8ba0db1b26516735a#code) checks R + e*B == z*A on BN254 before WithdrawERC20 pays out.

# Sentences of What happens

- what-1: This PrivateDEX releases a token deposit to any address on a Schnorr-style proof over BN254 curve points, checked with the curve add and multiply precompiles.  (checks: same, lib, add, mul, w-verify, w-pay, vp)
- what-2: A quantum attacker who solves a deposit's discrete log can produce such a proof and withdraw that deposit.  (checks: vp)

# Other parts and their checks

- evidence-1: checks same, lib, libsame
- evidence-2: checks vp, w-verify, w-pay
- justification: checks lib, no-proxy, sel-wl, owner
- action: checks owner, no-proxy
- pattern PQ-11, severity HIGH, impact funds-loss, evidence level bytecode

# The author's checks, as run

- [ok] same: the address holds 16,408 bytes of code, the length of verified PrivateDEX 0xa88bead2
    {"code": "0xc434c6f25ed88f5365465bd6ff9bf04d1d944500", "is": "contract", "bytes": 16408}
    found: contract, 16,408 bytes
- [ok] lib: the CryptoCore library address is a constant in the code
    {"bytecode": "0xc434c6f25ed88f5365465bd6ff9bf04d1d944500", "has": "7304987ab8465ff6c5d4f803a5adc6638ea69316bd"}
    found: present in 16,408 bytes
- [ok] libsame: the verified twin's library has the same size as this address's library
    {"code": "0x90d1cc5a022f8a372f70de307450034de2fe796e", "is": "contract", "bytes": 1987}
    found: contract, 1,987 bytes
- [ok] add: the library staticcalls ecAdd (precompile 6)
    {"bytecode": "0x04987ab8465ff6c5d4f803a5adc6638ea69316bd", "has": "60066107cf195a01fa"}
    found: present in 1,987 bytes
- [ok] mul: the library staticcalls ecMul (precompile 7)
    {"bytecode": "0x04987ab8465ff6c5d4f803a5adc6638ea69316bd", "has": "60076107cf195a01fa"}
    found: present in 1,987 bytes
- [ok] vp: VerifyProof requires R + e*B == z*A on BN254
    {"source": "0xa88bead2811b26b5d01c8dc8ba0db1b26516735a", "file": "solidity/libs/CryptoCore.sol", "lines": [85, 89], "has": "tmp = BN254.mul(D.A, p.z);"}
    found: solidity/libs/CryptoCore.sol lines 85-89: p0 = BN254.mul(D.B, e); p0 = BN254.pointAdd(p.R, p0); tmp = BN254.mul(D.A, p.z); require(BN254.equals(p0, tmp) == true);
- [ok] w-verify: WithdrawERC20 checks the proof
    {"source": "0xa88bead2811b26b5d01c8dc8ba0db1b26516735a", "file": "solidity/PrivateDEX.sol", "line": 500, "has": "CryptoCore.VerifyProof(D, p, messageHashed);"}
    found: solidity/PrivateDEX.sol lines 500-500: CryptoCore.VerifyProof(D, p, messageHashed);
- [ok] w-pay: then pays the tokens to the address named in the call
    {"source": "0xa88bead2811b26b5d01c8dc8ba0db1b26516735a", "file": "solidity/PrivateDEX.sol", "line": 502, "has": "IERC20(addrContract).safeTransfer(addr, nTokens);"}
    found: solidity/PrivateDEX.sol lines 502-502: IERC20(addrContract).safeTransfer(addr, nTokens);
- [ok] sel-wl: the owner's function manages the token whitelist
    {"selector": "0xc434c6f25ed88f5365465bd6ff9bf04d1d944500", "fn": "AddContractToWhitelist(address)"}
    found: 0x3778431d present
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0xc434c6f25ed88f5365465bd6ff9bf04d1d944500", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] owner: the owner is the deployer account
    {"call": "0xc434c6f25ed88f5365465bd6ff9bf04d1d944500", "fn": "owner()(address)", "is": "0x8a462a861e34939157c61d478e959dc18152fc2e"}
    found: 0x8a462a861e34939157c61d478e959dc18152fc2e
