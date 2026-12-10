# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Proof of XP mints stop if its voucher signer moves to real code

Contract: ProofOfXP 0x47e69cbd049c4aa1bbeb74123737b91de95b238b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 4,211 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x47e69cbd049c4aa1bbeb74123737b91de95b238b#code)

Why this severity: Breaks only if the signer's account takes real code; the owner can set a new signer first.

What happens: Proof of XP mints a soulbound token only to a caller holding a voucher signed with ECDSA by its stored signer. If that signer's account takes real code, every mint fails until the owner sets a new signer; an EIP-7702 delegation keeps working.

What the team can do: Set a new signer with setSigner before the current signer's account moves to real code.

Evidence:
- [mint](https://etherscan.io/address/0x47e69cbd049c4aa1bbeb74123737b91de95b238b#code) recovers the voucher signer with ECDSA and reverts unless it equals the stored signer; setSigner is owner-only.
- A real [mint](https://etherscan.io/tx/0x58c9f91ac3bfffcb5c9db02c44681c53d9ae8d522bd33e9b861c8cb8e3c14ec5) succeeds under the change but reverts when the signer's account holds real code.

# Sentences of What happens

- what-1: Proof of XP mints a soulbound token only to a caller holding a voucher signed with ECDSA by its stored signer.  (checks: recover, recipient, signer)
- what-2: If that signer's account takes real code, every mint fails until the owner sets a new signer; an EIP-7702 delegation keeps working.  (checks: recover, setter, owner, replay-code, replay-deleg)

# Other parts and their checks

- evidence-1: checks recover, setter
- evidence-2: checks replay-code, replay-deleg, tx
- justification: checks recover, setter, owner, owner-live, signer-code
- action: checks setter, owner
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level executed

# The author's checks, as run

- [ok] recover: mint reverts unless the ECDSA-recovered address equals the stored signer
    {"source": "0x47e69cbd049c4aa1bbeb74123737b91de95b238b", "file": "src/ProofOfXP.sol", "line": 107, "has": "if (ECDSA.tryRecoverCalldata(digest, signature) != authorizedSigner) revert InvalidSignature();"}
    found: src/ProofOfXP.sol lines 107-107: if (ECDSA.tryRecoverCalldata(digest, signature) != authorizedSigner) revert InvalidSignature();
- [ok] recipient: only the voucher's recipient can mint
    {"source": "0x47e69cbd049c4aa1bbeb74123737b91de95b238b", "file": "src/ProofOfXP.sol", "line": 104, "has": "if (msg.sender != to) revert RecipientOnly();"}
    found: src/ProofOfXP.sol lines 104-104: if (msg.sender != to) revert RecipientOnly();
- [ok] setter: the owner can replace the signer
    {"source": "0x47e69cbd049c4aa1bbeb74123737b91de95b238b", "file": "src/ProofOfXP.sol", "lines": [83, 85], "has": "function setSigner(address signer_) external onlyOwner {"}
    found: src/ProofOfXP.sol lines 83-85: function setSigner(address signer_) external onlyOwner { signer = signer_; emit SignerUpdated(signer_);
- [ok] signer: a signer is set at the block, so minting is open
    {"call": "0x47e69cbd049c4aa1bbeb74123737b91de95b238b", "fn": "signer()(address)", "is": "0x951a5f16faf170de675c4c9e350b1b4b4c4eb215"}
    found: 0x951a5f16faf170de675c4c9e350b1b4b4c4eb215
- [ok] signer-code: the signer's account has no code at the block
    {"code": "0x951a5f16faf170de675c4c9e350b1b4b4c4eb215", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner that can call setSigner
    {"call": "0x47e69cbd049c4aa1bbeb74123737b91de95b238b", "fn": "owner()(address)", "is": "0x4540fd07c9c586577ddb52bffa9227337e1b7de5"}
    found: 0x4540fd07c9c586577ddb52bffa9227337e1b7de5
- [ok] owner-live: the owner account has sent transactions
    {"nonce": "0x4540fd07c9c586577ddb52bffa9227337e1b7de5", "min": 1}
    found: 1
- [ok] tx: a real mint called this contract directly and succeeded
    {"tx": "0x58c9f91ac3bfffcb5c9db02c44681c53d9ae8d522bd33e9b861c8cb8e3c14ec5", "to": "0x47e69cbd049c4aa1bbeb74123737b91de95b238b", "ok": true}
    found: block 26,401,526, to 0x47e69cbd049c4aa1bbeb74123737b91de95b238b, succeeded
- [ok] replay-code: the mint reverts under the change when the signer's account holds real code
    {"replay": "0x58c9f91ac3bfffcb5c9db02c44681c53d9ae8d522bd33e9b861c8cb8e3c14ec5", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replay-deleg: the mint still succeeds when the signer holds an EIP-7702 delegation
    {"replay": "0x58c9f91ac3bfffcb5c9db02c44681c53d9ae8d522bd33e9b861c8cb8e3c14ec5", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
