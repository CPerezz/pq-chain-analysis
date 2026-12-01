# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
EtherFlip's fixed 3,000-gas recovery means no flip can pay out after EIP-8151

Contract: EtherFlip 0xe5a04d98538231b0fab9aba60cd73ce4ff3039df
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $1,359,029, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code)

Why this severity: The 3,000 gas given to the signature check is a constant in the code, and the contract has no proxy or upgrade path.

What happens: EtherFlip pays a flip only if Provable's proof recovers with a fixed 3,000 gas. Under EIP-8151 every proof fails and each bet is refunded; the owner can still move its 753 ETH. Provable's two known callback senders, silent since early 2022, are unregistered today; its admin can register one.

What the team can do: Close betting with updateMaxMinComparables (a maximum below the minimum) before EIP-8151 activates, since after it no flip can pay out.

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code) refunds the bet when the proof fails; only a passed proof pays a win.
- [refundTransfer](https://etherscan.io/address/0xe5a04d98538231b0fab9aba60cd73ce4ff3039df#code) lets the owner, an account with no code, send any amount of ETH without a signature.

# Sentences of What happens

- what-1: EtherFlip pays a flip only if Provable's proof recovers with a fixed 3,000 gas.  (checks: gas, ver, cb, fail, pay)
- what-2: Under EIP-8151 every proof fails and each bet is refunded; the owner can still move its 753 ETH.  (checks: gas, fail, refund, refundtx, ownermod, owner, ownercode, bal)
- what-3: Provable's two known callback senders, silent since early 2022, are unregistered today; its admin can register one.  (checks: o1a, o1b, o2a, o2b, o2c, resolver, unreg, s2unreg, connadmin, admincode, addcb)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks fail, refund, pay
- evidence-3: checks refundtx, ownermod, owner, ownercode
- justification: checks gas, no-proxy, no-upgrade
- action: checks setmax, betcheck, ownermod, owner, ownercode
- pattern PQ-14, severity CRITICAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] gas: the precompile gets a fixed 3,000 gas
    {"source": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "file": "EtherFlip.sol", "line": 985, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: EtherFlip.sol lines 985-985: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] ver: a proof signature counts only when the recovery returns the key's address
    {"source": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "file": "EtherFlip.sol", "line": 815, "has": "if (address(sha3(pubkey)) == signer) return true;"}
    found: EtherFlip.sol lines 815-815: if (address(sha3(pubkey)) == signer) return true;
- [ok] cb: only the oracle's callback address runs the callback
    {"source": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "file": "EtherFlip.sol", "line": 1052, "has": "if (msg.sender != oraclize_cbAddress()) throw;"}
    found: EtherFlip.sol lines 1052-1052: if (msg.sender != oraclize_cbAddress()) throw;
- [ok] fail: a failed proof takes the first branch
    {"source": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "file": "EtherFlip.sol", "line": 1141, "has": "if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0 || _proof.length == 0) {"}
    found: EtherFlip.sol lines 1141-1141: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0 || _proof.length == 0) {
- [ok] refund: the failed-proof branch refunds the bet
    {"source": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "file": "EtherFlip.sol", "line": 1144, "has": "playerAddress[_queryId].transfer(amount);"}
    found: EtherFlip.sol lines 1144-1144: playerAddress[_queryId].transfer(amount);
- [ok] pay: a win is paid only in the passed-proof branch
    {"source": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "file": "EtherFlip.sol", "line": 1154, "has": "playerAddress[_queryId].transfer((amount - oraclizeFee - eFee) * 2);"}
    found: EtherFlip.sol lines 1154-1154: playerAddress[_queryId].transfer((amount - oraclizeFee - eFee) * 2);
- [ok] betcheck: a bet outside the limits is refused
    {"source": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "file": "EtherFlip.sol", "line": 1128, "has": "if (msg.value > maxBet || msg.value < minBet) throw;"}
    found: EtherFlip.sol lines 1128-1128: if (msg.value > maxBet || msg.value < minBet) throw;
- [ok] setmax: the owner sets the bet limits
    {"source": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "file": "EtherFlip.sol", "lines": [1187, 1189], "has": "maxBet = updatedMaxBet * 1 wei;"}
    found: EtherFlip.sol lines 1187-1189: function updateMaxMinComparables(uint updatedMaxBet, uint updatedMinBet, uint updatedBaseComparable, uint updatedMDTComp
- [ok] refundtx: refundTransfer sends any amount of ETH, owner only
    {"source": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "file": "EtherFlip.sol", "lines": [1206, 1207], "has": "outboundAddress.transfer(amount);"}
    found: EtherFlip.sol lines 1206-1207: function refundTransfer(address outboundAddress, uint amount) ownerAction { outboundAddress.transfer(amount);
- [ok] ownermod: owner-only functions check the caller against owner, no signature
    {"source": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "file": "EtherFlip.sol", "line": 1047, "has": "if (msg.sender != owner) throw;"}
    found: EtherFlip.sol lines 1047-1047: if (msg.sender != owner) throw;
- [ok] owner: the owner at the block
    {"call": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "fn": "owner()(address)", "is": "0x165c74e3954817d007a2038bac8eaaed87c982fa"}
    found: 0x165c74e3954817d007a2038bac8eaaed87c982fa
- [ok] ownercode: the owner is an account with no code
    {"code": "0x165c74e3954817d007a2038bac8eaaed87c982fa", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner has sent 228 transactions
    {"nonce": "0x165c74e3954817d007a2038bac8eaaed87c982fa", "is": 228}
    found: 228
- [ok] bal: the contract holds 753.1 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe5a04d98538231b0fab9aba60cd73ce4ff3039df"], "is": "753107637452335750807"}
    found: 753107637452335750807
- [ok] bal-old: 752.68 ETH just after the last recovery
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe5a04d98538231b0fab9aba60cd73ce4ff3039df"], "is": "752677806969719758607", "at": 15258748}
    found: 752677806969719758607
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the code has no upgradeTo
    {"selector": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] o1a: Oraclize sender nonce in 2021
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553, "at": 12000000}
    found: 584553
- [ok] o1b: unchanged at the block
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553}
    found: 584553
- [ok] o2a: second sender in August 2021
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63418, "at": 13000000}
    found: 63418
- [ok] o2b: second sender in January 2022
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426, "at": 14000000}
    found: 63426
- [ok] o2c: unchanged since January 2022
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426}
    found: 63426
- [ok] resolver: the mainnet Provable resolver names connector 0x3dbd...fcf6
    {"call": "0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed", "fn": "getAddress()(address)", "is": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6"}
    found: 0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6
- [ok] unreg: Provable's historical callback sender is not a registered callback address at the block
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] s2unreg: the second known sender is not registered either
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] connadmin: the connector's admin is 0xa35f...61cb
    {"storage": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "slot": "0x3", "is": "0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb"}
    found: 0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb
- [ok] admincode: the admin is an account with no code, which can still register a callback sender
    {"code": "0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb", "is": "empty"}
    found: empty, 0 bytes
- [ok] addcb: the connector has addCbAddress, the admin's way to register a callback sender
    {"selector": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "addCbAddress(address,bytes1)"}
    found: 0x627fd3bb present
