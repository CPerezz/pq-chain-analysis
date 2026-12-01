# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
HexLotto's fixed 3,000-gas recovery stops every prize draw for good

Contract: HexLotto 0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $13, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24#code)

Why this severity: The 3,000 gas to the precompile is fixed in code, with no proxy or upgrade path.

What happens: HexLotto's pot callback checks its oracle proof with a 3,000-gas recovery. Under EIP-8151 every proof fails and the pots stay locked. Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.

What the team can do: Trigger finishYearly, and after lowering the minimum pot, finishThreeYearly, before EIP-8151; draws pay only if Provable answers again.

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24#code) reverts on a failed proof; only its success branch pays a pot to a winner.

# Sentences of What happens

- what-1: HexLotto's pot callback checks its oracle proof with a 3,000-gas recovery.  (checks: cb, ver, pay-y, pay-3)
- what-2: Under EIP-8151 every proof fails and the pots stay locked.  (checks: gas, ver, revert, yp, tp)
- what-3: Provable's connector accepts neither known callback sender today, so draws are dormant; its admin can register one again.  (checks: resolver, unreg, s2unreg, connadmin, admincode, addcb)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks revert, pay-y, pay-3
- justification: checks gas, no-proxy
- action: checks fy, f3, setmin, owner, owner-eoa, owner-nonce, minpot, yp, tp
- whose (users): checks entry, pots-y, pots-3, yp, tp, h2, hexbal
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] gas: the precompile gets a fixed 3,000 gas
    {"source": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "file": "HexLotto.sol", "line": 1274, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: HexLotto.sol lines 1274-1274: ret := call(3000, 1, 0, size, 128, size, 32) // NOTE: we can reuse the request memory because we deal with the return co
- [ok] ver: a proof signature counts only when the recovery returns the expected key
    {"source": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "file": "HexLotto.sol", "lines": [1139, 1144], "has": "(address(uint160(uint256(keccak256(_pubkey)))) == signer)"}
    found: HexLotto.sol lines 1139-1144: (sigok, signer) = safer_ecrecover(_tosignh, 27, sigr, sigs); if (address(uint160(uint256(keccak256(_pubkey)))) == signer
- [ok] cb: the draw is completed only by the oracle's callback
    {"source": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "file": "HexLotto.sol", "line": 2120, "has": "require(msg.sender == provable_cbAddress());"}
    found: HexLotto.sol lines 2120-2120: require(msg.sender == provable_cbAddress());
- [ok] revert: a failed proof reverts the whole callback
    {"source": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "file": "HexLotto.sol", "line": 2129, "has": "revert(\"Proof verification failed.\");"}
    found: HexLotto.sol lines 2129-2129: revert("Proof verification failed.");
- [ok] pay-y: the yearly pot is paid to a winner
    {"source": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "file": "HexLotto.sol", "line": 2069, "has": "require(ERC20(token).transfer(yearlyWinner, prizeAmount), \"Transfer failed\");"}
    found: HexLotto.sol lines 2069-2069: require(ERC20(token).transfer(yearlyWinner, prizeAmount), "Transfer failed");
- [ok] pay-3: the three-yearly pot is paid to a winner
    {"source": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "file": "HexLotto.sol", "line": 2101, "has": "require(ERC20(token).transfer(threeYearlyWinner, threeYearlyPot), \"Transfer failed\");"}
    found: HexLotto.sol lines 2101-2101: require(ERC20(token).transfer(threeYearlyWinner, threeYearlyPot), "Transfer failed");
- [ok] entry: the pots are filled from players' ticket purchases
    {"source": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "file": "HexLotto.sol", "lines": [1805, 1806], "has": "threeYearlyPot += quantities[5];"}
    found: HexLotto.sol lines 1805-1806: yearlyPot += quantities[4]; threeYearlyPot += quantities[5];
- [ok] pots-y: a ticket buyer pays HEX into the contract
    {"source": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "file": "HexLotto.sol", "line": 1826, "has": "require(ERC20(token).transferFrom(msg.sender, address(this), quantity), \"Transfer failed.\");"}
    found: HexLotto.sol lines 1826-1826: require(ERC20(token).transferFrom(msg.sender, address(this), quantity), "Transfer failed.");
- [ok] pots-3: the yearly pot takes a share of each purchase
    {"source": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "file": "HexLotto.sol", "line": 1805, "has": "yearlyPot += quantities[4];"}
    found: HexLotto.sol lines 1805-1805: yearlyPot += quantities[4];
- [ok] yp: yearly pot: 37,800 HEX
    {"call": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "fn": "yearlyPot()(uint256)", "is": "3780000000000"}
    found: 3780000000000
- [ok] tp: three-yearly pot: 9,450 HEX
    {"call": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "fn": "threeYearlyPot()(uint256)", "is": "945000000000"}
    found: 945000000000
- [ok] h2: HEX2 share: 9,450 HEX
    {"call": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "fn": "hex2amount()(uint256)", "is": "945000000000"}
    found: 945000000000
- [ok] hexbal: the contract holds 56,700 HEX, the pots plus the HEX2 share
    {"call": "0x2b591e99afe9f32eaa6214f7b7629768c40eeb39", "fn": "balanceOf(address)(uint256)", "args": ["0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24"], "is": "5670000000000"}
    found: 5670000000000
- [ok] fy: anyone can start the yearly draw once its conditions hold
    {"source": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "file": "HexLotto.sol", "lines": [2052, 2058], "has": "provableRandomNumber(4);"}
    found: HexLotto.sol lines 2052-2058: function finishYearly() external { require(now > lastYearly.add(threeHundredDays), "Can only finish game once every 300 
- [ok] f3: the three-yearly draw needs its pot above the minimum
    {"source": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "file": "HexLotto.sol", "lines": [2085, 2090], "has": "require(threeYearlyPot >  minimumPotAmount, \"3 yearly pot needs to be higher before game can finish\");"}
    found: HexLotto.sol lines 2085-2090: function finishThreeYearly() external { require(now > lastThreeYearly.add(threeYears), "Can only finish game every three
- [ok] setmin: the owner sets the minimum pot
    {"source": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "file": "HexLotto.sol", "lines": [1738, 1740], "has": "minimumPotAmount = amount;"}
    found: HexLotto.sol lines 1738-1740: function setMinimumPot(uint256 amount) public onlyOwner{ require(amount > 0, "amount must be greater than 0"); minimumPo
- [ok] minpot: minimum pot: 25,500 HEX
    {"call": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "fn": "minimumPotAmount()(uint256)", "is": "2550000000000"}
    found: 2550000000000
- [ok] owner: the owner
    {"call": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "fn": "owner()(address)", "is": "0x285ee70ca0caa154f1fb3c2002e9876e2057b98d"}
    found: 0x285ee70ca0caa154f1fb3c2002e9876e2057b98d
- [ok] owner-eoa: the owner is a key without code
    {"code": "0x285ee70ca0caa154f1fb3c2002e9876e2057b98d", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner key has sent transactions
    {"nonce": "0x285ee70ca0caa154f1fb3c2002e9876e2057b98d", "is": 133}
    found: 133
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0xb9b2c64757fdc01a66f528dfa8e4b31a15a0ae24", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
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
