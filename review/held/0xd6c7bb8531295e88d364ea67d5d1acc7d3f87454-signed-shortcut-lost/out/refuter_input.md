# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Fautor token permits stop for holders whose accounts take real code

Contract: Fautor 0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $66, users' funds
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x807f7d9e85c4171b43fc080a865be0cfe80391e0#code)

Why this severity: A holder that moves to real code loses permit and signed delegation but keeps approve and delegate; nothing locks.

What happens: The Fautor token lets a holder approve a spender by an ECDSA-signed permit or by calling approve, and delegate votes by signature or directly. A holder whose account takes real code loses both signed paths and keeps the direct calls; an EIP-7702 delegation keeps working.

What the team can do: Tell holders whose accounts take real code to call approve and delegate directly instead of signing permits.

Evidence:
- [permit](https://etherscan.io/address/0x807f7d9e85c4171b43fc080a865be0cfe80391e0#code) recovers the signer with ECDSA and sets the allowance only if it is the owner; approve takes no signature.
- [delegateBySig](https://etherscan.io/address/0x807f7d9e85c4171b43fc080a865be0cfe80391e0#code) delegates the recovered signer's votes; delegate does the same for the caller.
- [The token](https://etherscan.io/address/0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454#readProxyContract) has a supply of 2,500,000,000 and is not paused at the block.

# Sentences of What happens

- what-1: The Fautor token lets a holder approve a spender by an ECDSA-signed permit or by calling approve, and delegate votes by signature or directly.  (checks: name, inherits, permit-recover, permit-match, approve, delegate-sig, delegate-direct)
- what-2: A holder whose account takes real code loses both signed paths and keeps the direct calls; an EIP-7702 delegation keeps working.  (checks: ecdsa-zero, permit-match, approve-call, delegate-direct)

# Other parts and their checks

- evidence-1: checks permit-recover, permit-match, permit-approve, approve
- evidence-2: checks delegate-sig, delegate-direct
- evidence-3: checks supply, paused, impl
- justification: checks permit-match, approve, delegate-sig, delegate-direct
- action: checks approve, approve-call, delegate-direct
- whose (users): checks permit-match, approve, supply
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] name: the token is named Fautor
    {"call": "0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454", "fn": "name()(string)", "is": "Fautor"}
    found: Fautor
- [ok] impl: the proxy runs the Fautor implementation
    {"storage": "0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000807f7d9e85c4171b43fc080a865be0cfe80391e0"}
    found: 0x000000000000000000000000807f7d9e85c4171b43fc080a865be0cfe80391e0
- [ok] inherits: Fautor inherits OpenZeppelin's permit and votes extensions
    {"source": "0x807f7d9e85c4171b43fc080a865be0cfe80391e0", "file": "contracts/fautor_token.sol", "line": 15, "has": "ERC20PermitUpgradeable, ERC20VotesUpgradeable"}
    found: contracts/fautor_token.sol lines 15-15: contract Fautor is Initializable, ERC20Upgradeable, ERC20BurnableUpgradeable, ERC20SnapshotUpgradeable, AccessControlUpg
- [ok] permit-recover: permit recovers the signer with ECDSA
    {"source": "0x807f7d9e85c4171b43fc080a865be0cfe80391e0", "file": "https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 71, "has": "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"}
    found: https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 71-71: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
- [ok] permit-match: the recovered signer must be the owner named in the call
    {"source": "0x807f7d9e85c4171b43fc080a865be0cfe80391e0", "file": "https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 72, "has": "require(signer == owner, \"ERC20Permit: invalid signature\");"}
    found: https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 72-72: require(signer == owner, "ERC20Permit: invalid signature");
- [ok] permit-approve: permit then sets the owner's allowance
    {"source": "0x807f7d9e85c4171b43fc080a865be0cfe80391e0", "file": "https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol", "line": 74, "has": "_approve(owner, spender, value);"}
    found: https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol lines 74-74: _approve(owner, spender, value);
- [ok] approve: approve sets the caller's own allowance through the same routine, with no signature
    {"source": "0x807f7d9e85c4171b43fc080a865be0cfe80391e0", "file": "https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol", "lines": [141, 143], "has": "_approve(owner, spender, amount);"}
    found: https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol lines 141-143: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner = _msgSender();
- [ok] delegate-sig: delegateBySig recovers the signer with ECDSA and delegates its votes
    {"source": "0x807f7d9e85c4171b43fc080a865be0cfe80391e0", "file": "https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol", "lines": [182, 189], "has": "_delegate(signer, delegatee);"}
    found: https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol lines 182-189: address signer = ECDSAUpgradeable.recover( _hashTypedDataV4(keccak256(abi.encode(_DELEGATION_TYPEHASH, delegatee, nonce,
- [ok] delegate-direct: delegate lets the caller delegate its own votes without a signature
    {"source": "0x807f7d9e85c4171b43fc080a865be0cfe80391e0", "file": "https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol", "lines": [166, 167], "has": "_delegate(_msgSender(), delegatee);"}
    found: https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol lines 166-167: function delegate(address delegatee) public virtual override { _delegate(_msgSender(), delegatee);
- [ok] ecdsa-zero: a recovery that returns nothing is an invalid signature
    {"source": "0x807f7d9e85c4171b43fc080a865be0cfe80391e0", "file": "https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol", "lines": [139, 141], "has": "if (signer == address(0)) {"}
    found: https://github.com/OpenZeppelin/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol lines 139-141: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] approve-call: any account can call approve directly at the block
    {"call": "0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454", "fn": "approve(address,uint256)(bool)", "args": ["0x000000000000000000000000000000000000dEaD", 1], "from": "0x000000000000000000000000000000000000bEEF", "is": true}
    found: True
- [ok] supply: 2.5 billion tokens exist at the block
    {"call": "0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454", "fn": "totalSupply()(uint256)", "is": "2500000000000000000000000000"}
    found: 2500000000000000000000000000
- [ok] paused: the token is not paused at the block
    {"call": "0xd6c7bb8531295e88d364ea67d5d1acc7d3f87454", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] no-1271: the code never asks a signer through ERC-1271
    {"selector": "0x807f7d9e85c4171b43fc080a865be0cfe80391e0", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
