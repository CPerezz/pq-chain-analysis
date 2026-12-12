# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
KuKuJiao's permit stops working for an account that takes real code

Contract: KuKuJiao 0x0b0f29f0325227e3b2868d789239194b1a5c36fc
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x0b0f29f0325227e3b2868d789239194b1a5c36fc#code)

Why this severity: Only the signed approval is lost, and only by taking real code; approve by direct call still works.

What happens: KuKuJiao is an ERC-20 token. A holder can approve a spender by ECDSA signature (permit) or by calling approve. An account with real code loses permit; approve still works, and an EIP-7702 delegation keeps signing. Its whole supply sits with one holder, a contract, so no EOA holds it today.

What the team can do: Warn holders that permit stops working once their account takes real code; they should approve directly.

Evidence:
- [Code](https://etherscan.io/address/0x0b0f29f0325227e3b2868d789239194b1a5c36fc#code): permit recovers the signer with ECDSA and requires the named owner; approve needs no signature.
- [Deployment](https://etherscan.io/tx/0xa2d90d906bfed21f3ad1b3b64b3fd7d6700ed93cea222163f7a13636a1bc2cda) minted the whole supply to one address, a contract that still holds all of it.

# Sentences of What happens

- what-1: KuKuJiao is an ERC-20 token.  (checks: name, supply, transfer-sel, approve-sel)
- what-2: A holder can approve a spender by ECDSA signature (permit) or by calling approve.  (checks: permit-sel, permit-ok, permit-allowance, approve-sel, approve-direct, approve-allowance)
- what-3: An account with real code loses permit; approve still works, and an EIP-7702 delegation keeps signing.  (checks: permit-empty, no-1271, approve-direct, eip)
- what-4: Its whole supply sits with one holder, a contract, so no EOA holds it today.  (checks: supply, holder, holder-code)

# Other parts and their checks

- evidence-1: checks permit-sel, permit-ok, permit-allowance, permit-owner, permit-wrong-owner, approve-sel, approve-direct, approve-allowance, no-1271, precompile, ecdsa-err
- evidence-2: checks creation, mint, holder, holder-code, supply
- justification: checks permit-empty, approve-direct, eip
- action: checks permit-sel, approve-direct, eip
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"name": "KuKuJiao"}

# The author's checks, as run

- [ok] name: the token answers KuKuJiao to name()
    {"call": "0x0b0f29f0325227e3b2868d789239194b1a5c36fc", "fn": "name()(string)", "is": "KuKuJiao"}
    found: KuKuJiao
- [ok] supply: totalSupply() answers the whole supply, in base units
    {"call": "0x0b0f29f0325227e3b2868d789239194b1a5c36fc", "fn": "totalSupply()(uint256)", "is": "100000000000000000000000000000"}
    found: 100000000000000000000000000000
- [ok] holder: that one address holds a balance equal to totalSupply()
    {"call": "0x0b0f29f0325227e3b2868d789239194b1a5c36fc", "fn": "balanceOf(address)(uint256)", "args": ["0x8d4aaef3a0190195d03598fe23cf87f22e860bba"], "is": "100000000000000000000000000000"}
    found: 100000000000000000000000000000
- [ok] holder-code: the holder is a contract with 171 bytes of code
    {"code": "0x8d4aaef3a0190195d03598fe23cf87f22e860bba", "is": "contract", "bytes": 171}
    found: contract, 171 bytes
- [ok] holder-version: the holder's proxy answers VERSION() 1.4.1, the Safe proxy that delegates to its masterCopy
    {"call": "0x8d4aaef3a0190195d03598fe23cf87f22e860bba", "fn": "VERSION()(string)", "is": "1.4.1"}
    found: 1.4.1
- [ok] transfer-sel: the code has the ERC-20 transfer function
    {"selector": "0x0b0f29f0325227e3b2868d789239194b1a5c36fc", "fn": "transfer(address,uint256)"}
    found: 0xa9059cbb present
- [ok] approve-sel: the code has the ERC-20 approve function
    {"selector": "0x0b0f29f0325227e3b2868d789239194b1a5c36fc", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] permit-sel: the code has the EIP-2612 permit function
    {"selector": "0x0b0f29f0325227e3b2868d789239194b1a5c36fc", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] permit-ok: a permit signed by a test key for the named owner is accepted and returns nothing
    {"call": "0x0b0f29f0325227e3b2868d789239194b1a5c36fc", "data": "0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b93b9acf83520c1941ec22e3057c70c5715eeccc70e2f8c0dad78fad63d5d292a364e8dab37c65a0a80f4394d877db1e4d3c4343b59b4007e7193c075140e608a", "from": "0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "is": "0x"}
    found: 0x
- [ok] permit-owner: the same signature with one signed field changed reverts ERC2612InvalidSigner
    {"call": "0x0b0f29f0325227e3b2868d789239194b1a5c36fc", "data": "0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e90000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b93b9acf83520c1941ec22e3057c70c5715eeccc70e2f8c0dad78fad63d5d292a364e8dab37c65a0a80f4394d877db1e4d3c4343b59b4007e7193c075140e608a", "reverts_with": "0x4b800e46"}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x4b800e460000000000000000000000000cb659a582569a0548bbf202ba3fab8a0ada187300000000000000000000000070997970c)
- [ok] permit-wrong-owner: a signature by a key that is not the named owner reverts ERC2612InvalidSigner
    {"call": "0x0b0f29f0325227e3b2868d789239194b1a5c36fc", "data": "0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b93b9acf83520c1941ec22e3057c70c5715eeccc70e2f8c0dad78fad63d5d292a364e8dab37c65a0a80f4394d877db1e4d3c4343b59b4007e7193c075140e608a", "reverts_with": "0x4b800e46"}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x4b800e46000000000000000000000000152882dabae20fe20c1a6e7248123fb77193208a000000000000000000000000000000000)
- [ok] permit-empty: a signature that recovers no address reverts ECDSAInvalidSignature
    {"call": "0x0b0f29f0325227e3b2868d789239194b1a5c36fc", "data": "0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "0xf645eedf"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf645eedf'})
- [ok] permit-allowance: a helper that calls permit and then reads allowance gets the signed value back
    {"call": "0x00000000000000000000000000000000000000aa", "data": "0x12345678", "override": {"0x00000000000000000000000000000000000000aa": {"code": "0x6100e461008c600039600060006100e460006000730b0f29f0325227e3b2868d789239194b1a5c36fc5af15063dd62ed3e60e01b6000527370997970c51812dc3a010c7d01b50e0d17dc79c860045273000000000000000000000000000000000000beef6024526020600060446000730b0f29f0325227e3b2868d789239194b1a5c36fc5afa5060206000f3d505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b93b9acf83520c1941ec22e3057c70c5715eeccc70e2f8c0dad78fad63d5d292a364e8dab37c65a0a80f4394d877db1e4d3c4343b59b4007e7193c075140e608a"}}, "is": "0x00000000000000000000000000000000000000000000000000000000000003e8"}
    found: 0x00000000000000000000000000000000000000000000000000000000000003e8
- [ok] approve-allowance: a helper that calls approve and then reads allowance gets the value it approved
    {"call": "0x00000000000000000000000000000000000000bb", "data": "0x12345678", "override": {"0x00000000000000000000000000000000000000bb": {"code": "0x61004461008c6000396000600061004460006000730b0f29f0325227e3b2868d789239194b1a5c36fc5af15063dd62ed3e60e01b6000527300000000000000000000000000000000000000bb60045273000000000000000000000000000000000000beef6024526020600060446000730b0f29f0325227e3b2868d789239194b1a5c36fc5afa5060206000f3095ea7b3000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000007"}}, "is": "0x0000000000000000000000000000000000000000000000000000000000000007"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000007
- [ok] approve-direct: approve called by an account sets its own allowance and returns true
    {"call": "0x0b0f29f0325227e3b2868d789239194b1a5c36fc", "fn": "approve(address,uint256)(bool)", "args": ["0x000000000000000000000000000000000000bEEF", "1000"], "from": "0x70997970C51812dc3A010C7d01b50e0d17dc79C8", "is": true}
    found: True
- [ok] no-1271: the code has no ERC-1271 isValidSignature selector
    {"bytecode": "0x0b0f29f0325227e3b2868d789239194b1a5c36fc", "has": "1626ba7e", "absent": true}
    found: absent in 7,934 bytes
- [ok] precompile: the code's only call to another address is a STATICCALL to precompile 0x01, given all gas
    {"bytecode": "0x0b0f29f0325227e3b2868d789239194b1a5c36fc", "has": "5b5f6001888888886040515f81526020016040526040516114299493929190611e58565b6020604051602081039080840390855afa"}
    found: present in 7,934 bytes
- [ok] ecdsa-err: the code carries ECDSAInvalidSignature(), the revert an empty recovery gives
    {"bytecode": "0x0b0f29f0325227e3b2868d789239194b1a5c36fc", "has": "f645eedf"}
    found: present in 7,934 bytes
- [ok] creation: the transaction that deployed the token succeeded
    {"tx": "0xa2d90d906bfed21f3ad1b3b64b3fd7d6700ed93cea222163f7a13636a1bc2cda", "ok": true}
    found: block 21,420,315, to None, succeeded
- [ok] mint: the constructor emitted one Transfer, minting the whole supply to that address
    {"logs": "0x0b0f29f0325227e3b2868d789239194b1a5c36fc", "topic": "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef", "from": 21420315, "to": 21420315, "count": 1, "has": "8d4aaef3a0190195d03598fe23cf87f22e860bba"}
    found: 1 logs in blocks 21,420,315 to 21,420,315, the last in block 21,420,315
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
