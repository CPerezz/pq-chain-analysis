# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
OMRedPackets' claim key can never be rotated: no upgrade role was granted

Contract: OMRedPackets 0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $35, users' funds
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35#code)

Why this severity: The claim signer is fixed in the code; replacing it needs an upgrade role nobody ever held.

What happens: A claimer gets a share of a wrapped red packet only with a signature from one fixed off-chain key. Replacing that key needs a contract upgrade, and no account was ever granted the role to do it. If that key's account takes real code, claims fail for good; senders can still reclaim unclaimed packets.

What the team can do: Tell senders of unclaimed packets to call retrieveFund before this signing key moves to a smart account.

Evidence:
- [_verifyClaimSignature](https://etherscan.io/address/0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35#code) recovers the claim signature and compares it with a hardcoded address.
- No account has DEFAULT_ADMIN_ROLE or UPGRADER_ROLE: [initialize](https://etherscan.io/address/0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35#code) was blocked by the constructor before it could run.
- [retrieveFund](https://etherscan.io/address/0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35#code) lets only the packet's own sender reclaim its unclaimed balance, no signature needed.

# Sentences of What happens

- what-1: A claimer gets a share of a wrapped red packet only with a signature from one fixed off-chain key.  (checks: wrap, claimreq, sig)
- what-2: Replacing that key needs a contract upgrade, and no account was ever granted the role to do it.  (checks: sig, noadmin1, noadmin2, roleadmin, initblocked)
- what-3: If that key's account takes real code, claims fail for good; senders can still reclaim unclaimed packets.  (checks: retrieve, pkt2)

# Other parts and their checks

- evidence-1: checks sig
- evidence-2: checks noadmin1, noadmin2, initblocked
- evidence-3: checks retrieve, pkt2
- justification: checks sig, noadmin1, noadmin2, roleadmin, initblocked
- action: checks retrieve, sig
- whose (users): checks pkt2, bal
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] sig: a claim counts only when the recovery matches a constant address
    {"source": "0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35", "file": "contracts/RedPackets.sol", "line": 209, "has": "return ecrecover(signedHash, v, r, s) == address(0xA6724E3aB587C8915EE357E7e105bC66f7fd86ac);"}
    found: contracts/RedPackets.sol lines 209-209: return ecrecover(signedHash, v, r, s) == address(0xA6724E3aB587C8915EE357E7e105bC66f7fd86ac);
- [ok] wrap: anyone can wrap ETH into a red packet
    {"source": "0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35", "file": "contracts/RedPackets.sol", "line": 86, "has": "function wrapPacket(uint256 amount, uint256 nReceivers, string calldata message)"}
    found: contracts/RedPackets.sol lines 86-86: function wrapPacket(uint256 amount, uint256 nReceivers, string calldata message)
- [ok] claimreq: claiming a share needs the fixed key's signature
    {"source": "0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35", "file": "contracts/RedPackets.sol", "line": 136, "has": "require(_verifyClaimSignature(msg.sender, p.id, signature), \"Incorrect signature provided!\");"}
    found: contracts/RedPackets.sol lines 136-136: require(_verifyClaimSignature(msg.sender, p.id, signature), "Incorrect signature provided!");
- [ok] retrieve: retrieveFund checks only that the caller is the packet's own sender
    {"source": "0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35", "file": "contracts/RedPackets.sol", "line": 191, "has": "require(msg.sender == p.sender, \"Only origianl red packet owner can retrieve funds\");"}
    found: contracts/RedPackets.sol lines 191-191: require(msg.sender == p.sender, "Only origianl red packet owner can retrieve funds");
- [ok] initblocked: the Initializable slot is maxed: the constructor's _disableInitializers ran, so initialize() can never run
    {"storage": "0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35", "slot": 0, "is": 255}
    found: 0x00000000000000000000000000000000000000000000000000000000000000ff
- [ok] noadmin1: the first address initialize() would have granted DEFAULT_ADMIN_ROLE to does not hold it
    {"call": "0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x9B82cffDc1B8a3c79de7Ea0f2dF7733F31A6A060"], "is": false}
    found: False
- [ok] noadmin2: the second address initialize() would have granted DEFAULT_ADMIN_ROLE to does not hold it
    {"call": "0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x13c48d3372e458A73E885f274CDf97593327741D"], "is": false}
    found: False
- [ok] roleadmin: only DEFAULT_ADMIN_ROLE can grant UPGRADER_ROLE, and nobody holds it
    {"call": "0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35", "fn": "getRoleAdmin(bytes32)(bytes32)", "args": ["0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3"], "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] pkt2: packet 2's sender still has 3 of 4 shares unclaimed, amountLeft matching the whole contract balance
    {"call": "0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35", "fn": "viewPacket(uint256)(address,uint256,uint256,uint256,uint256,uint256,string)", "args": [2], "is": ["0xf81dd770146f76a588b4b9719932ad69b7a6f158", "20000000000000000", "19312444000000000", 4, 3, 1663007874, "Test"]}
    found: 0xf81dd770146f76a588b4b9719932ad69b7a6f158, 20000000000000000, 19312444000000000, 4, 3, 1663007874, Test
- [ok] bal: the contract holds 0.0193 ETH, all of it packet 2's unclaimed balance
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xa5cff7b24e5fde6f8a6c9bfaff103781e33ddd35"], "is": "19312444000000000"}
    found: 19312444000000000
