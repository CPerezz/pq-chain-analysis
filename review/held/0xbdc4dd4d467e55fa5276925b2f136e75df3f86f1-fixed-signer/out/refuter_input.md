# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
zkLink fast pool locks if two of its three fixed signers take real code

Contract: ZklinkFastPool 0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $1,423,325, the operator's own
Activity: 482 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1#code)

Why this severity: Breaks only if two of the three signers move their own accounts to real code.

What happens: zkLink's fast pool pays out only with ECDSA signatures from two of three signers fixed at deployment. No function replaces them, and no path pays on a signer's direct call. Once two signers take real code its funds lock; an EIP-7702 delegation keeps working.

What the team can do: Keep at least two of the three pool signer keys without real code, or move the pool's funds out first.

Evidence:
- [withdrawETH](https://etherscan.io/address/0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1#code) recovers each signature with ECDSA and requires an allowed signer; the others do the same.
- [The constructor](https://etherscan.io/address/0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1#code) stores three signers that cannot be changed.

# Sentences of What happens

- what-1: zkLink's fast pool pays out only with ECDSA signatures from two of three signers fixed at deployment.  (checks: recover-eth, recover-erc20, fixed, s0, s1, s2)
- what-2: No function replaces them, and no path pays on a signer's direct call.  (checks: fixed, recover-eth)
- what-3: Once two signers take real code its funds lock; an EIP-7702 delegation keeps working.  (checks: recover-eth, recover-erc20)

# Other parts and their checks

- evidence-1: checks recover-eth, recover-erc20
- evidence-2: checks fixed, s0, s1, s2
- justification: checks recover-eth, fixed, s0, s1, s2
- action: checks fixed, recover-eth
- whose (operator): checks fast-pay, autoclaim
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] recover-eth: withdrawETH recovers each signature with ECDSA and requires an allowed signer
    {"source": "0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1", "file": "contracts/core/ZklinkFastPool.sol", "lines": [135, 137], "has": "require(isAllowedSigner(signer), \"not allowed signer\");"}
    found: contracts/core/ZklinkFastPool.sol lines 135-137: address signer = ECDSA.recover(operationHash, signatures[index]); require(signer == allSigners[index], "invalid signer")
- [ok] recover-erc20: fastTransferErc20 recovers each signature with ECDSA
    {"source": "0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1", "file": "contracts/core/ZklinkFastPool.sol", "line": 226, "has": "address signer = ECDSA.recover(operationHash, signatures[index]);"}
    found: contracts/core/ZklinkFastPool.sol lines 226-226: address signer = ECDSA.recover(operationHash, signatures[index]);
- [ok] fixed: the constructor stores the three signers; the only write to signers
    {"source": "0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1", "file": "contracts/core/ZklinkFastPool.sol", "lines": [92, 97], "has": "signers = allowedSigners;"}
    found: contracts/core/ZklinkFastPool.sol lines 92-97: require(allowedSigners.length == 3, "invalid allSigners length"); require(allowedSigners[0] != allowedSigners[1], "must 
- [ok] s0: first signer
    {"call": "0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1", "fn": "signers(uint256)(address)", "args": ["0"], "is": "0xa783ac7cb07f4750cacf51757bf51e27124faf6c"}
    found: 0xa783ac7cb07f4750cacf51757bf51e27124faf6c
- [ok] s1: second signer
    {"call": "0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1", "fn": "signers(uint256)(address)", "args": ["1"], "is": "0x6b4c1234b4d58f014a401311aed28b4e8085f9eb"}
    found: 0x6b4c1234b4d58f014a401311aed28b4e8085f9eb
- [ok] s2: third signer
    {"call": "0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1", "fn": "signers(uint256)(address)", "args": ["2"], "is": "0x22c89137525b593dd2a18434348b550ffa5984fe"}
    found: 0x22c89137525b593dd2a18434348b550ffa5984fe
- [ok] s3: there are only three signers
    {"call": "0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1", "fn": "signers(uint256)(address)", "args": ["3"], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] c0: first signer has no code
    {"code": "0xa783ac7cb07f4750cacf51757bf51e27124faf6c", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: second signer has no code
    {"code": "0x6b4c1234b4d58f014a401311aed28b4e8085f9eb", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: third signer has no code
    {"code": "0x22c89137525b593dd2a18434348b550ffa5984fe", "is": "empty"}
    found: empty, 0 bytes
- [ok] fast-pay: fast transfers pay zkLink from the pool's own balance
    {"source": "0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1", "file": "contracts/core/ZklinkFastPool.sol", "line": 302, "has": "require(address(this).balance >= params.amount"}
    found: contracts/core/ZklinkFastPool.sol lines 302-302: require(address(this).balance >= params.amount, "Address: insufficient balance");
- [ok] autoclaim: the pool claims the repaid balance back to itself
    {"source": "0xbdc4dd4d467e55fa5276925b2f136e75df3f86f1", "file": "contracts/core/ZklinkFastPool.sol", "line": 314, "has": "IZkLink(to).withdrawPendingBalance(payable(address(this)), tokenId, pendingBalance);"}
    found: contracts/core/ZklinkFastPool.sol lines 314-314: IZkLink(to).withdrawPendingBalance(payable(address(this)), tokenId, pendingBalance);
