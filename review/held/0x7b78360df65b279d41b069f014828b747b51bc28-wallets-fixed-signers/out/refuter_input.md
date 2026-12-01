# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SimpleMultiSig 2-of-3 wallet locks once two fixed owners take real code

Contract: SimpleMultiSig 0x7b78360df65b279d41b069f014828b747b51bc28
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $760, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x7b78360df65b279d41b069f014828b747b51bc28#code)

Why this severity: Nothing breaks unless two owners move their accounts to real code; the owners are fixed.

What happens: This wallet runs a transfer only when 2 of its 3 fixed owners sign it with ECDSA; anyone may submit it. An owner whose account takes real code no longer counts; an EIP-7702 delegation still does. Two such owners lock the 0.42 ETH it holds for good.

What the team can do: Move the ETH out with a signed execute before a second owner moves its account to real code.

Evidence:
- [execute](https://etherscan.io/address/0x7b78360df65b279d41b069f014828b747b51bc28#code) recovers each signature with ecrecover and requires a stored owner.
- [The wallet](https://etherscan.io/address/0x7b78360df65b279d41b069f014828b747b51bc28) holds 0.42111 ETH; none of its three owners holds code or has sent a transaction.

# Sentences of What happens

- what-1: This wallet runs a transfer only when 2 of its 3 fixed owners sign it with ECDSA; anyone may submit it.  (checks: ctor, recover, len, executor, threshold, owner0, owner1, owner2)
- what-2: An owner whose account takes real code no longer counts; an EIP-7702 delegation still does.  (checks: recover)
- what-3: Two such owners lock the 0.42 ETH it holds for good.  (checks: len, threshold, ctor, bal)

# Other parts and their checks

- evidence-1: checks recover, exec
- evidence-2: checks bal, c0, c1, c2, n0, n1, n2
- justification: checks ctor, recover, threshold
- action: checks exec, call, threshold
- whose (users): checks owner0, owner1, owner2, bal
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] ctor: the constructor writes the owners and the threshold
    {"source": "0x7b78360df65b279d41b069f014828b747b51bc28", "file": "SimpleMultiSig.sol", "lines": [31, 49], "has": "ownersArr = owners_;"}
    found: SimpleMultiSig.sol lines 31-49: constructor(uint threshold_, address[] owners_, uint chainId) public { require(owners_.length <= 10 && threshold_ <= own
- [ok] exec: execute is the wallet's only spending function
    {"source": "0x7b78360df65b279d41b069f014828b747b51bc28", "file": "SimpleMultiSig.sol", "line": 52, "has": "function execute("}
    found: SimpleMultiSig.sol lines 52-52: function execute(uint8[] sigV, bytes32[] sigR, bytes32[] sigS, address destination, uint value, bytes data, address exec
- [ok] len: execute requires exactly threshold signatures
    {"source": "0x7b78360df65b279d41b069f014828b747b51bc28", "file": "SimpleMultiSig.sol", "line": 53, "has": "require(sigR.length == threshold);"}
    found: SimpleMultiSig.sol lines 53-53: require(sigR.length == threshold);
- [ok] executor: the executor only limits who submits; with zero anyone may
    {"source": "0x7b78360df65b279d41b069f014828b747b51bc28", "file": "SimpleMultiSig.sol", "line": 55, "has": "require(executor == msg.sender || executor == address(0));"}
    found: SimpleMultiSig.sol lines 55-55: require(executor == msg.sender || executor == address(0));
- [ok] recover: each signature is recovered with ecrecover and must be a stored owner
    {"source": "0x7b78360df65b279d41b069f014828b747b51bc28", "file": "SimpleMultiSig.sol", "lines": [63, 64], "has": "require(recovered > lastAdd && isOwner[recovered]);"}
    found: SimpleMultiSig.sol lines 63-64: address recovered = ecrecover(totalHash, sigV[i], sigR[i], sigS[i]); require(recovered > lastAdd && isOwner[recovered]);
- [ok] call: after the signatures pass, execute sends the value and data the owners signed
    {"source": "0x7b78360df65b279d41b069f014828b747b51bc28", "file": "SimpleMultiSig.sol", "line": 73, "has": "call(gasLimit, destination, value, add(data, 0x20), mload(data), 0, 0)"}
    found: SimpleMultiSig.sol lines 73-73: assembly { success := call(gasLimit, destination, value, add(data, 0x20), mload(data), 0, 0) }
- [ok] threshold: two signatures are required
    {"call": "0x7b78360df65b279d41b069f014828b747b51bc28", "fn": "threshold()(uint256)", "is": "2"}
    found: 2
- [ok] owners-len: the wallet stores three owners
    {"storage": "0x7b78360df65b279d41b069f014828b747b51bc28", "slot": "0x3", "is": "0x0000000000000000000000000000000000000000000000000000000000000003"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000003
- [ok] owner0: owner 1
    {"call": "0x7b78360df65b279d41b069f014828b747b51bc28", "fn": "ownersArr(uint256)(address)", "args": ["0"], "is": "0x5bcc3ca0ed389a70163410ed8fa6e66d06287f25"}
    found: 0x5bcc3ca0ed389a70163410ed8fa6e66d06287f25
- [ok] owner1: owner 2
    {"call": "0x7b78360df65b279d41b069f014828b747b51bc28", "fn": "ownersArr(uint256)(address)", "args": ["1"], "is": "0xae161677a4d56719d024b93ec374d6761d546974"}
    found: 0xae161677a4d56719d024b93ec374d6761d546974
- [ok] owner2: owner 3
    {"call": "0x7b78360df65b279d41b069f014828b747b51bc28", "fn": "ownersArr(uint256)(address)", "args": ["2"], "is": "0xb7463f1847558a6bd5053231f16e55bc2e534f8c"}
    found: 0xb7463f1847558a6bd5053231f16e55bc2e534f8c
- [ok] c0: owner 1 holds no code
    {"code": "0x5bcc3ca0ed389a70163410ed8fa6e66d06287f25", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 2 holds no code
    {"code": "0xae161677a4d56719d024b93ec374d6761d546974", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 3 holds no code
    {"code": "0xb7463f1847558a6bd5053231f16e55bc2e534f8c", "is": "empty"}
    found: empty, 0 bytes
- [ok] n0: owner 1 has never sent a transaction
    {"nonce": "0x5bcc3ca0ed389a70163410ed8fa6e66d06287f25", "is": 0}
    found: 0
- [ok] n1: owner 2 has never sent a transaction
    {"nonce": "0xae161677a4d56719d024b93ec374d6761d546974", "is": 0}
    found: 0
- [ok] n2: owner 3 has never sent a transaction
    {"nonce": "0xb7463f1847558a6bd5053231f16e55bc2e534f8c", "is": 0}
    found: 0
- [ok] bal: the wallet holds 0.42111 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x7b78360df65b279d41b069f014828b747b51bc28"], "is": "421110000000000000"}
    found: 421110000000000000
