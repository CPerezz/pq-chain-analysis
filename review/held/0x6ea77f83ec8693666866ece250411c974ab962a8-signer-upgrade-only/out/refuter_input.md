# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Exchanger's owner signatures stop if the owner's account takes real code

Contract: LeftoverExchanger 0x6ea77f83ec8693666866ece250411c974ab962a8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x6ea77f83ec8693666866ece250411c974ab962a8#code)

Why this severity: Breaks only if the owner key moves to real code; the owner can still act by calling the contract directly.

What happens: This exchanger signs for itself (ERC-1271) only when the signature recovers to its owner key, fixed at deployment. If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can still do the same by calling the contract directly.

What the team can do: Act through the owner's direct calls instead of signed orders before moving the owner account to real code.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x6ea77f83ec8693666866ece250411c974ab962a8#code) accepts a signature only if ECDSA recovers the immutable owner.

# Sentences of What happens

- what-1: This exchanger signs for itself (ERC-1271) only when the signature recovers to its owner key, fixed at deployment.  (checks: erc1271, immutable, ctor)
- what-2: If that key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.  (checks: erc1271, recover-gas)
- what-3: The owner can still do the same by calling the contract directly.  (checks: onlyowner, direct-calls, makecalls)

# Other parts and their checks

- evidence-1: checks erc1271, immutable
- justification: checks immutable, erc1271, direct-calls, makecalls
- action: checks direct-calls, makecalls
- whose (operator): checks onlyowner, rescue
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] erc1271: a signature counts only if it recovers to the owner
    {"source": "0x6ea77f83ec8693666866ece250411c974ab962a8", "file": "contracts/LeftoverExchanger.sol", "line": 74, "has": "if (ECDSA.recover(hash, signature) == _OWNER) magicValue = this.isValidSignature.selector;"}
    found: contracts/LeftoverExchanger.sol lines 74-74: if (ECDSA.recover(hash, signature) == _OWNER) magicValue = this.isValidSignature.selector;
- [ok] immutable: the owner is immutable
    {"source": "0x6ea77f83ec8693666866ece250411c974ab962a8", "file": "contracts/LeftoverExchanger.sol", "line": 19, "has": "address private immutable _OWNER;"}
    found: contracts/LeftoverExchanger.sol lines 19-19: address private immutable _OWNER;
- [ok] ctor: the owner is set only in the constructor
    {"source": "0x6ea77f83ec8693666866ece250411c974ab962a8", "file": "contracts/LeftoverExchanger.sol", "lines": [25, 27], "has": "_OWNER = owner;"}
    found: contracts/LeftoverExchanger.sol lines 25-27: constructor(IWETH weth, address owner) BalanceManager(weth) { _OWNER = owner; }
- [ok] onlyowner: owner functions check the caller, not a signature
    {"source": "0x6ea77f83ec8693666866ece250411c974ab962a8", "file": "contracts/LeftoverExchanger.sol", "line": 30, "has": "if(msg.sender != _OWNER) revert OnlyOwner();"}
    found: contracts/LeftoverExchanger.sol lines 30-30: if(msg.sender != _OWNER) revert OnlyOwner();
- [ok] rescue: funds held go to the owner
    {"source": "0x6ea77f83ec8693666866ece250411c974ab962a8", "file": "contracts/BalanceManager.sol", "lines": [203, 204], "has": "function rescueEther() external onlyOwner {"}
    found: contracts/BalanceManager.sol lines 203-204: function rescueEther() external onlyOwner { (bool success, ) = payable(msg.sender).call{value: address(this).balance}(""
- [ok] recover-gas: the recovery gets all gas
    {"source": "0x6ea77f83ec8693666866ece250411c974ab962a8", "file": "@1inch/solidity-utils/contracts/libraries/ECDSA.sol", "line": 125, "has": "pop(staticcall(gas(), 0x1, ptr, 0x80, 0, 0x20))"}
    found: @1inch/solidity-utils/contracts/libraries/ECDSA.sol lines 125-125: pop(staticcall(gas(), 0x1, ptr, 0x80, 0, 0x20))
- [ok] owner-in-code: the runtime code embeds the owner key
    {"bytecode": "0x6ea77f83ec8693666866ece250411c974ab962a8", "has": "7f000000000000000000000000a98f85f55f259ef41548251c93409f1d60e804e4"}
    found: present in 8,359 bytes
- [ok] owner-eoa: the owner key's account has no code
    {"code": "0xa98f85f55f259ef41548251c93409f1d60e804e4", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-live: the owner key is live
    {"nonce": "0xa98f85f55f259ef41548251c93409f1d60e804e4", "min": 12906}
    found: 12906
- [ok] direct-calls: the owner can make the contract call anything directly
    {"source": "0x6ea77f83ec8693666866ece250411c974ab962a8", "file": "contracts/BalanceManager.sol", "line": 45, "has": "function arbitraryCalls(address[] calldata targets, bytes[] calldata arguments, uint256[] calldata values) public payable onlyOwner {"}
    found: contracts/BalanceManager.sol lines 45-45: function arbitraryCalls(address[] calldata targets, bytes[] calldata arguments, uint256[] calldata values) public payabl
- [ok] makecalls: a second direct call path for the owner
    {"source": "0x6ea77f83ec8693666866ece250411c974ab962a8", "file": "contracts/LeftoverExchanger.sol", "line": 57, "has": "function makeCalls(Call[] calldata calls) public payable onlyOwner {"}
    found: contracts/LeftoverExchanger.sol lines 57-57: function makeCalls(Call[] calldata calls) public payable onlyOwner {
