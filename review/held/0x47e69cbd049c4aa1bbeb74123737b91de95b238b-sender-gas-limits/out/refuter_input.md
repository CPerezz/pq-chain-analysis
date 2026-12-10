# The card, as a reader sees it

[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Proof of XP mints sent with tight gas limits run out of gas under EIP-8151

Contract: ProofOfXP 0x47e69cbd049c4aa1bbeb74123737b91de95b238b
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $0
Activity: 4,211 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x47e69cbd049c4aa1bbeb74123737b91de95b238b#code)

Why this severity: A mint sent with today's tight gas limit runs out of gas; a higher limit set by its sender fixes it.

What happens: Proof of XP mints a token to its caller when the caller presents a claim signed by the issuer key the contract stores; at this block that key is set, so minting is open. Under EIP-8151 the signature check costs more, and a real mint sent with a tight gas limit runs out of gas.

What the team can do: Re-estimate the gas limit of mint calls under EIP-8151; a limit set with today's tight margin runs out of gas.

Evidence:
- [A real mint](https://etherscan.io/tx/0x76c4768d035527b8bd4ae864e76bdb5be5e07dee4e0ce46717356217376dec41) succeeds today and runs out of gas when replayed under EIP-8151 with the same gas limit.
- [mint](https://etherscan.io/address/0x47e69cbd049c4aa1bbeb74123737b91de95b238b#code) checks the issuer's signature with ECDSA, and the recovery gets all the remaining gas.

# Sentences of What happens

- what-1: Proof of XP mints a token to its caller when the caller presents a claim signed by the issuer key the contract stores; at this block that key is set, so minting is open.  (checks: mint-sig, recipient, signer, closed-if-zero)
- what-2: Under EIP-8151 the signature check costs more, and a real mint sent with a tight gas limit runs out of gas.  (checks: replay-today, replay-fails)

# Other parts and their checks

- evidence-1: checks tx-ok, replay-today, replay-fails
- evidence-2: checks mint-sig, all-gas
- justification: checks replay-today, replay-fails, all-gas
- action: checks replay-fails, all-gas
- pattern PQ-18, severity LOW, impact liveness, evidence level executed

# The author's checks, as run

- [ok] mint-sig: mint requires the recovered address to equal the stored signer
    {"source": "0x47e69cbd049c4aa1bbeb74123737b91de95b238b", "file": "src/ProofOfXP.sol", "line": 107, "has": "if (ECDSA.tryRecoverCalldata(digest, signature) != authorizedSigner) revert InvalidSignature();"}
    found: src/ProofOfXP.sol lines 107-107: if (ECDSA.tryRecoverCalldata(digest, signature) != authorizedSigner) revert InvalidSignature();
- [ok] recipient: only the recipient named in the claim can call mint
    {"source": "0x47e69cbd049c4aa1bbeb74123737b91de95b238b", "file": "src/ProofOfXP.sol", "line": 104, "has": "if (msg.sender != to) revert RecipientOnly();"}
    found: src/ProofOfXP.sol lines 104-104: if (msg.sender != to) revert RecipientOnly();
- [ok] closed-if-zero: a zero signer closes minting
    {"source": "0x47e69cbd049c4aa1bbeb74123737b91de95b238b", "file": "src/ProofOfXP.sol", "line": 102, "has": "if (authorizedSigner == address(0)) revert MintingClosed();"}
    found: src/ProofOfXP.sol lines 102-102: if (authorizedSigner == address(0)) revert MintingClosed();
- [ok] all-gas: the recovery forwards all remaining gas to the precompile
    {"source": "0x47e69cbd049c4aa1bbeb74123737b91de95b238b", "file": "lib/solady/src/utils/ECDSA.sol", "line": 223, "has": "pop(staticcall(gas(), 1, 0x00, 0x80, 0x40, 0x20))"}
    found: lib/solady/src/utils/ECDSA.sol lines 223-223: pop(staticcall(gas(), 1, 0x00, 0x80, 0x40, 0x20))
- [ok] signer: the issuer key is set at the block, so minting is open
    {"call": "0x47e69cbd049c4aa1bbeb74123737b91de95b238b", "fn": "signer()(address)", "is": "0x951a5f16faf170de675c4c9e350b1b4b4c4eb215"}
    found: 0x951a5f16faf170de675c4c9e350b1b4b4c4eb215
- [ok] tx-ok: the mint called this contract directly and succeeded
    {"tx": "0x76c4768d035527b8bd4ae864e76bdb5be5e07dee4e0ce46717356217376dec41", "to": "0x47e69cbd049c4aa1bbeb74123737b91de95b238b", "ok": true}
    found: block 26,421,699, to 0x47e69cbd049c4aa1bbeb74123737b91de95b238b, succeeded
- [ok] replay-today: the replay at today's prices reproduces the successful mint
    {"replay": "0x76c4768d035527b8bd4ae864e76bdb5be5e07dee4e0ce46717356217376dec41", "run": "today", "ok": true}
    found: today: succeeded
- [ok] replay-fails: under EIP-8151 the same mint with the same gas limit runs out of gas
    {"replay": "0x76c4768d035527b8bd4ae864e76bdb5be5e07dee4e0ce46717356217376dec41", "run": "eip8151", "ok": false}
    found: eip8151: failed
