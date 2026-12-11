# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
FoxConnect signer must rotate its key before its account takes real code

Contract: FoxConnect 0xb453ba76d9ca952115e9e32ca069c96e846c5d9d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 8 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb453ba76d9ca952115e9e32ca069c96e846c5d9d#code)

Why this severity: Signed batches stop passing if the signer's account takes real code; the owner can replace the signer first.

What happens: FoxConnect runs a signed batch token transfer only if the signature recovers, with ECDSA, to the stored signer. A signer whose account takes real code stops matching. The owner can replace the signer. At the block no batch operator is listed, so the path is dormant until the owner adds one.

What the team can do: Replace the signer with setSignerAddress before the signer's account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [multiSend](https://etherscan.io/address/0xb453ba76d9ca952115e9e32ca069c96e846c5d9d#code) recovers the signature and requires it to equal the stored signer.

# Sentences of What happens

- what-1: FoxConnect runs a signed batch token transfer only if the signature recovers, with ECDSA, to the stored signer.  (checks: recover, compare, signer)
- what-2: A signer whose account takes real code stops matching. The owner can replace the signer.  (checks: compare, setter, setter-owner, setter-other)
- what-3: At the block no batch operator is listed, so the path is dormant until the owner adds one.  (checks: ops-empty, ops-gate, add-op-owner)

# Other parts and their checks

- evidence-1: checks recover, compare
- justification: checks recover, compare, setter, setter-owner, setter-other
- action: checks setter, setter-owner, setter-other
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the signature is recovered with ECDSA
    {"source": "0xb453ba76d9ca952115e9e32ca069c96e846c5d9d", "file": "FoxConnect.sol", "line": 248, "has": "address signer = ECDSA.recover(hash, _v, _r, _s);"}
    found: FoxConnect.sol lines 248-248: address signer = ECDSA.recover(hash, _v, _r, _s);
- [ok] compare: the recovered address must equal the stored signer
    {"source": "0xb453ba76d9ca952115e9e32ca069c96e846c5d9d", "file": "FoxConnect.sol", "line": 250, "has": "require(signer == signerAddress,"}
    found: FoxConnect.sol lines 250-250: require(signer == signerAddress, "Invalid multi send request data signature");
- [ok] setter: the signer is replaced by an owner-only function
    {"source": "0xb453ba76d9ca952115e9e32ca069c96e846c5d9d", "file": "FoxConnect.sol", "line": 336, "has": "function setSignerAddress(address _signerAddress) public onlyOwner"}
    found: FoxConnect.sol lines 336-336: function setSignerAddress(address _signerAddress) public onlyOwner {
- [ok] setter-owner: a call from the owner account succeeds
    {"call": "0xb453ba76d9ca952115e9e32ca069c96e846c5d9d", "fn": "setSignerAddress(address)()", "args": ["0x00000000000000000000000000000000000000a1"], "from": "0x0Cb401073876352fd3D23ED05F3DD74b4E649A33", "is": []}
    found: 
- [ok] setter-other: a call from another address reverts
    {"call": "0xb453ba76d9ca952115e9e32ca069c96e846c5d9d", "fn": "setSignerAddress(address)()", "args": ["0x00000000000000000000000000000000000000a1"], "from": "0x00000000000000000000000000000000000000b2", "reverts_with": "0x118cdaa700000000000000000000000000000000000000000000000000000000000000b2"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x118cdaa700000000000000000000000000000000000000000000000000000000000000b2'})
- [ok] signer: the stored signer
    {"call": "0xb453ba76d9ca952115e9e32ca069c96e846c5d9d", "fn": "getSignerAddress()(address)", "args": [], "is": "0x11084c82563aBcbbfA14F739b0CcA72cd5D356CB"}
    found: 0x11084c82563abcbbfa14f739b0cca72cd5d356cb
- [ok] ops-gate: the batch function needs a listed operator as caller
    {"source": "0xb453ba76d9ca952115e9e32ca069c96e846c5d9d", "file": "FoxConnect.sol", "line": 208, "has": "multiSendOperatorMap[msg.sender],"}
    found: FoxConnect.sol lines 208-208: multiSendOperatorMap[msg.sender],
- [ok] ops-empty: no batch operator is listed
    {"call": "0xb453ba76d9ca952115e9e32ca069c96e846c5d9d", "fn": "getMultiSendOperators()(address[])", "args": [], "is": []}
    found: ()
- [ok] add-op-owner: the owner can add an operator
    {"call": "0xb453ba76d9ca952115e9e32ca069c96e846c5d9d", "fn": "addMultiSendOperator(address)()", "args": ["0x00000000000000000000000000000000000000a1"], "from": "0x0Cb401073876352fd3D23ED05F3DD74b4E649A33", "is": []}
    found: 
- [ok] signer-code: the signer account has no code
    {"code": "0x11084c82563abcbbfa14f739b0cca72cd5d356cb", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer has sent no transaction
    {"nonce": "0x11084c82563abcbbfa14f739b0cca72cd5d356cb", "is": 0}
    found: 0
