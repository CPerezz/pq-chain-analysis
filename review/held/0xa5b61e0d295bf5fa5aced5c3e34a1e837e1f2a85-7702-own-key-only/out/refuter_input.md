# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Account's batch logic accepts only its own key once it takes real code

Contract: unnamed 0xa5b61e0d295bf5fa5aced5c3e34a1e837e1f2a85
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $17, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x9d84c6044916078cd445562e4f7f4d711bcb5661#code)

Why this severity: Works as an EIP-7702 delegation; as real code its own signatures stop counting and its ETH is locked.

What happens: This account delegates to batch-call logic that runs a batch when the signature recovers to the account itself and approves messages the same way. As a delegation this keeps working. If the account takes this logic as real code, its signatures stop counting and the ETH it holds is locked.

What the team can do: Keep the EIP-7702 delegation, or move the ETH out, before this account takes real code.

Evidence:
- [execute](https://etherscan.io/address/0x9d84c6044916078cd445562e4f7f4d711bcb5661#code) requires the recovered signer to equal the account's own address.

# Sentences of What happens

- what-1: This account delegates to batch-call logic that runs a batch when the signature recovers to the account itself and approves messages the same way.  (checks: deleg, recover, self, erc1271)
- what-2: As a delegation this keeps working. If the account takes this logic as real code, its signatures stop counting and the ETH it holds is locked.  (checks: deleg, self, bal)

# Other parts and their checks

- evidence-1: checks recover, self
- justification: checks deleg, recover, self
- action: checks deleg, bal
- whose (users): checks deleg, bal
- pattern PQ-20, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] deleg: the account delegates to BatchCallAndSponsor through EIP-7702
    {"code": "0xa5b61e0d295bf5fa5aced5c3e34a1e837e1f2a85", "is": "delegation", "target": "0x9d84c6044916078cd445562e4f7f4d711bcb5661"}
    found: delegation, 23 bytes, delegated to 0x9d84c6044916078cd445562e4f7f4d711bcb5661
- [ok] recover: execute recovers the batch signer with ECDSA
    {"source": "0x9d84c6044916078cd445562e4f7f4d711bcb5661", "file": "src/BatchCallAndSponsor.sol", "line": 67, "has": "address recovered = ECDSA.recover(ethSignedMessageHash, signature);"}
    found: src/BatchCallAndSponsor.sol lines 67-67: address recovered = ECDSA.recover(ethSignedMessageHash, signature);
- [ok] self: the recovered signer must be the account itself
    {"source": "0x9d84c6044916078cd445562e4f7f4d711bcb5661", "file": "src/BatchCallAndSponsor.sol", "line": 68, "has": "require(recovered == address(this), \"Invalid signature\");"}
    found: src/BatchCallAndSponsor.sol lines 68-68: require(recovered == address(this), "Invalid signature");
- [ok] erc1271: isValidSignature approves only signatures of the account's own key
    {"source": "0x9d84c6044916078cd445562e4f7f4d711bcb5661", "file": "src/BatchCallAndSponsor.sol", "lines": [126, 131], "has": "if (signer == address(this)) {"}
    found: src/BatchCallAndSponsor.sol lines 126-131: address signer = ECDSA.recover(hash, signature); // In ERC-7702 context, address(this) is the EOA that delegated to this
- [ok] bal: the account holds about 0.0095 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xa5b61e0d295bf5fa5aced5c3e34a1e837e1f2a85"], "is": "9473965791514000"}
    found: 9473965791514000
