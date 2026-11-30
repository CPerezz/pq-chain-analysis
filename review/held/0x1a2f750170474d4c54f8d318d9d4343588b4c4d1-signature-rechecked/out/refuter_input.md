# The card, as a reader sees it

[CRITICAL] Breaks when another party migrates · confirmed  (as of 2026-11-18)
ChannelHub users lose node-signed channel states if the node takes real code

Contract: ChannelHub 0x1a2f750170474d4c54f8d318d9d4343588b4c4d1
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $200, users' funds
Activity: 3 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x1a2f750170474d4c54f8d318d9d4343588b4c4d1#code)

Why this severity: Users rely on node-signed states off chain; the fixed node's signature is checked only when they submit one.

What happens: Users of this hub hold channel states co-signed by its node and submit them on chain to deposit, withdraw, checkpoint or close. If the node account takes real code, those states stop verifying; a user can only challenge with the stored state and close on it. Three channels are open at the block.

What the team can do: Keep NODE 0xbffaa37e free of real code until its channels close and users move to a hub that can ask the node another way.

Evidence:
- [_validateSignatures](https://etherscan.io/address/0x1a2f750170474d4c54f8d318d9d4343588b4c4d1#code) checks the node's signature on every submitted state against the immutable NODE.
- Both [validators](https://etherscan.io/address/0x8c00e739b9d22103774cb32b21a203f6de31a2cc#code) the open channels approve accept a node signature only by ECDSA recovery: no state, no ERC-1271.

# Sentences of What happens

- what-1: Users of this hub hold channel states co-signed by its node and submit them on chain to deposit, withdraw, checkpoint or close.  (checks: node-sig, checkpoint)
- what-2: If the node account takes real code, those states stop verifying; a user can only challenge with the stored state and close on it. Three channels are open at the block.  (checks: default-ecdsa, challenge-stored, close-timeout, open)

# Other parts and their checks

- evidence-1: checks node-sig, node-fixed
- evidence-2: checks default-ecdsa, node-eoa, hub-passes-node, v1-ecrecover, v1-no-1271
- justification: checks node-sig, node-fixed, default-ecdsa
- action: checks node-eoa, node-set, node-fixed
- whose (users): checks challenge-stored, close-timeout
- pattern PQ-15, severity CRITICAL, impact funds-loss, evidence level source

# The author's checks, as run

- [ok] node-sig: every submitted state needs the node's signature, checked against NODE
    {"source": "0x1a2f750170474d4c54f8d318d9d4343588b4c4d1", "file": "src/ChannelHub.sol", "line": 1019, "has": "_validateSignature(channelId, state, nodeSigData, NODE, nodeValidator);"}
    found: src/ChannelHub.sol lines 1019-1019: _validateSignature(channelId, state, nodeSigData, NODE, nodeValidator);
- [ok] node-fixed: NODE is an immutable
    {"source": "0x1a2f750170474d4c54f8d318d9d4343588b4c4d1", "file": "src/ChannelHub.sol", "line": 191, "has": "address public immutable NODE;"}
    found: src/ChannelHub.sol lines 191-191: address public immutable NODE;
- [ok] checkpoint: checkpointChannel needs both signatures
    {"source": "0x1a2f750170474d4c54f8d318d9d4343588b4c4d1", "file": "src/ChannelHub.sol", "lines": [620, 624], "has": "_validateSignatures(channelId, candidate, def.user, def.approvedSignatureValidators);"}
    found: src/ChannelHub.sol lines 620-624: function checkpointChannel(bytes32 channelId, State calldata candidate) external { require(candidate.intent == StateInte
- [ok] challenge-stored: a challenge at the stored version needs only the challenger's signature
    {"source": "0x1a2f750170474d4c54f8d318d9d4343588b4c4d1", "file": "src/ChannelHub.sol", "lines": [654, 680], "has": "_validateChallengerSignature(channelId, candidate, sigData, validator, user, challengerIdx);"}
    found: src/ChannelHub.sol lines 654-680: if (candidate.version > prevState.version) { // Cannot challenge with a CLOSE intent, use `closeChannel(...)` function i
- [ok] close-timeout: after the challenge timeout the channel closes on the stored state
    {"source": "0x1a2f750170474d4c54f8d318d9d4343588b4c4d1", "file": "src/ChannelHub.sol", "lines": [698, 703], "has": "_nonRevertingPushFunds(user, prevState.homeLedger.token, prevState.homeLedger.userAllocation);"}
    found: src/ChannelHub.sol lines 698-703: if (status == ChannelStatus.DISPUTED && meta.challengeExpireAt < block.timestamp) { meta.status = ChannelStatus.CLOSED; 
- [ok] default-ecdsa: the default validator accepts the node's stored signature for NODE, an account without code
    {"call": "0x98de11a97fdc08d057fc9ab310864655c49bbf8e", "data": "0x600109bb01fd5d2556bcfb980d5ecda793708511519897637a79722e12650a81210ed10a000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000bffaa37e34fb9aa11b23eb6cc939abbb45d6ccb6000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000a78f800ddb7b1248529b068454958403af07b231efcc644dcbb90fa8cd0708400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415340f88e07f2b77cb48c1abdd24de38caf85225460ea26b24df550195ef1cf23232fbd386e51befff953ca6ebd4c6eee504b8148ec35b13f82b39efd418e78d81c00000000000000000000000000000000000000000000000000000000000000", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] node-eoa: NODE has no code at the block
    {"code": "0xbffaa37e34fb9aa11b23eb6cc939abbb45d6ccb6", "is": "empty"}
    found: empty, 0 bytes
- [ok] node-set: the node address
    {"call": "0x1a2f750170474d4c54f8d318d9d4343588b4c4d1", "fn": "NODE()(address)", "is": "0xbffaa37e34fb9aa11b23eb6cc939abbb45d6ccb6"}
    found: 0xbffaa37e34fb9aa11b23eb6cc939abbb45d6ccb6
- [ok] open: three channels of one user are open
    {"call": "0x1a2f750170474d4c54f8d318d9d4343588b4c4d1", "fn": "getOpenChannels(address)(bytes32[])", "args": ["0x318cf14cee1bd37a036d6ef07c51ca8a1ff3728b"], "is": ["0x0175e17ea0b8eb750820f75894bbe6530ac77855eafc5912a9edd1696e0e9a9a", "0x01fd5d2556bcfb980d5ecda793708511519897637a79722e12650a81210ed10a", "0x018f4ee4941d1f1e3bbc2a799f356441fd96bd1a7ef5e7d9b0555f9ba28905e6"]}
    found: (b'\x01u\xe1~\xa0\xb8\xebu\x08 \xf7X\x94\xbb\xe6S\n\xc7xU\xea\xfcY\x12\xa9\xed\xd1in\x0e\x9a\x9a', b'\x01\xfd]%V\xbc\xfb\x98\r^\xcd\xa7\x93p\x85\x11Q\x98\x97czyr.\x12e\n\x81!\x0e\xd1\n', b'\x01\x8fN\x
- [ok] hub-passes-node: the hub asks any validator to check the node's signature against NODE
    {"source": "0x1a2f750170474d4c54f8d318d9d4343588b4c4d1", "file": "src/ChannelHub.sol", "lines": [1017, 1019], "has": "_validateSignature(channelId, state, nodeSigData, NODE, nodeValidator);"}
    found: src/ChannelHub.sol lines 1017-1019: (ISignatureValidator nodeValidator, bytes calldata nodeSigData) = _extractValidator(state.nodeSig, approvedSignatureVali
- [ok] v1-ecrecover: validator 1 calls the ecrecover precompile (PUSH1 0x01 GAS STATICCALL)
    {"bytecode": "0x8c00e739b9d22103774cb32b21a203f6de31a2cc", "has": "60015afa"}
    found: present in 2,438 bytes
- [ok] v1-no-1271: validator 1 has no ERC-1271 selector
    {"bytecode": "0x8c00e739b9d22103774cb32b21a203f6de31a2cc", "has": "1626ba7e", "absent": true}
    found: absent in 2,438 bytes
