# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Fixed-signer wallet locks 0.42 ETH once all but one signer takes real code

Contract: unnamed 0x0b7187ea07d75009f079b1b63b2dec71ccd055bb
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $764, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xe02d5f04eeb89424076303790a5f14ee1381c62a3e78125466004cf7d09ca9f0.sol)

Why this severity: Breaks only if signers move to real code; two signers can first move the funds to another wallet.

What happens: This wallet pays out when a signer calls it and two signers' ECDSA signatures approve; the call is no signature, and no function changes signers. A signer whose account takes real code can call but not sign; a delegation still works. Once all but one signer take real code, the 0.42 ETH locks.

What the team can do: Before a second signer moves to real code, send the funds, with two signer signatures, to a wallet whose signers can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x0b7187ea07d75009f079b1b63b2dec71ccd055bb#code) requires a signer as caller, then counts ecrecover'd signer signatures up to required, which is two.
- [A signed transfer](https://etherscan.io/tx/0x3b2f236f2c164119416e403a8f3c86bd64f67b5835709c6287cacb1a188ae5f2) from a signer succeeded; the three signers seen hold no code.

# Sentences of What happens

- what-1: This wallet pays out when a signer calls it and two signers' ECDSA signatures approve; the call is no signature, and no function changes signers.  (checks: caller-eth, caller-erc, loop, ecrec, recsigner, confirm, count, req, dispatch)
- what-2: A signer whose account takes real code can call but not sign; a delegation still works. Once all but one signer take real code, the 0.42 ETH locks.  (checks: ecrec, recsigner, confirm, no1271a, no1271b, count, req, bal)

# Other parts and their checks

- evidence-1: checks caller-eth, ecrec, recsigner, count, req
- evidence-2: checks payout, s0, s1, s2, c0, c1, c2
- justification: checks req, count, loop, dispatch, payout, s0, c0, s1, c1, s2, c2
- action: checks req, caller-eth, caller-erc, count, s0, c0, s1, c1, s2, c2
- whose (users): checks bal, s0, s1, s2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists six functions: two transfers (ETH 0x0e537b8a, ERC-20 0xed266490) and four views; none sets signers
    {"bytecode": "0x0b7187ea07d75009f079b1b63b2dec71ccd055bb", "has": "6080604052600436106100555760003560e01c80630e537b8a146100cc5780633411c81c146102ed57806354fd4d5014610360578063736c0d5b1461038b578063dc8452cd146103f4578063ed2664901461041f575b"}
    found: present in 4,222 bytes
- [ok] caller-eth: the ETH transfer requires msg.sender to be flagged in the signer mapping (slot 0)
    {"bytecode": "0x0b7187ea07d75009f079b1b63b2dec71ccd055bb", "has": "336000808273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff166106b657600080fd5b"}
    found: present in 4,222 bytes
- [ok] caller-erc: the ERC-20 transfer requires msg.sender to be flagged in the signer mapping (slot 0)
    {"bytecode": "0x0b7187ea07d75009f079b1b63b2dec71ccd055bb", "has": "336000808273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff1661085a57600080fd5b"}
    found: present in 4,222 bytes
- [ok] loop: the signature loop starts its count of valid signatures at zero, so the caller is not counted
    {"bytecode": "0x0b7187ea07d75009f079b1b63b2dec71ccd055bb", "has": "600080905060008090505b84518160ff161015610d3357"}
    found: present in 4,222 bytes
- [ok] ecrec: each signature is recovered by a STATICCALL to the precompile forwarding all remaining gas
    {"bytecode": "0x0b7187ea07d75009f079b1b63b2dec71ccd055bb", "has": "6020604051602081039080840390855afa15801561"}
    found: present in 4,222 bytes
- [ok] recsigner: each recovered address must be flagged in the signer mapping (slot 0)
    {"bytecode": "0x0b7187ea07d75009f079b1b63b2dec71ccd055bb", "has": "6000808273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff16610c4c57600080fd5b"}
    found: present in 4,222 bytes
- [ok] confirm: a signer may confirm a given transfer only once
    {"bytecode": "0x0b7187ea07d75009f079b1b63b2dec71ccd055bb", "has": "6002600089815260200190815260200160002060008273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff1615610cb457600080fd"}
    found: present in 4,222 bytes
- [ok] count: the count of valid signatures must reach required (slot 3)
    {"bytecode": "0x0b7187ea07d75009f079b1b63b2dec71ccd055bb", "has": "6003548160ff161015610d4657600080fd"}
    found: present in 4,222 bytes
- [ok] req: two signer signatures are needed
    {"call": "0x0b7187ea07d75009f079b1b63b2dec71ccd055bb", "fn": "required()(uint256)", "is": 2}
    found: 2
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x0b7187ea07d75009f079b1b63b2dec71ccd055bb", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x0b7187ea07d75009f079b1b63b2dec71ccd055bb", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] bal: the wallet holds 0.42 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x0b7187ea07d75009f079b1b63b2dec71ccd055bb"], "is": "423301006989983000"}
    found: 423301006989983000
- [ok] payout: a signer-sent ETH transfer with signatures on this wallet succeeded (block 8,872,481)
    {"tx": "0x3b2f236f2c164119416e403a8f3c86bd64f67b5835709c6287cacb1a188ae5f2", "to": "0x0b7187ea07d75009f079b1b63b2dec71ccd055bb", "ok": true}
    found: block 8,872,481, to 0x0b7187ea07d75009f079b1b63b2dec71ccd055bb, succeeded
- [ok] s0: 0x079fd0af7eca5b1f92b1e1c061ee10b025025f96 is a signer
    {"call": "0x0b7187ea07d75009f079b1b63b2dec71ccd055bb", "data": "0x736c0d5b000000000000000000000000079fd0af7eca5b1f92b1e1c061ee10b025025f96", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] c0: signer 0 has no code
    {"code": "0x079fd0af7eca5b1f92b1e1c061ee10b025025f96", "is": "empty"}
    found: empty, 0 bytes
- [ok] n0: signer 0 has sent 4 transactions
    {"nonce": "0x079fd0af7eca5b1f92b1e1c061ee10b025025f96", "is": 4}
    found: 4
- [ok] s1: 0xd83203d5c62801f2c277324db7ae32a061c405d3 is a signer
    {"call": "0x0b7187ea07d75009f079b1b63b2dec71ccd055bb", "data": "0x736c0d5b000000000000000000000000d83203d5c62801f2c277324db7ae32a061c405d3", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] c1: signer 1 has no code
    {"code": "0xd83203d5c62801f2c277324db7ae32a061c405d3", "is": "empty"}
    found: empty, 0 bytes
- [ok] n1: signer 1 has sent 0 transactions
    {"nonce": "0xd83203d5c62801f2c277324db7ae32a061c405d3", "is": 0}
    found: 0
- [ok] s2: 0x33b80a3bdf79b67f9636fc143e731f862f573a85 is a signer
    {"call": "0x0b7187ea07d75009f079b1b63b2dec71ccd055bb", "data": "0x736c0d5b00000000000000000000000033b80a3bdf79b67f9636fc143e731f862f573a85", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] c2: signer 2 has no code
    {"code": "0x33b80a3bdf79b67f9636fc143e731f862f573a85", "is": "empty"}
    found: empty, 0 bytes
- [ok] n2: signer 2 has sent 0 transactions
    {"nonce": "0x33b80a3bdf79b67f9636fc143e731f862f573a85", "is": 0}
    found: 0
