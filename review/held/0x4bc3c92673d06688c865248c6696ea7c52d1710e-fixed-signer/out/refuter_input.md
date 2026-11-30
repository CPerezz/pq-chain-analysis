# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
LiteSig 2-of-3 wallet locks its 13.19 ETH if two owners move to real code

Contract: LiteSig 0x4bc3c92673d06688c865248c6696ea7c52d1710e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $23,797, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x141a01b4ec8e9424dec5b866c0f580d552007ac5#code)

Why this severity: Nothing breaks unless owners move their accounts to real code, and two owners can first move the ETH to a new wallet.

What happens: This LiteSig wallet moves funds only with ECDSA signatures from two of its three owners, set once at creation; it has never executed a transaction. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so two such owners lock its 13.19 ETH.

What the team can do: Move this wallet's ETH to a new wallet before a second of its three owners moves its account to real code.

Evidence:
- [submit](https://etherscan.io/address/0x141a01b4ec8e9424dec5b866c0f580d552007ac5#code) recovers each signature with ecrecover and needs exactly two distinct owners, in ascending order.
- [The wallet](https://etherscan.io/address/0x4bc3c92673d06688c865248c6696ea7c52d1710e) holds 13.19 ETH and has three owners; none has code.

# Sentences of What happens

- what-1: This LiteSig wallet moves funds only with ECDSA signatures from two of its three owners, set once at creation; it has never executed a transaction.  (checks: ecdsa, submit-loop, init-once, init-set, required, owner0, owner1, owner2, nonce, logic-slot)
- what-2: An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so two such owners lock its 13.19 ETH.  (checks: ecdsa, submit-loop, eth)

# Other parts and their checks

- evidence-1: checks ecdsa, submit-loop, required
- evidence-2: checks eth, owner0, owner1, owner2, code0, code1, code2
- justification: checks ecdsa, submit-loop, submit-call
- action: checks owner0, owner1, owner2, required, submit-call
- whose (users): checks owner0, owner1, owner2, code0, code1, code2, eth
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] ecdsa: each signature is recovered with ecrecover
    {"source": "0x141a01b4ec8e9424dec5b866c0f580d552007ac5", "file": "LiteSig.sol", "line": 139, "has": "return ecrecover(hash, v, r, s);"}
    found: LiteSig.sol lines 139-139: return ecrecover(hash, v, r, s);
- [ok] submit-loop: each recovered address must be a distinct owner, in ascending order
    {"source": "0x141a01b4ec8e9424dec5b866c0f580d552007ac5", "file": "LiteSig.sol", "lines": [177, 187], "has": "require(ownersMap[recovered], \"Signature must be from an owner\");"}
    found: LiteSig.sol lines 177-187: for (uint i = 0; i < requiredSignatures; i++) { // Recover the address from the signature - if anything is wrong, this w
- [ok] submit-call: a signed submit can send any value to any address
    {"source": "0x141a01b4ec8e9424dec5b866c0f580d552007ac5", "file": "LiteSig.sol", "lines": [189, 191], "has": "(bool success, ) = address(destination).call{value: value}(data);"}
    found: LiteSig.sol lines 189-191: // Increment the nonce before making external call nonce = nonce + 1; (bool success, ) = address(destination).call{value
- [ok] init-once: init runs only once
    {"source": "0x141a01b4ec8e9424dec5b866c0f580d552007ac5", "file": "LiteSig.sol", "lines": [63, 66], "has": "require(!initialized, \"Init function can only be run once\");"}
    found: LiteSig.sol lines 63-66: function init(address[] memory _owners, uint _requiredSignatures, uint chainId) public { // Verify it can't be initializ
- [ok] init-set: init sets the owners and the threshold
    {"source": "0x141a01b4ec8e9424dec5b866c0f580d552007ac5", "file": "LiteSig.sol", "lines": [85, 86], "has": "owners = _owners;"}
    found: LiteSig.sol lines 85-86: owners = _owners; requiredSignatures = _requiredSignatures;
- [ok] logic-slot: the proxy runs the LiteSig logic
    {"storage": "0x4bc3c92673d06688c865248c6696ea7c52d1710e", "slot": "0xc5f16f0fcc639fa48a6947836d9850f504798523bf8c9a3a87d5876cf622bcf7", "is": "0x000000000000000000000000141a01b4ec8e9424dec5b866c0f580d552007ac5"}
    found: 0x000000000000000000000000141a01b4ec8e9424dec5b866c0f580d552007ac5
- [ok] required: two signatures are required
    {"call": "0x4bc3c92673d06688c865248c6696ea7c52d1710e", "fn": "requiredSignatures()(uint256)", "is": 2}
    found: 2
- [ok] nonce: the wallet has never executed a transaction
    {"call": "0x4bc3c92673d06688c865248c6696ea7c52d1710e", "fn": "nonce()(uint256)", "is": 0}
    found: 0
- [ok] owner0: first owner
    {"call": "0x4bc3c92673d06688c865248c6696ea7c52d1710e", "fn": "owners(uint256)(address)", "args": [0], "is": "0x75619a3bfa0ec8317b6862465df9ec49a7b197bb"}
    found: 0x75619a3bfa0ec8317b6862465df9ec49a7b197bb
- [ok] owner1: second owner
    {"call": "0x4bc3c92673d06688c865248c6696ea7c52d1710e", "fn": "owners(uint256)(address)", "args": [1], "is": "0xa1928477e339e985d3ec66fee94de7bdd2ac5650"}
    found: 0xa1928477e339e985d3ec66fee94de7bdd2ac5650
- [ok] owner2: third owner
    {"call": "0x4bc3c92673d06688c865248c6696ea7c52d1710e", "fn": "owners(uint256)(address)", "args": [2], "is": "0xd007a6f8597c154912b18a397ea4ffbaa894112f"}
    found: 0xd007a6f8597c154912b18a397ea4ffbaa894112f
- [ok] owner3: there is no fourth owner
    {"call": "0x4bc3c92673d06688c865248c6696ea7c52d1710e", "fn": "owners(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] code0: the first owner has no code
    {"code": "0x75619a3bfa0ec8317b6862465df9ec49a7b197bb", "is": "empty"}
    found: empty, 0 bytes
- [ok] code1: the second owner has no code
    {"code": "0xa1928477e339e985d3ec66fee94de7bdd2ac5650", "is": "empty"}
    found: empty, 0 bytes
- [ok] code2: the third owner has no code
    {"code": "0xd007a6f8597c154912b18a397ea4ffbaa894112f", "is": "empty"}
    found: empty, 0 bytes
- [ok] eth: the wallet holds 13.19 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x4bc3c92673d06688c865248c6696ea7c52d1710e"], "is": 13187338080000000000}
    found: 13187338080000000000
