# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
Casino's number draws lock bets once EIP-8151 raises the signature cost

Contract: Casino 0xfe4a45d6827dcb20a027a891122683e61d6a039c
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xfe4a45d6827dcb20a027a891122683e61d6a039c#code)

Why this severity: No update path: the fixed 3,000 gas fails every draw for good under EIP-8151, whatever the pot holds.

What happens: Casino pays each pot to bettors on the number a Provable callback draws. Its proof check gets a fixed 3,000 gas, below EIP-8151's price, so draws revert and four open bets lock. Provable's two known senders, silent since early 2022, are unregistered; its admin can register one.

What the team can do: Warn open-game bettors the draw pays only if Provable answers before EIP-8151, to winners who accept a 2,300-gas transfer.

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0xfe4a45d6827dcb20a027a891122683e61d6a039c#code) gives the proof's signature check a fixed 3,000 gas; a failed check makes the callback revert.
- [Casino](https://etherscan.io/address/0xfe4a45d6827dcb20a027a891122683e61d6a039c#code) holds 0.0000121 ETH, the stakes of four open bets; no draw has ever paid and no function refunds a bet.
- [Provable's connector](https://etherscan.io/address/0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6) accepts neither known callback sender; its admin, an account without code, can register one.

# Sentences of What happens

- what-1: Casino pays each pot to bettors on the number a Provable callback draws.  (checks: callback, draw, payout)
- what-2: Its proof check gets a fixed 3,000 gas, below EIP-8151's price, so draws revert and four open bets lock.  (checks: gas, gasbyte, step5, sigcmp, proofthrow, eip, nbets, balance)
- what-3: Provable's two known senders, silent since early 2022, are unregistered; its admin can register one.  (checks: resolver, unreg, s2unreg, connadmin, admincode, addcb, snonce, snonce12m, s2nonce, s2nonce13m, s2nonce14m)

# Other parts and their checks

- evidence-1: checks gas, gasbyte, sigcmp, proofthrow
- evidence-2: checks balance, totalbet, nbets, nowinner, divide
- evidence-3: checks resolver, unreg, s2unreg, connadmin, admincode, addcb
- justification: checks gas, gasbyte, proofthrow, noproxy, noupgrade, eip
- action: checks nbets, maxbets, bet, payout, unreg, s2unreg, connadmin, admincode, addcb
- whose (users): checks balance, totalbet, nbets
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] gas: safer_ecrecover calls precompile 0x01 with a constant 3,000 gas
    {"source": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "file": "oraclizeAPI_0.4.sol", "line": 1203, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: oraclizeAPI_0.4.sol lines 1203-1203: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] gasbyte: the deployed code calls address 1 with a constant 3,000 gas (PUSH1 1 PUSH2 0x0bb8 CALL)
    {"bytecode": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "has": "6001610bb8f1"}
    found: present in 16,627 bytes
- [ok] sigcmp: verifySig accepts only when the recovered address equals the address of the expected public key
    {"source": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "file": "oraclizeAPI_0.4.sol", "line": 1039, "has": "if (address(sha3(pubkey)) == signer) return true;"}
    found: oraclizeAPI_0.4.sol lines 1039-1039: if (address(sha3(pubkey)) == signer) return true;
- [ok] step5: every proof verifies the session key's signature over the result, a recovery on every callback
    {"source": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "file": "oraclizeAPI_0.4.sol", "line": 1145, "has": "if (!verifySig(sha256(tosign1), sig1, sessionPubkey)) return false;"}
    found: oraclizeAPI_0.4.sol lines 1145-1145: if (!verifySig(sha256(tosign1), sig1, sessionPubkey)) return false;
- [ok] proofthrow: a proof that fails verification makes the callback revert
    {"source": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "file": "oraclizeAPI_0.4.sol", "line": 1086, "has": "if (proofVerified == false) throw;"}
    found: oraclizeAPI_0.4.sol lines 1086-1086: if (proofVerified == false) throw;
- [ok] callback: __callback runs the proof check before anything else
    {"source": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "file": "Casino.sol", "line": 114, "has": "oraclize_randomDS_proofVerify(_queryId, _result, _proof) onEndGame"}
    found: Casino.sol lines 114-114: ) oraclize_randomDS_proofVerify(_queryId, _result, _proof) onEndGame {
- [ok] draw: the callback sets the winning number and pays out
    {"source": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "file": "Casino.sol", "lines": [119, 120], "has": "numberWinner = (uint(sha3(_result))%10+1);"}
    found: Casino.sol lines 119-120: numberWinner = (uint(sha3(_result))%10+1); distributePrizes();
- [ok] payout: distributePrizes pays each winner with a 2,300-gas transfer
    {"source": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "file": "Casino.sol", "line": 130, "has": "numberBetPlayers[numberWinner][i].transfer(winnerEtherAmount);"}
    found: Casino.sol lines 130-130: numberBetPlayers[numberWinner][i].transfer(winnerEtherAmount);
- [ok] divide: distributePrizes divides the pot by the bettors on numberWinner
    {"source": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "file": "Casino.sol", "line": 126, "has": "uint winnerEtherAmount = totalBet / numberBetPlayers[numberWinner].length;"}
    found: Casino.sol lines 126-126: uint winnerEtherAmount = totalBet / numberBetPlayers[numberWinner].length; // How much each winner gets
- [ok] bet: the bet that fills the game asks the oracle for the draw
    {"source": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "file": "Casino.sol", "line": 92, "has": "if(numberOfBets >= maxAmountOfBets) generateNumberWinner();"}
    found: Casino.sol lines 92-92: if(numberOfBets >= maxAmountOfBets) generateNumberWinner();
- [ok] nbets: four bets are open in the current game
    {"call": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "fn": "numberOfBets()(uint256)", "is": 4}
    found: 4
- [ok] maxbets: a game fills at ten bets
    {"call": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "fn": "maxAmountOfBets()(uint256)", "is": 10}
    found: 10
- [ok] nowinner: no draw has ever set a winning number
    {"call": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "fn": "numberWinner()(uint256)", "is": 0}
    found: 0
- [ok] totalbet: the open bets total 0.0000121 ETH
    {"call": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "fn": "totalBet()(uint256)", "is": 12100000000000}
    found: 12100000000000
- [ok] balance: the contract holds exactly the open bets' stakes
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xfe4a45d6827dcb20a027a891122683e61d6a039c"], "is": 12100000000000}
    found: 12100000000000
- [ok] noproxy: the EIP-1967 implementation slot is empty
    {"storage": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] noupgrade: the code has no upgrade function
    {"selector": "0xfe4a45d6827dcb20a027a891122683e61d6a039c", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [skip] eip: EIP-8151 at the study's pinned commit: a successful recovery costs 3,200 gas (warm) or 6,100 (cold)
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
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
- [ok] snonce: the first known sender's transaction count at the block
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553}
    found: 584553
- [ok] snonce12m: the same count at block 12,000,000
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553, "at": 12000000}
    found: 584553
- [ok] s2nonce: the second known sender's transaction count at the block
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426}
    found: 63426
- [ok] s2nonce13m: the second sender's count at block 13,000,000 (2021-08-10)
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63418, "at": 13000000}
    found: 63418
- [ok] s2nonce14m: unchanged since block 14,000,000 (2022-01-13): silent since early 2022
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426, "at": 14000000}
    found: 63426
