# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
EtheRate Game's fixed 3,000-gas recovery stops every draw for good

Contract: Game 0x656db34fd512fb22ce16bbc621c58394ebb823c4
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $90, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x656db34fd512fb22ce16bbc621c58394ebb823c4#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: The Game's payout callback checks its Oraclize proof with a 3,000-gas recovery. Under EIP-8151 every proof fails and round 1's 0.05 ETH of bets stays locked. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x656db34fd512fb22ce16bbc621c58394ebb823c4#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x656db34fd512fb22ce16bbc621c58394ebb823c4#code) reverts on a failed proof; withdrawAllWei and thisIsTheEnd need zero open bets.

# Sentences of What happens

- what-1: The Game's payout callback checks its Oraclize proof with a 3,000-gas recovery.  (checks: cb, ver, pay)
- what-2: Under EIP-8151 every proof fails and round 1's 0.05 ETH of bets stays locked.  (checks: gas, revert, nobets, reset, bank)
- what-3: Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.  (checks: resolver, unreg, s2unreg, connadmin, admincode, addcb)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks revert, nobets
- justification: checks gas, no-proxy
- whose (users): checks betline, bank, bets
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] gas: the precompile gets a fixed 3,000 gas
    {"source": "0x656db34fd512fb22ce16bbc621c58394ebb823c4", "file": "Game.sol", "line": 1175, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: Game.sol lines 1175-1175: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] ver: a proof signature counts only when the recovery returns the expected key
    {"source": "0x656db34fd512fb22ce16bbc621c58394ebb823c4", "file": "Game.sol", "line": 1014, "has": "if (address(keccak256(pubkey)) == signer) return true;"}
    found: Game.sol lines 1014-1014: if (address(keccak256(pubkey)) == signer) return true;
- [ok] cb: the oracle callback runs the draw
    {"source": "0x656db34fd512fb22ce16bbc621c58394ebb823c4", "file": "Game.sol", "line": 1660, "has": "function __callback(bytes32 _queryId, string _result, bytes _proof) public"}
    found: Game.sol lines 1660-1660: function __callback(bytes32 _queryId, string _result, bytes _proof) public
- [ok] revert: a failed proof reverts the whole callback
    {"source": "0x656db34fd512fb22ce16bbc621c58394ebb823c4", "file": "Game.sol", "line": 1663, "has": "require (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0);"}
    found: Game.sol lines 1663-1663: require (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0);
- [ok] pay: play() pays the round's bank to the winner
    {"source": "0x656db34fd512fb22ce16bbc621c58394ebb823c4", "file": "Game.sol", "line": 1604, "has": "winnerAddress.transfer(AP_nowRoundBankBalanceWei);"}
    found: Game.sol lines 1604-1604: winnerAddress.transfer(AP_nowRoundBankBalanceWei);
- [ok] reset: only play() clears the open bets
    {"source": "0x656db34fd512fb22ce16bbc621c58394ebb823c4", "file": "Game.sol", "line": 1612, "has": "GP_amountBets = 0;"}
    found: Game.sol lines 1612-1612: GP_amountBets = 0;
- [ok] nobets: the admin withdrawals and selfdestruct need zero open bets
    {"source": "0x656db34fd512fb22ce16bbc621c58394ebb823c4", "file": "Game.sol", "line": 1376, "has": "require(GP_amountBets == 0);"}
    found: Game.sol lines 1376-1376: require(GP_amountBets == 0);
- [ok] betline: players' bets make up the round bank
    {"source": "0x656db34fd512fb22ce16bbc621c58394ebb823c4", "file": "Game.sol", "line": 1558, "has": "AP_nowRoundBankBalanceWei = AP_nowRoundBankBalanceWei + amountBetsSizeWei;"}
    found: Game.sol lines 1558-1558: AP_nowRoundBankBalanceWei = AP_nowRoundBankBalanceWei + amountBetsSizeWei;
- [ok] bank: round bank of 0.05 ETH
    {"call": "0x656db34fd512fb22ce16bbc621c58394ebb823c4", "fn": "AP_nowRoundBankBalanceWei()(uint256)", "is": "50000000000000000"}
    found: 50000000000000000
- [ok] bets: 5 open bets in the round
    {"call": "0x656db34fd512fb22ce16bbc621c58394ebb823c4", "fn": "GP_amountBets()(uint256)", "is": 5}
    found: 5
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x656db34fd512fb22ce16bbc621c58394ebb823c4", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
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
