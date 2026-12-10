# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Wallets must replace this module's ECDSA key before it moves to real code

Contract: ECDSASigner 0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff · deployed by Stackup: Bundler 2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: 3,215 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff#code)

Why this severity: Breaks only if a key holder moves its account to real code; the wallet can replace the key first.

What happens: This module checks signatures for smart wallets: each wallet stores one ECDSA key per permission, and an operation passes only if its signature recovers to that key. If the key's account moves to real code, that permission stops working; an EIP-7702 delegation keeps working.

What the team can do: Tell wallet users to reinstall the permission with a new key before moving the old key's account to real code.

Evidence:
- [checkUserOpSignature](https://etherscan.io/address/0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff#code) recovers the signature with ECDSA and compares it with the key the wallet stored.
- A wallet replaces its key by [uninstalling and reinstalling](https://etherscan.io/address/0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff#code) the permission; each wallet changes only its own entry.
- One wallet in use holds key [0xa538…7b56](https://etherscan.io/address/0xa53835d3eb7a8a6666c4771c29bc4db546137b56), an account without code.

# Sentences of What happens

- what-1: This module checks signatures for smart wallets: each wallet stores one ECDSA key per permission, and an operation passes only if its signature recovers to that key.  (checks: stored, recover)
- what-2: If the key's account moves to real code, that permission stops working; an EIP-7702 delegation keeps working.  (checks: recover, recover1271)

# Other parts and their checks

- evidence-1: checks stored, recover
- evidence-2: checks install, uninstall
- evidence-3: checks key, keycode
- justification: checks recover, install, uninstall
- action: checks install, uninstall
- whose (users): checks stored
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"label": "deployed by Stackup: Bundler 2"}

# The author's checks, as run

- [ok] stored: the key is the one the calling wallet stored for the permission
    {"source": "0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff", "file": "src/ECDSASigner.sol", "line": 20, "has": "address owner = signer[id][msg.sender];"}
    found: src/ECDSASigner.sol lines 20-20: address owner = signer[id][msg.sender];
- [ok] recover: the operation's signature is recovered with ECDSA and compared with the stored key
    {"source": "0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff", "file": "src/ECDSASigner.sol", "line": 22, "has": "if (owner == ECDSA.recover(userOpHash, sig)) {"}
    found: src/ECDSASigner.sol lines 22-22: if (owner == ECDSA.recover(userOpHash, sig)) {
- [ok] recover1271: message signatures are also checked only by ECDSA recovery
    {"source": "0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff", "file": "src/ECDSASigner.sol", "line": 40, "has": "if (owner == ECDSA.recover(hash, sig)) {"}
    found: src/ECDSASigner.sol lines 40-40: if (owner == ECDSA.recover(hash, sig)) {
- [ok] install: installing the permission writes the calling wallet's key
    {"source": "0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff", "file": "src/ECDSASigner.sol", "lines": [51, 55], "has": "signer[id][msg.sender] = address(bytes20(_data[0:20]));"}
    found: src/ECDSASigner.sol lines 51-55: function _signerOninstall(bytes32 id, bytes calldata _data) internal override { require(signer[id][msg.sender] == addres
- [ok] uninstall: uninstalling deletes the calling wallet's key
    {"source": "0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff", "file": "src/ECDSASigner.sol", "lines": [57, 61], "has": "delete signer[id][msg.sender];"}
    found: src/ECDSASigner.sol lines 57-61: function _signerOnUninstall(bytes32 id, bytes calldata) internal override { require(signer[id][msg.sender] != address(0)
- [ok] key: a wallet in use stores this key for a permission
    {"call": "0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff", "fn": "signer(bytes32,address)(address)", "args": ["0x07ce348400000000000000000000000000000000000000000000000000000000", "0x687bcec7e7e9dc353b3723172b2df71a7b420101"], "is": "0xa53835d3eb7a8a6666c4771c29bc4db546137b56"}
    found: 0xa53835d3eb7a8a6666c4771c29bc4db546137b56
- [ok] keycode: the stored key's account has no code
    {"code": "0xa53835d3eb7a8a6666c4771c29bc4db546137b56", "is": "empty"}
    found: empty, 0 bytes
