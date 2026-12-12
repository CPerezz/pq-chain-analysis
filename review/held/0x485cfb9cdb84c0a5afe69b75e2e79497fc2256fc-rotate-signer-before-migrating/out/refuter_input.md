# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Identity owners whose accounts take real code lose signed DID updates

Contract: EthereumDIDRegistry 0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc#code)

Why this severity: Signed updates stop for an owner that moves to real code; that owner still makes them by direct call.

What happens: This registry lets an identity's owner change its owner, delegates and attributes by direct call or by an ECDSA signature anyone may submit. An owner whose account takes real code loses the signed path; an EIP-7702 delegation keeps it. Direct calls still work.

What the team can do: Tell identity owners that once their accounts take real code, signed updates fail and they must send changes by direct call.

Evidence:
- [checkSignature](https://etherscan.io/address/0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc#code) recovers the signer with ECDSA and reverts with bad_signature unless it is the identity's owner.
- The [direct functions](https://etherscan.io/address/0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc#code) make the same five changes when the caller is the identity's owner, with no signature.

# Sentences of What happens

- what-1: This registry lets an identity's owner change its owner, delegates and attributes by direct call or by an ECDSA signature anyone may submit.  (checks: owner-of, recover, match, signed-owner, signed-delegate, signed-revdel, signed-attr, signed-revattr, direct-owner, direct-delegate, direct-revdel, direct-attr, direct-revattr)
- what-2: An owner whose account takes real code loses the signed path; an EIP-7702 delegation keeps it. Direct calls still work.  (checks: recover, match, sim-zero, no-1271, only-owner, sim-direct)

# Other parts and their checks

- evidence-1: checks recover, match, owner-of, sim-zero
- evidence-2: checks only-owner, direct-owner, direct-delegate, direct-revdel, direct-attr, direct-revattr, sim-direct, sim-other
- justification: checks recover, match, sim-zero, direct-owner, sim-direct
- action: checks match, sim-zero, direct-owner, direct-delegate, direct-attr, sim-direct
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: checkSignature recovers the signer with ECDSA
    {"source": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "file": "contracts/EthereumDIDRegistry.sol", "line": 48, "has": "address signer = ecrecover(hash, sigV, sigR, sigS);"}
    found: contracts/EthereumDIDRegistry.sol lines 48-48: address signer = ecrecover(hash, sigV, sigR, sigS);
- [ok] match: the recovered signer must be the identity's owner, else bad_signature
    {"source": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "file": "contracts/EthereumDIDRegistry.sol", "line": 49, "has": "require(signer == identityOwner(identity), \"bad_signature\");"}
    found: contracts/EthereumDIDRegistry.sol lines 49-49: require(signer == identityOwner(identity), "bad_signature");
- [ok] owner-of: an identity's owner is the stored owner, or the identity itself when none is set
    {"source": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "file": "contracts/EthereumDIDRegistry.sol", "lines": [39, 45], "has": "return identity;"}
    found: contracts/EthereumDIDRegistry.sol lines 39-45: function identityOwner(address identity) public view returns(address) { address owner = owners[identity]; if (owner != a
- [ok] only-owner: every change requires the actor to be the identity's owner
    {"source": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "file": "contracts/EthereumDIDRegistry.sol", "line": 13, "has": "require (actor == identityOwner(identity), \"bad_actor\");"}
    found: contracts/EthereumDIDRegistry.sol lines 13-13: require (actor == identityOwner(identity), "bad_actor");
- [ok] signed-owner: changeOwnerSigned changes the owner on the owner's signature
    {"source": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "file": "contracts/EthereumDIDRegistry.sol", "lines": [69, 72], "has": "changeOwner(identity, checkSignature(identity, sigV, sigR, sigS, hash), newOwner);"}
    found: contracts/EthereumDIDRegistry.sol lines 69-72: function changeOwnerSigned(address identity, uint8 sigV, bytes32 sigR, bytes32 sigS, address newOwner) public { bytes32 
- [ok] signed-delegate: addDelegateSigned adds a delegate on the owner's signature
    {"source": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "file": "contracts/EthereumDIDRegistry.sol", "lines": [84, 87], "has": "addDelegate(identity, checkSignature(identity, sigV, sigR, sigS, hash), delegateType, delegate, validity);"}
    found: contracts/EthereumDIDRegistry.sol lines 84-87: function addDelegateSigned(address identity, uint8 sigV, bytes32 sigR, bytes32 sigS, bytes32 delegateType, address deleg
- [ok] signed-revdel: revokeDelegateSigned revokes a delegate on the owner's signature
    {"source": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "file": "contracts/EthereumDIDRegistry.sol", "lines": [99, 102], "has": "revokeDelegate(identity, checkSignature(identity, sigV, sigR, sigS, hash), delegateType, delegate);"}
    found: contracts/EthereumDIDRegistry.sol lines 99-102: function revokeDelegateSigned(address identity, uint8 sigV, bytes32 sigR, bytes32 sigS, bytes32 delegateType, address de
- [ok] signed-attr: setAttributeSigned sets an attribute on the owner's signature
    {"source": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "file": "contracts/EthereumDIDRegistry.sol", "lines": [113, 116], "has": "setAttribute(identity, checkSignature(identity, sigV, sigR, sigS, hash), name, value, validity);"}
    found: contracts/EthereumDIDRegistry.sol lines 113-116: function setAttributeSigned(address identity, uint8 sigV, bytes32 sigR, bytes32 sigS, bytes32 name, bytes memory value, 
- [ok] signed-revattr: revokeAttributeSigned revokes an attribute on the owner's signature
    {"source": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "file": "contracts/EthereumDIDRegistry.sol", "lines": [127, 130], "has": "revokeAttribute(identity, checkSignature(identity, sigV, sigR, sigS, hash), name, value);"}
    found: contracts/EthereumDIDRegistry.sol lines 127-130: function revokeAttributeSigned(address identity, uint8 sigV, bytes32 sigR, bytes32 sigS, bytes32 name, bytes memory valu
- [ok] direct-owner: changeOwner passes the caller as actor, with no signature
    {"source": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "file": "contracts/EthereumDIDRegistry.sol", "lines": [65, 67], "has": "changeOwner(identity, msg.sender, newOwner);"}
    found: contracts/EthereumDIDRegistry.sol lines 65-67: function changeOwner(address identity, address newOwner) public { changeOwner(identity, msg.sender, newOwner); }
- [ok] direct-delegate: addDelegate passes the caller as actor, with no signature
    {"source": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "file": "contracts/EthereumDIDRegistry.sol", "lines": [80, 82], "has": "addDelegate(identity, msg.sender, delegateType, delegate, validity);"}
    found: contracts/EthereumDIDRegistry.sol lines 80-82: function addDelegate(address identity, bytes32 delegateType, address delegate, uint validity) public { addDelegate(ident
- [ok] direct-revdel: revokeDelegate passes the caller as actor, with no signature
    {"source": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "file": "contracts/EthereumDIDRegistry.sol", "lines": [95, 97], "has": "revokeDelegate(identity, msg.sender, delegateType, delegate);"}
    found: contracts/EthereumDIDRegistry.sol lines 95-97: function revokeDelegate(address identity, bytes32 delegateType, address delegate) public { revokeDelegate(identity, msg.
- [ok] direct-attr: setAttribute passes the caller as actor, with no signature
    {"source": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "file": "contracts/EthereumDIDRegistry.sol", "lines": [109, 111], "has": "setAttribute(identity, msg.sender, name, value, validity);"}
    found: contracts/EthereumDIDRegistry.sol lines 109-111: function setAttribute(address identity, bytes32 name, bytes memory value, uint validity) public { setAttribute(identity,
- [ok] direct-revattr: revokeAttribute passes the caller as actor, with no signature
    {"source": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "file": "contracts/EthereumDIDRegistry.sol", "lines": [123, 125], "has": "revokeAttribute(identity, msg.sender, name, value);"}
    found: contracts/EthereumDIDRegistry.sol lines 123-125: function revokeAttribute(address identity, bytes32 name, bytes memory value) public { revokeAttribute(identity, msg.send
- [ok] sim-zero: a signature that recovers zero is refused with bad_signature for identity 0x1111...1111
    {"call": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "fn": "changeOwnerSigned(address,uint8,bytes32,bytes32,address)", "args": ["0x1111111111111111111111111111111111111111", "0", "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000", "0x2222222222222222222222222222222222222222"], "reverts_with": "bad_signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: bad_signature', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000)
- [ok] sim-direct: changeOwner called by the identity 0x1111...1111 itself succeeds at the block
    {"call": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "data": "0xf00d4b5d00000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222", "from": "0x1111111111111111111111111111111111111111", "is": "0x"}
    found: 0x
- [ok] sim-other: changeOwner called by another account reverts with bad_actor
    {"call": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "data": "0xf00d4b5d00000000000000000000000011111111111111111111111111111111111111110000000000000000000000002222222222222222222222222222222222222222", "from": "0x3333333333333333333333333333333333333333", "reverts_with": "bad_actor"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: bad_actor', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000)
- [ok] no-1271: no ERC-1271 isValidSignature selector in the runtime code
    {"bytecode": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "has": "1626ba7e", "absent": true}
    found: absent in 5,064 bytes
- [ok] no-1271-legacy: no legacy isValidSignature(bytes,bytes) selector in the runtime code
    {"bytecode": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "has": "20c13b0b", "absent": true}
    found: absent in 5,064 bytes
- [ok] gas: the recovery's STATICCALL is given all remaining gas (GAS before STATICCALL)
    {"bytecode": "0x485cfb9cdb84c0a5afe69b75e2e79497fc2256fc", "has": "6020604051602081039080840390855afa"}
    found: present in 5,064 bytes
