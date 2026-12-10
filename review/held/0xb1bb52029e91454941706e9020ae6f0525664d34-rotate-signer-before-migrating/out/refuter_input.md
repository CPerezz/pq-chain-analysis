# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
RAMP bridge validators must be replaced before they move to real code

Contract: EternalStorageProxy 0xb1bb52029e91454941706e9020ae6f0525664d34
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xb1bb52029e91454941706e9020ae6f0525664d34#code)

Why this severity: Works until a validator moves to real code; the validator contract's owner can replace a validator first.

What happens: This bridge releases locked RAMP when two of its two validators sign the withdrawal with ECDSA. If a validator moves its account to real code, withdrawals stop until the owner replaces it; an EIP-7702 delegation keeps working.

What the team can do: Replace a validator with addValidator and removeValidator before its account moves to real code.

Evidence:
- [executeSignatures](https://etherscan.io/address/0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e#code), the same code as this bridge's, recovers each signature with ecrecover and requires a listed validator.
- [addValidator and removeValidator](https://etherscan.io/address/0x08aa27d9530699a40327a1257be7ad15dc43888e#code) let the validator contract's owner replace a validator.

# Sentences of What happens

- what-1: This bridge releases locked RAMP when two of its two validators sign the withdrawal with ECDSA.  (checks: exec, ecdsa, isval, release, req, list, vc, token, same1, same1t, same2, same2t, sel)
- what-2: If a validator moves its account to real code, withdrawals stop until the owner replaces it; an EIP-7702 delegation keeps working.  (checks: ecdsa, isval, v1code, v2code, add, remove, vowner)

# Other parts and their checks

- evidence-1: checks exec, ecdsa, isval, same1, same1t, same2, same2t
- evidence-2: checks add, remove, onlyowner, vowner
- justification: checks ecdsa, isval, req, add, remove, onlyowner, vowner
- action: checks add, remove, vowner
- whose (users): checks deposit, noclaim, token, bal
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"proxy_of": "0x8f9e9cc963fb9f1c080f349371ef265b37cbe9f8", "upgradeable": "yes"}

# The author's checks, as run

- [ok] slot8: the proxy keeps its implementation, 0x8f9e9cc9, in storage slot 8
    {"storage": "0xb1bb52029e91454941706e9020ae6f0525664d34", "slot": "0x8", "is": "0x0000000000000000000000008f9e9cc963fb9f1c080f349371ef265b37cbe9f8"}
    found: 0x0000000000000000000000008f9e9cc963fb9f1c080f349371ef265b37cbe9f8
- [ok] upgrade: the upgradeability owner can change the implementation
    {"source": "0xb1bb52029e91454941706e9020ae6f0525664d34", "file": ".sol", "line": 300, "has": "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"}
    found: .sol lines 300-300: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
- [ok] upowner: the proxy's upgradeability owner is 0x8a63fe8f
    {"call": "0xb1bb52029e91454941706e9020ae6f0525664d34", "fn": "upgradeabilityOwner()(address)", "is": "0x8a63fe8fc68c6dee1201d85637b188c9f096a14f"}
    found: 0x8a63fe8fc68c6dee1201d85637b188c9f096a14f
- [ok] same1: the implementation's runtime code starts with these bytes
    {"bytecode": "0x8f9e9cc963fb9f1c080f349371ef265b37cbe9f8", "has": "0x60806040526004361061019d5763ffffffff60e060020a60003504166301e4f53a81146101a25780631dcea427146101c857806321d800ec146101f9578063232a2c1d146102255780632bd0bb0514610269578063392e53cd146102935780633dd95d1b146102a85780633e6968b6146102c05780633f0a"}
    found: present in 11,059 bytes
- [ok] same1t: the verified ForeignBridgeErcToErc at 0x13bb76fe starts with the same bytes
    {"bytecode": "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e", "has": "0x60806040526004361061019d5763ffffffff60e060020a60003504166301e4f53a81146101a25780631dcea427146101c857806321d800ec146101f9578063232a2c1d146102255780632bd0bb0514610269578063392e53cd146102935780633dd95d1b146102a85780633e6968b6146102c05780633f0a"}
    found: present in 11,059 bytes
- [ok] same2: the implementation's code ends, before its metadata, with these bytes
    {"bytecode": "0x8f9e9cc963fb9f1c080f349371ef265b37cbe9f8", "has": "0x1781528251606093600093909290918491828a5af1600051935083925080801561019d575050600083511115612acf57811515612acf57600080fd5b505050505050565b604051602180612ae7833901905600608060405260405160208060218339810160405251600160a060020a038116ff00"}
    found: present in 11,059 bytes
- [ok] same2t: the verified twin 0x13bb76fe ends with the same bytes
    {"bytecode": "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e", "has": "0x1781528251606093600093909290918491828a5af1600051935083925080801561019d575050600083511115612acf57811515612acf57600080fd5b505050505050565b604051602180612ae7833901905600608060405260405160208060218339810160405251600160a060020a038116ff00"}
    found: present in 11,059 bytes
- [ok] sel: the implementation has the signed withdrawal function
    {"selector": "0x8f9e9cc963fb9f1c080f349371ef265b37cbe9f8", "fn": "executeSignatures(uint8[],bytes32[],bytes32[],bytes)"}
    found: 0x232a2c1d present
- [ok] exec: executeSignatures checks the validators' signatures before paying
    {"source": "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e", "file": "ForeignBridgeErcToErc.sol", "line": 753, "has": "Message.hasEnoughValidSignatures(message, vs, rs, ss, validatorContract(), false);"}
    found: ForeignBridgeErcToErc.sol lines 753-753: Message.hasEnoughValidSignatures(message, vs, rs, ss, validatorContract(), false);
- [ok] ecdsa: each signature is recovered with ecrecover
    {"source": "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e", "file": "ForeignBridgeErcToErc.sol", "line": 222, "has": "address recoveredAddress = ecrecover(hash, _vs[i], _rs[i], _ss[i]);"}
    found: ForeignBridgeErcToErc.sol lines 222-222: address recoveredAddress = ecrecover(hash, _vs[i], _rs[i], _ss[i]);
- [ok] isval: the recovered address must be a listed validator
    {"source": "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e", "file": "ForeignBridgeErcToErc.sol", "line": 223, "has": "require(_validatorContract.isValidator(recoveredAddress));"}
    found: ForeignBridgeErcToErc.sol lines 223-223: require(_validatorContract.isValidator(recoveredAddress));
- [ok] release: a relayed withdrawal transfers the bridged token to the recipient
    {"source": "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e", "file": "ForeignBridgeErcToErc.sol", "line": 842, "has": "return erc20token().transfer(_recipient, amount);"}
    found: ForeignBridgeErcToErc.sol lines 842-842: return erc20token().transfer(_recipient, amount);
- [ok] noclaim: claimTokens cannot take the bridged token
    {"source": "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e", "file": "ForeignBridgeErcToErc.sol", "line": 831, "has": "require(_token != address(erc20token()));"}
    found: ForeignBridgeErcToErc.sol lines 831-831: require(_token != address(erc20token()));
- [ok] deposit: users deposit the bridged token into the bridge with relayTokens
    {"source": "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e", "file": "ForeignBridgeErcToErc.sol", "line": 882, "has": "erc20token().transferFrom(_sender, address(this), _amount);"}
    found: ForeignBridgeErcToErc.sol lines 882-882: erc20token().transferFrom(_sender, address(this), _amount);
- [ok] vc: the bridge trusts the validator contract 0xccc7b386
    {"call": "0xb1bb52029e91454941706e9020ae6f0525664d34", "fn": "validatorContract()(address)", "is": "0xccc7b38640c8424df23e99bd08849ffc51f744ed"}
    found: 0xccc7b38640c8424df23e99bd08849ffc51f744ed
- [ok] token: the bridged token is RAMP
    {"call": "0xb1bb52029e91454941706e9020ae6f0525664d34", "fn": "erc20token()(address)", "is": "0x33d0568941c0c64ff7e0fb4fba0b11bd37deed9f"}
    found: 0x33d0568941c0c64ff7e0fb4fba0b11bd37deed9f
- [ok] bal: the bridge holds 6,842,642.87 RAMP
    {"call": "0x33d0568941c0c64ff7e0fb4fba0b11bd37deed9f", "fn": "balanceOf(address)(uint256)", "args": ["0xb1bb52029e91454941706e9020ae6f0525664d34"], "is": "6842642867150257161857334"}
    found: 6842642867150257161857334
- [ok] req: two validator signatures are required
    {"call": "0xccc7b38640c8424df23e99bd08849ffc51f744ed", "fn": "requiredSignatures()(uint256)", "is": "2"}
    found: 2
- [ok] list: the validator contract lists two validators
    {"call": "0xccc7b38640c8424df23e99bd08849ffc51f744ed", "fn": "validatorList()(address[])", "is": ["0x9492f913e5886b2fe9558604b6a7747d1d4a16bc", "0x0d42355dc04dd0afdc7c5c96b467493936596968"]}
    found: ('0x9492f913e5886b2fe9558604b6a7747d1d4a16bc', '0x0d42355dc04dd0afdc7c5c96b467493936596968')
- [ok] v1code: validator 0x9492f913 has no code today
    {"code": "0x9492f913e5886b2fe9558604b6a7747d1d4a16bc", "is": "empty"}
    found: empty, 0 bytes
- [ok] v2code: validator 0x0d42355d has no code today
    {"code": "0x0d42355dc04dd0afdc7c5c96b467493936596968", "is": "empty"}
    found: empty, 0 bytes
- [ok] vimpl: the validator contract runs the BridgeValidators code at 0x08aa27d9
    {"call": "0xccc7b38640c8424df23e99bd08849ffc51f744ed", "fn": "implementation()(address)", "is": "0x08aa27d9530699a40327a1257be7ad15dc43888e"}
    found: 0x08aa27d9530699a40327a1257be7ad15dc43888e
- [ok] add: the owner can add a validator
    {"source": "0x08aa27d9530699a40327a1257be7ad15dc43888e", "file": "BridgeValidators.sol", "lines": [356, 359], "has": "function addValidator(address _validator) external onlyOwner {"}
    found: BridgeValidators.sol lines 356-359: function addValidator(address _validator) external onlyOwner { _addValidator(_validator); emit ValidatorAdded(_validator
- [ok] remove: the owner can remove a validator
    {"source": "0x08aa27d9530699a40327a1257be7ad15dc43888e", "file": "BridgeValidators.sol", "lines": [361, 364], "has": "function removeValidator(address _validator) external onlyOwner {"}
    found: BridgeValidators.sol lines 361-364: function removeValidator(address _validator) external onlyOwner { _removeValidator(_validator); emit ValidatorRemoved(_v
- [ok] onlyowner: onlyOwner admits only the owner
    {"source": "0x08aa27d9530699a40327a1257be7ad15dc43888e", "file": "BridgeValidators.sol", "line": 52, "has": "require(msg.sender == owner());"}
    found: BridgeValidators.sol lines 52-52: require(msg.sender == owner());
- [ok] vowner: the validator contract's owner is 0xc37bb852
    {"call": "0xccc7b38640c8424df23e99bd08849ffc51f744ed", "fn": "owner()(address)", "is": "0xc37bb852641072ff9884d2d917a1bca54bf8d45e"}
    found: 0xc37bb852641072ff9884d2d917a1bca54bf8d45e
- [ok] vownercode: the validator contract's owner has no code
    {"code": "0xc37bb852641072ff9884d2d917a1bca54bf8d45e", "is": "empty"}
    found: empty, 0 bytes
- [ok] vownernonce: the validator contract's owner has never sent a transaction
    {"nonce": "0xc37bb852641072ff9884d2d917a1bca54bf8d45e", "is": 0}
    found: 0
- [ok] vupowner: the validator contract's upgradeability owner is 0x8a63fe8f, the same as the bridge's
    {"call": "0xccc7b38640c8424df23e99bd08849ffc51f744ed", "fn": "upgradeabilityOwner()(address)", "is": "0x8a63fe8fc68c6dee1201d85637b188c9f096a14f"}
    found: 0x8a63fe8fc68c6dee1201d85637b188c9f096a14f
- [ok] upnonce: the upgradeability owner has never sent a transaction
    {"nonce": "0x8a63fe8fc68c6dee1201d85637b188c9f096a14f", "is": 0}
    found: 0
