# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
USDT bridge validator must be replaced before it moves to real code

Contract: EternalStorageProxy 0xf208fdab10503295e74c877a4d6b1d840deb8e4f
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, users' funds
Activity: not established
Upgradeable: yes
Code: bytecode (https://etherscan.io/address/0xf208fdab10503295e74c877a4d6b1d840deb8e4f#code)

Why this severity: Works until its one validator moves to real code; the validator contract's owner can replace it first.

What happens: This bridge releases locked USDT when its one listed validator signs the withdrawal with ECDSA. If that validator moves its account to real code, withdrawals stop until the owner replaces it; an EIP-7702 delegation keeps working.

What the team can do: Replace the validator with addValidator and removeValidator before its account moves to real code.

Evidence:
- [executeSignatures](https://etherscan.io/address/0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e#code), the same code as this bridge's, recovers each signature with ecrecover and requires a listed validator.
- [addValidator and removeValidator](https://etherscan.io/address/0x08aa27d9530699a40327a1257be7ad15dc43888e#code), the same code as this bridge's validator contract's, let its owner replace a validator.

# Sentences of What happens

- what-1: This bridge releases locked USDT when its one listed validator signs the withdrawal with ECDSA.  (checks: same1, same1t, same2, same2t, sel, exec, ecdsa, isval, release, token, vc, req, list)
- what-2: If that validator moves its account to real code, withdrawals stop until the owner replaces it; an EIP-7702 delegation keeps working.  (checks: ecdsa, isval, add, remove, vowner, vcode)

# Other parts and their checks

- evidence-1: checks same1, same1t, same2, same2t, exec, ecdsa, isval
- evidence-2: checks vsame1, vsame1t, vsame2, vsame2t, vimpl, add, remove, onlyowner, vowner
- justification: checks ecdsa, isval, req, add, remove, onlyowner, vowner
- action: checks add, remove, vowner
- whose (users): checks token, deposit, noclaim, bal
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"proxy_of": "0xa740d5eb72f91db9adbd7250b30cfd8fac88889d", "upgradeable": "yes"}

# The author's checks, as run

- [ok] slot8: the proxy keeps its implementation, 0xa740d5eb, in storage slot 8
    {"storage": "0xf208fdab10503295e74c877a4d6b1d840deb8e4f", "slot": "0x8", "is": "0x000000000000000000000000a740d5eb72f91db9adbd7250b30cfd8fac88889d"}
    found: 0x000000000000000000000000a740d5eb72f91db9adbd7250b30cfd8fac88889d
- [ok] upgrade: the upgradeability owner can change the implementation
    {"source": "0xf208fdab10503295e74c877a4d6b1d840deb8e4f", "file": "EternalStorageProxy.sol", "line": 305, "has": "function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {"}
    found: EternalStorageProxy.sol lines 305-305: function upgradeTo(uint256 version, address implementation) public onlyUpgradeabilityOwner {
- [ok] upowner: the proxy's upgradeability owner is 0xd050d300
    {"call": "0xf208fdab10503295e74c877a4d6b1d840deb8e4f", "fn": "upgradeabilityOwner()(address)", "is": "0xd050d300ff0db28b9229dde3ce12199b9828f470"}
    found: 0xd050d300ff0db28b9229dde3ce12199b9828f470
- [ok] same1: the implementation's runtime code starts with these bytes
    {"bytecode": "0xa740d5eb72f91db9adbd7250b30cfd8fac88889d", "has": "0x60806040526004361061019d5763ffffffff60e060020a60003504166301e4f53a81146101a25780631dcea427146101c857806321d800ec146101f9578063232a2c1d146102255780632bd0bb0514610269578063392e53cd146102935780633dd95d1b146102a85780633e6968b6146102c05780633f0a"}
    found: present in 11,059 bytes
- [ok] same1t: the verified ForeignBridgeErcToErc at 0x13bb76fe starts with the same bytes
    {"bytecode": "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e", "has": "0x60806040526004361061019d5763ffffffff60e060020a60003504166301e4f53a81146101a25780631dcea427146101c857806321d800ec146101f9578063232a2c1d146102255780632bd0bb0514610269578063392e53cd146102935780633dd95d1b146102a85780633e6968b6146102c05780633f0a"}
    found: present in 11,059 bytes
- [ok] same2: the implementation's code ends, before its metadata, with these bytes
    {"bytecode": "0xa740d5eb72f91db9adbd7250b30cfd8fac88889d", "has": "0x1781528251606093600093909290918491828a5af1600051935083925080801561019d575050600083511115612acf57811515612acf57600080fd5b505050505050565b604051602180612ae7833901905600608060405260405160208060218339810160405251600160a060020a038116ff00"}
    found: present in 11,059 bytes
- [ok] same2t: the verified twin 0x13bb76fe ends with the same bytes
    {"bytecode": "0x13bb76fe2d6f25776a11ee9fd0e5beb55652b97e", "has": "0x1781528251606093600093909290918491828a5af1600051935083925080801561019d575050600083511115612acf57811515612acf57600080fd5b505050505050565b604051602180612ae7833901905600608060405260405160208060218339810160405251600160a060020a038116ff00"}
    found: present in 11,059 bytes
- [ok] sel: the implementation has the signed withdrawal function
    {"selector": "0xa740d5eb72f91db9adbd7250b30cfd8fac88889d", "fn": "executeSignatures(uint8[],bytes32[],bytes32[],bytes)"}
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
- [ok] vc: the bridge trusts the validator contract 0x23f26744
    {"call": "0xf208fdab10503295e74c877a4d6b1d840deb8e4f", "fn": "validatorContract()(address)", "is": "0x23f267441a9b947d7cc8b7b7ad6b50565691933e"}
    found: 0x23f267441a9b947d7cc8b7b7ad6b50565691933e
- [ok] token: the bridged token is USDT
    {"call": "0xf208fdab10503295e74c877a4d6b1d840deb8e4f", "fn": "erc20token()(address)", "is": "0xdac17f958d2ee523a2206206994597c13d831ec7"}
    found: 0xdac17f958d2ee523a2206206994597c13d831ec7
- [ok] bal: the bridge holds 1.99 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xf208fdab10503295e74c877a4d6b1d840deb8e4f"], "is": "1986677"}
    found: 1986677
- [ok] req: one validator signature is required
    {"call": "0x23f267441a9b947d7cc8b7b7ad6b50565691933e", "fn": "requiredSignatures()(uint256)", "is": "1"}
    found: 1
- [ok] list: the validator contract lists one validator
    {"call": "0x23f267441a9b947d7cc8b7b7ad6b50565691933e", "fn": "validatorList()(address[])", "is": ["0x5951495c867914a0c8621f542aa1e41da17eb3c1"]}
    found: ('0x5951495c867914a0c8621f542aa1e41da17eb3c1',)
- [ok] vcode: the validator 0x5951495c has no code today
    {"code": "0x5951495c867914a0c8621f542aa1e41da17eb3c1", "is": "empty"}
    found: empty, 0 bytes
- [ok] vnonce: the validator has never sent a transaction on mainnet
    {"nonce": "0x5951495c867914a0c8621f542aa1e41da17eb3c1", "is": 0}
    found: 0
- [ok] vimpl: the validator contract runs the code at 0xf7f5c83b
    {"call": "0x23f267441a9b947d7cc8b7b7ad6b50565691933e", "fn": "implementation()(address)", "is": "0xf7f5c83bf4f7f5a8f51ff4cf4d2dfe0fc5e4a546"}
    found: 0xf7f5c83bf4f7f5a8f51ff4cf4d2dfe0fc5e4a546
- [ok] vsame1: the validator contract's code starts with these bytes
    {"bytecode": "0xf7f5c83bf4f7f5a8f51ff4cf4d2dfe0fc5e4a546", "has": "0x6080604052600436106100e55763ffffffff7c01000000000000000000000000000000000000000000000000000000006000350416630f43a67781146100ea5780632bda4eee14610111578063392e53cd1461015257806340a141ff1461017b5780634d238c8e1461019e57806352af719f146101bf5780"}
    found: present in 4,938 bytes
- [ok] vsame1t: the verified BridgeValidators at 0x08aa27d9 starts with the same bytes
    {"bytecode": "0x08aa27d9530699a40327a1257be7ad15dc43888e", "has": "0x6080604052600436106100e55763ffffffff7c01000000000000000000000000000000000000000000000000000000006000350416630f43a67781146100ea5780632bda4eee14610111578063392e53cd1461015257806340a141ff1461017b5780634d238c8e1461019e57806352af719f146101bf5780"}
    found: present in 4,938 bytes
- [ok] vsame2: the validator contract's code ends, before its metadata, with these bytes
    {"bytecode": "0xf7f5c83bf4f7f5a8f51ff4cf4d2dfe0fc5e4a546", "has": "0x1691161790526040805192909401829003909120865285019590955292909201600020805473ffffffffffffffffffffffffffffffffffffffff191690555050505050565b60008282111561130b57fe5b50900390565b81810182811015610d9557fe00"}
    found: present in 4,938 bytes
- [ok] vsame2t: the verified BridgeValidators 0x08aa27d9 ends with the same bytes
    {"bytecode": "0x08aa27d9530699a40327a1257be7ad15dc43888e", "has": "0x1691161790526040805192909401829003909120865285019590955292909201600020805473ffffffffffffffffffffffffffffffffffffffff191690555050505050565b60008282111561130b57fe5b50900390565b81810182811015610d9557fe00"}
    found: present in 4,938 bytes
- [ok] add: the owner can add a validator
    {"source": "0x08aa27d9530699a40327a1257be7ad15dc43888e", "file": "BridgeValidators.sol", "lines": [356, 359], "has": "function addValidator(address _validator) external onlyOwner {"}
    found: BridgeValidators.sol lines 356-359: function addValidator(address _validator) external onlyOwner { _addValidator(_validator); emit ValidatorAdded(_validator
- [ok] remove: the owner can remove a validator
    {"source": "0x08aa27d9530699a40327a1257be7ad15dc43888e", "file": "BridgeValidators.sol", "lines": [361, 364], "has": "function removeValidator(address _validator) external onlyOwner {"}
    found: BridgeValidators.sol lines 361-364: function removeValidator(address _validator) external onlyOwner { _removeValidator(_validator); emit ValidatorRemoved(_v
- [ok] onlyowner: onlyOwner admits only the owner
    {"source": "0x08aa27d9530699a40327a1257be7ad15dc43888e", "file": "BridgeValidators.sol", "line": 52, "has": "require(msg.sender == owner());"}
    found: BridgeValidators.sol lines 52-52: require(msg.sender == owner());
- [ok] vowner: the validator contract's owner is 0xd050d300
    {"call": "0x23f267441a9b947d7cc8b7b7ad6b50565691933e", "fn": "owner()(address)", "is": "0xd050d300ff0db28b9229dde3ce12199b9828f470"}
    found: 0xd050d300ff0db28b9229dde3ce12199b9828f470
- [ok] vownercode: the owner has no code
    {"code": "0xd050d300ff0db28b9229dde3ce12199b9828f470", "is": "empty"}
    found: empty, 0 bytes
- [ok] vownernonce: the owner has sent 37 transactions
    {"nonce": "0xd050d300ff0db28b9229dde3ce12199b9828f470", "is": 37}
    found: 37
- [ok] vupowner: the validator contract's upgradeability owner is the same key
    {"call": "0x23f267441a9b947d7cc8b7b7ad6b50565691933e", "fn": "upgradeabilityOwner()(address)", "is": "0xd050d300ff0db28b9229dde3ce12199b9828f470"}
    found: 0xd050d300ff0db28b9229dde3ce12199b9828f470
