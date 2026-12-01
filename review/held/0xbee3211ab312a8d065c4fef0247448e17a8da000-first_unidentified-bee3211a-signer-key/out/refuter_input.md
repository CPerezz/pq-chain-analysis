# The card, as a reader sees it

[LOW] Forgeable by a quantum computer · candidate  (as of 2026-11-18)
Market maker's signer key could be forged by a quantum computer

Contract: unnamed 0xbee3211ab312a8d065c4fef0247448e17a8da000
Found by: top-callers-classification · Trusts one operator's signing key to move value; a quantum computer could forge that key.
Holds in ETH and priced tokens: $10,419,984, the operator's own
Activity: 435,657 transactions in 90 days
Upgradeable: yes
Code: decompiled (code/0x584580c37e7bc6056aded08ac4938178fbab186363d4c9c5a6455dedd8c47a29.sol)

Why this severity: A forged signer key lets Permit2 pull the tokens; LOW, the live owner alone can swap the signer.

What happens: The contract holds about 1,691 WETH, 1.91M USDC and 4.66M USDT and lets Permit2 spend all three. It approves any hash signed with the ECDSA key of its signer 0xe9f191c0…, an account without code. Whoever forges that key can sign Permit2 transfers that take these tokens.

What the team can do: Set the signer to a contract with no ECDSA key that checks a post-quantum signature through ERC-1271.

Evidence:
- The [implementation](https://etherscan.io/address/0xe89e1c84076dbd917f6d71608db579d3f4995487#code) checks isValidSignature against the stored signer, by ECDSA first and ERC-1271 second.
- The [contract](https://etherscan.io/address/0xbee3211ab312a8d065c4fef0247448e17a8da000) stores signer 0xe9f191c0… and gives Permit2 unlimited allowances on WETH, USDC and USDT.
- Only the [owner](https://etherscan.io/address/0x97f7d4093e5bdd0776e2ca90c90124c5e16ca569), an account without code, can replace the signer.

# Sentences of What happens

- what-1: The contract holds about 1,691 WETH, 1.91M USDC and 4.66M USDT and lets Permit2 spend all three.  (checks: weth, usdc, usdt, p2-weth, p2-usdc, p2-usdt)
- what-2: It approves any hash signed with the ECDSA key of its signer 0xe9f191c0…, an account without code.  (checks: signer, signer-code, ivs-signer, checker-cmp, ecrec)
- what-3: Whoever forges that key can sign Permit2 transfers that take these tokens.  (checks: p2-1271, p2-weth, p2-usdc, p2-usdt)

# Other parts and their checks

- evidence-1: checks ivs-signer, checker-cmp, checker-1271, ecrec
- evidence-2: checks signer, p2-weth, p2-usdc, p2-usdt
- evidence-3: checks setter, owner, owner-code, owner-nonce
- justification: checks ivs-signer, checker-cmp, checker-1271, setter, owner, owner-code, owner-nonce
- action: checks setter, owner, owner-code, owner-nonce, checker-1271, fwd-cmp, checker-cmp
- whose (operator): checks ew-owner, owner
- pattern PQ-4, severity LOW, impact funds-loss, evidence level bytecode

# The author's checks, as run

- [ok] ecrec: the implementation calls the ecrecover precompile (address 1) with all remaining gas
    {"bytecode": "0xe89e1c84076dbd917f6d71608db579d3f4995487", "has": "60015afa1561081457"}
    found: present in 16,512 bytes
- [ok] ivs-signer: isValidSignature loads the signer from slot 0x9a and hashes the message with the Ethereum signed-message prefix
    {"bytecode": "0xe89e1c84076dbd917f6d71608db579d3f4995487", "has": "609a54169060405160208101917f19457468657265756d205369676e6564204d6573736167653a0a3332"}
    found: present in 16,512 bytes
- [ok] checker-cmp: the recovered address is compared with the signer
    {"bytecode": "0xe89e1c84076dbd917f6d71608db579d3f4995487", "has": "905073ffffffffffffffffffffffffffffffffffffffff8083169116145f6130eb56"}
    found: present in 16,512 bytes
- [ok] checker-1271: when ECDSA does not match, the signer is asked through ERC-1271 isValidSignature
    {"bytecode": "0xe89e1c84076dbd917f6d71608db579d3f4995487", "has": "7f1626ba7e0000000000000000000000000000000000000000000000000000000087"}
    found: present in 16,512 bytes
- [ok] fwd-cmp: the forwarder functions compare their ECDSA-recovered address with the same slot-0x9a signer
    {"bytecode": "0xe89e1c84076dbd917f6d71608db579d3f4995487", "has": "610d6b610d52609a54"}
    found: present in 16,512 bytes
- [ok] setter: a function checks the caller against the owner (slot 0x33) and writes a new signer to slot 0x9a
    {"bytecode": "0xe89e1c84076dbd917f6d71608db579d3f4995487", "has": "6112bd82603354163314612454565b16807fffffffffffffffffffffffff0000000000000000000000000000000000000000609a541617609a55"}
    found: present in 16,512 bytes
- [ok] ew-owner: emergencyWithdraw compares the caller with the owner, who can take the tokens out directly
    {"bytecode": "0xe89e1c84076dbd917f6d71608db579d3f4995487", "has": "73ffffffffffffffffffffffffffffffffffffffff6033541690611aa93383"}
    found: present in 16,512 bytes
- [ok] signer: the stored signer is 0xe9f191c0…
    {"call": "0xbee3211ab312a8d065c4fef0247448e17a8da000", "data": "0x61acbdcb", "is": "0x000000000000000000000000e9f191c09679a745a1d7a7f20658681b18d9a31a"}
    found: 0x000000000000000000000000e9f191c09679a745a1d7a7f20658681b18d9a31a
- [ok] signer-code: the signer is an account without code
    {"code": "0xe9f191c09679a745a1d7a7f20658681b18d9a31a", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner is 0x97f7d409…
    {"call": "0xbee3211ab312a8d065c4fef0247448e17a8da000", "fn": "owner()(address)", "is": "0x97f7d4093e5bdd0776e2ca90c90124c5e16ca569"}
    found: 0x97f7d4093e5bdd0776e2ca90c90124c5e16ca569
- [ok] owner-code: the owner is an account without code
    {"code": "0x97f7d4093e5bdd0776e2ca90c90124c5e16ca569", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner has sent 245 transactions and is live
    {"nonce": "0x97f7d4093e5bdd0776e2ca90c90124c5e16ca569", "is": 245}
    found: 245
- [ok] weth: the contract holds about 1,691 WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0xbee3211ab312a8d065c4fef0247448e17a8da000"], "is": 1690913111680985347081}
    found: 1690913111680985347081
- [ok] usdc: the contract holds about 1.91M USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0xbee3211ab312a8d065c4fef0247448e17a8da000"], "is": 1910892943496}
    found: 1910892943496
- [ok] usdt: the contract holds about 4.66M USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xbee3211ab312a8d065c4fef0247448e17a8da000"], "is": 4661733428995}
    found: 4661733428995
- [ok] p2-weth: Permit2 may spend all its WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "allowance(address,address)(uint256)", "args": ["0xbee3211ab312a8d065c4fef0247448e17a8da000", "0x000000000022d473030f116ddee9f6b43ac78ba3"], "is": 115792089237316195423570985008687907853269984665640564039457584007913129639935}
    found: 115792089237316195423570985008687907853269984665640564039457584007913129639935
- [ok] p2-usdc: Permit2 may spend all its USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "allowance(address,address)(uint256)", "args": ["0xbee3211ab312a8d065c4fef0247448e17a8da000", "0x000000000022d473030f116ddee9f6b43ac78ba3"], "is": 115792089237316195423570985008687907853269984665640564039457583250457523397069}
    found: 115792089237316195423570985008687907853269984665640564039457583250457523397069
- [ok] p2-usdt: Permit2 may spend all its USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "allowance(address,address)(uint256)", "args": ["0xbee3211ab312a8d065c4fef0247448e17a8da000", "0x000000000022d473030f116ddee9f6b43ac78ba3"], "is": 115792089237316195423570985008687907853269984665640564039457584007913129639935}
    found: 115792089237316195423570985008687907853269984665640564039457584007913129639935
- [ok] p2-1271: Permit2 asks an owner with code through ERC-1271 isValidSignature
    {"source": "0x000000000022d473030f116ddee9f6b43ac78ba3", "file": "src/pkgs/permit2/src/libraries/SignatureVerification.sol", "line": 43, "has": "IERC1271(claimedSigner).isValidSignature(hash, signature)"}
    found: src/pkgs/permit2/src/libraries/SignatureVerification.sol lines 43-43: bytes4 magicValue = IERC1271(claimedSigner).isValidSignature(hash, signature);
