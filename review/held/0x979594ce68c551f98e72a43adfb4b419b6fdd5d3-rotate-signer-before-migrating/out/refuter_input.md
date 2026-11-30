# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Threshold multisig wallet whose fixed signers lock it if two take real code

Contract: MultisigWallet 0x979594ce68c551f98e72a43adfb4b419b6fdd5d3
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6688494d143b740709fcd4ae01b9f63e4cae1fed#code)

Why this severity: A signer moving to real code stops counting; nothing can replace a signer.

What happens: This 2-of-3 wallet pays out only when two of its signers sign with ECDSA; a signer must also send the call. A signer that moves its account to real code stops counting (an EIP-7702 delegation keeps working); the signer set cannot be changed, so two such signers lock it. It holds about 0.00016 ETH.

What the team can do: Withdraw the wallet's assets to a signer before a second signer moves its account to real code.

Evidence:
- [_validateSignatures](https://etherscan.io/address/0x6688494d143b740709fcd4ae01b9f63e4cae1fed#code) recovers each signature with ECDSA and counts those of registered signers up to the threshold.

# Sentences of What happens

- what-1: This 2-of-3 wallet pays out only when two of its signers sign with ECDSA; a signer must also send the call.  (checks: recover, count, threshold, signers, onlysigner)
- what-2: A signer that moves its account to real code stops counting (an EIP-7702 delegation keeps working); the signer set cannot be changed, so two such signers lock it.  (checks: recover, no-add, no-remove, no-set, no-update, fac-noproxy)
- what-3: It holds about 0.00016 ETH.  (checks: eth)

# Other parts and their checks

- evidence-1: checks recover, count
- justification: checks recover, count, threshold, signers, no-add, no-remove, no-set, no-update
- action: checks recipient, threshold, signers
- whose (users): checks recipient, signers
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] recover: each signature is recovered with ECDSA
    {"source": "0x6688494d143b740709fcd4ae01b9f63e4cae1fed", "file": "src/MultisigWallet.sol", "line": 311, "has": "address recovered = ECDSA.recover(digest, signatures_[i].v, signatures_[i].r, signatures_[i].s);"}
    found: src/MultisigWallet.sol lines 311-311: address recovered = ECDSA.recover(digest, signatures_[i].v, signatures_[i].r, signatures_[i].s);
- [ok] count: recovered registered signers are counted up to the threshold
    {"source": "0x6688494d143b740709fcd4ae01b9f63e4cae1fed", "file": "src/MultisigWallet.sol", "lines": [317, 321], "has": "if (validSignatures == signerThreshold) {"}
    found: src/MultisigWallet.sol lines 317-321: if (multisigWalletFactory.isSigner(address(this), recovered)) { validSignatures++; if (validSignatures == signerThreshol
- [ok] onlysigner: the caller must be a signer
    {"source": "0x6688494d143b740709fcd4ae01b9f63e4cae1fed", "file": "src/MultisigWallet.sol", "line": 39, "has": "if (!multisigWalletFactory.isSigner(address(this), msg.sender)) {"}
    found: src/MultisigWallet.sol lines 39-39: if (!multisigWalletFactory.isSigner(address(this), msg.sender)) {
- [ok] recipient: withdrawals go only to a signer
    {"source": "0x6688494d143b740709fcd4ae01b9f63e4cae1fed", "file": "src/MultisigWallet.sol", "line": 86, "has": "if (!multisigWalletFactory.isSigner(address(this), recipient_)) {"}
    found: src/MultisigWallet.sol lines 86-86: if (!multisigWalletFactory.isSigner(address(this), recipient_)) {
- [ok] threshold: two signatures are required
    {"call": "0x979594ce68c551f98e72a43adfb4b419b6fdd5d3", "fn": "getSignerThreshold()(uint256)", "args": [], "is": "2"}
    found: 2
- [ok] signers: the wallet has three signers
    {"call": "0x979594ce68c551f98e72a43adfb4b419b6fdd5d3", "fn": "getSigners()(address[])", "args": [], "is": ["0x483b1fbb5b2aac4f89c04cb08e091c8e65ab9ea7", "0x6433cc935b75de66befa4f751274d6db97f02512", "0xf91e42e2ad775bec8357efd8c99b7ad1966e8555"]}
    found: ('0x483b1fbb5b2aac4f89c04cb08e091c8e65ab9ea7', '0x6433cc935b75de66befa4f751274d6db97f02512', '0xf91e42e2ad775bec8357efd8c99b7ad1966e8555')
- [ok] s1: signer 1 has no code
    {"code": "0x483b1fbb5b2aac4f89c04cb08e091c8e65ab9ea7", "is": "empty"}
    found: empty, 0 bytes
- [ok] s2: signer 2 has no code
    {"code": "0x6433cc935b75de66befa4f751274d6db97f02512", "is": "empty"}
    found: empty, 0 bytes
- [ok] s3: signer 3 has no code
    {"code": "0xf91e42e2ad775bec8357efd8c99b7ad1966e8555", "is": "empty"}
    found: empty, 0 bytes
- [ok] no-add: the factory has no addSigner
    {"selector": "0xc298327ccdb7fe5f7e3b160bc263eed1b3ca76da", "fn": "addSigner(address,address)", "absent": true}
    found: 0x2239f556 absent
- [ok] no-remove: the factory has no removeSigner
    {"selector": "0xc298327ccdb7fe5f7e3b160bc263eed1b3ca76da", "fn": "removeSigner(address,address)", "absent": true}
    found: 0x8d20efa7 absent
- [ok] no-set: the factory has no setSigners
    {"selector": "0xc298327ccdb7fe5f7e3b160bc263eed1b3ca76da", "fn": "setSigners(address,address[])", "absent": true}
    found: 0x7c5deb2b absent
- [ok] no-update: the factory has no updateSigners
    {"selector": "0xc298327ccdb7fe5f7e3b160bc263eed1b3ca76da", "fn": "updateSigners(address,address[],uint256)", "absent": true}
    found: 0x9600455e absent
- [ok] fac-noproxy: the factory has no EIP-1967 implementation slot set
    {"storage": "0xc298327ccdb7fe5f7e3b160bc263eed1b3ca76da", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] eth: the wallet holds about 0.00016 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x979594ce68c551f98e72a43adfb4b419b6fdd5d3"], "is": "160224741904645"}
    found: 160224741904645
