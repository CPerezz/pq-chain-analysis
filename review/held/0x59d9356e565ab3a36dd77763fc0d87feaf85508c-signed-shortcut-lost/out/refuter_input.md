# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
USDM holders whose accounts take real code lose permit

Contract: USDM 0x59d9356e565ab3a36dd77763fc0d87feaf85508c · project mountain-protocol · Mountain Protocol: USDM Token
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 377 transactions in 90 days
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e#code)

Why this severity: The gasless approval is lost only by a holder's own migration; the direct approve call remains, so this is a notice.

What happens: USDM is an ERC-20 with 1.28 million tokens issued; permit approves a spender by ECDSA signature. The recovered address must equal the owner named in the call; the code never asks the owner's account. A holder whose account takes real code loses permit; an EIP-7702 delegation still works.

What the team can do: Tell holders that permit stops once their account takes real code, and that an approve call from the account keeps working.

Evidence:
- [The permit function](https://etherscan.io/address/0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call; no contract signature is asked.
- [This transaction](https://etherscan.io/tx/0x64f32c783674176dd1714d850e2f0a5886053966b6b3aa109502eeca6be8f310) grants an allowance through this token's permit for an account that holds an EIP-7702 delegation.
- [approve](https://etherscan.io/address/0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e#code) sets an allowance from the caller's own account, so the direct way stays open.

# Sentences of What happens

- what-1: USDM is an ERC-20 with 1.28 million tokens issued; permit approves a spender by ECDSA signature.  (checks: supply, permit-fn, permit-live, recover, ecrecover)
- what-2: The recovered address must equal the owner named in the call; the code never asks the owner's account.  (checks: compare, no-1271, no-1271-legacy)
- what-3: A holder whose account takes real code loses permit; an EIP-7702 delegation still works.  (checks: recover, ecrecover, compare, no-1271, delegation, eip-7702)

# Other parts and their checks

- evidence-1: checks impl-slot, permit-fn, recover, ecrecover, compare, no-1271
- evidence-2: checks permit-tx, permit-log, delegation
- evidence-3: checks approve-fn, msg-sender, approve-code-caller
- justification: checks recover, compare, approve-fn, msg-sender
- action: checks recover, compare, approve-fn, msg-sender, approve-code-caller
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"project": "mountain-protocol", "label": "Mountain Protocol: USDM Token"}

# The author's checks, as run

- [ok] impl-slot: the code behind this address is the implementation whose source is cited
    {"storage": "0x59d9356e565ab3a36dd77763fc0d87feaf85508c", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e"}
    found: 0x0000000000000000000000007f2f92c4dbda28d8cd7d046e005f65c0540f331e
- [ok] permit-fn: the implementation carries the permit function
    {"selector": "0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] permit-live: permit runs at this address and rejects an expired deadline
    {"call": "0x59d9356e565ab3a36dd77763fc0d87feaf85508c", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)", "args": ["0x667dd7ecf414c5d6edd76f243d40856aa638ff44", "0x0000000000000000000000000000000000000001", 1, 1, 27, "0x0000000000000000000000000000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000000000000000000000000000001"], "reverts_with": "0x466e61b6"}
    found: reverted (eth_call: {'data': '0x466e61b60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0f87',)
- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e", "file": "contracts/USDM.sol", "line": 733, "has": "address signer = ECDSAUpgradeable.recover(hash, v, r, s);"}
    found: contracts/USDM.sol lines 733-733: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
- [ok] ecrecover: the recovery is the precompile call the change restricts
    {"source": "0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e", "file": "@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol", "line": 139, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol lines 139-139: address signer = ecrecover(hash, v, r, s);
- [ok] compare: the recovered address must be the owner named in the call
    {"source": "0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e", "file": "contracts/USDM.sol", "lines": [735, 737], "has": "if (signer != owner) { revert ERC2612InvalidSignature(owner, spender); }"}
    found: contracts/USDM.sol lines 735-737: if (signer != owner) { revert ERC2612InvalidSignature(owner, spender); }
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e", "has": "1626ba7e", "absent": true}
    found: absent in 12,043 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e", "has": "20c13b0b", "absent": true}
    found: absent in 12,043 bytes
- [ok] approve-fn: the same allowance can be set by a direct call
    {"source": "0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e", "file": "contracts/USDM.sol", "line": 553, "has": "function approve(address spender, uint256 amount) external returns (bool) {"}
    found: contracts/USDM.sol lines 553-553: function approve(address spender, uint256 amount) external returns (bool) {
- [ok] msg-sender: approve sets the allowance of the caller itself, with no signature and no code test
    {"source": "0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e", "file": "contracts/USDM.sol", "line": 554, "has": "address owner = _msgSender();"}
    found: contracts/USDM.sol lines 554-554: address owner = _msgSender();
- [ok] approve-code-caller: a caller with code sets an allowance through approve
    {"call": "0x59d9356e565ab3a36dd77763fc0d87feaf85508c", "fn": "approve(address,uint256)(bool)", "args": ["0x0000000000000000000000000000000000000001", 1], "from": "0x57f5e098cad7a3d1eed53991d4d66c45c9af7812", "is": true}
    found: True
- [ok] supply: 1,283,532 USDM are issued, so the token is in use
    {"call": "0x59d9356e565ab3a36dd77763fc0d87feaf85508c", "fn": "totalSupply()(uint256)", "is": "1283532339622438956314696"}
    found: 1283532339622438956314696
- [ok] paused: the token is not paused at the block
    {"call": "0x59d9356e565ab3a36dd77763fc0d87feaf85508c", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] delegation: the account that used permit holds a delegation, not real code
    {"code": "0x667dd7ecf414c5d6edd76f243d40856aa638ff44", "is": "delegation", "bytes": 23, "target": "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"}
    found: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
- [ok] permit-log: this token granted that account's allowance in that block
    {"logs": "0x59d9356e565ab3a36dd77763fc0d87feaf85508c", "topic": "0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925", "topics": ["0x000000000000000000000000667dd7ecf414c5d6edd76f243d40856aa638ff44", "0x000000000000000000000000c92e8bdf79f0507f65a392b0ab4667716bfe0110"], "from": 26438136, "to": 26438136, "count": 1, "has": "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff"}
    found: 1 logs in blocks 26,438,136 to 26,438,136, the last in block 26,438,136
- [ok] permit-tx: the transaction that carried the permit succeeded
    {"tx": "0x64f32c783674176dd1714d850e2f0a5886053966b6b3aa109502eeca6be8f310", "to": "0x9008D19f58AAbD9eD0D60971565AA8510560ab41", "ok": true}
    found: block 26,438,136, to 0x9008d19f58aabd9ed0d60971565aa8510560ab41, succeeded
- [ok] project: the verified source names Mountain Protocol
    {"source": "0x7f2f92c4dbda28d8cd7d046e005f65c0540f331e", "file": "contracts/USDM.sol", "line": 14, "has": "@title Mountain Protocol USD Contract"}
    found: contracts/USDM.sol lines 14-14: * @title Mountain Protocol USD Contract
- [skip] project-repo: Mountain Protocol's own repository for this token names the team
    {"ref": "https://github.com/mountainprotocol/tokens/blob/2f0e2f08362fc44360357627b390d21b42031265/README.md"}
    found: a written record, not re-run
- [skip] eip-7702: the change still returns an address that holds only a delegation indicator
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
