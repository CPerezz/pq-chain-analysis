# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · confirmed  (as of 2026-11-18)
HEXLOTTO's fixed 3,000-gas recovery stops every prize draw for good

Contract: HEXLOTTO 0x51a46d6f029bd7da36b16ea78baca80b2c447059
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $2, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x51a46d6f029bd7da36b16ea78baca80b2c447059#code)

Why this severity: The 3,000 gas given to the signature check is fixed in code, with no proxy or upgrade path.

What happens: HEXLOTTO pays its four HEX prize pots only through a Provable callback that checks a proof by signature recovery. The recovery gets a fixed 3,000 gas, so under EIP-8151 the proof always fails and the 42,000 HEX in the pots stay locked. The oracle's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- [safer_ecrecover](https://etherscan.io/address/0x51a46d6f029bd7da36b16ea78baca80b2c447059#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x51a46d6f029bd7da36b16ea78baca80b2c447059#code) reverts on a failed proof; only the success branch pays a pot to its winner.

# Sentences of What happens

- what-1: HEXLOTTO pays its four HEX prize pots only through a Provable callback that checks a proof by signature recovery.  (checks: cb, ver, pick, pay)
- what-2: The recovery gets a fixed 3,000 gas, so under EIP-8151 the proof always fails and the 42,000 HEX in the pots stay locked.  (checks: gas, revert, bal, zero)
- what-3: The oracle's known senders have sent nothing since January 2022.  (checks: o1a, o1b, o2a, o2b, o2c)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks revert, pick, pay
- justification: checks gas, no-proxy
- whose (users): checks pot, bal, entry
- pattern PQ-14, severity CRITICAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] gas: the precompile gets a fixed 3,000 gas
    {"source": "0x51a46d6f029bd7da36b16ea78baca80b2c447059", "file": "HEXLOTTO.sol", "line": 1272, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: HEXLOTTO.sol lines 1272-1272: ret := call(3000, 1, 0, size, 128, size, 32) // NOTE: we can reuse the request memory because we deal with the return co
- [ok] ver: proof signatures are recovered through safer_ecrecover
    {"source": "0x51a46d6f029bd7da36b16ea78baca80b2c447059", "file": "HEXLOTTO.sol", "line": 1137, "has": "(sigok, signer) = safer_ecrecover(_tosignh, 27, sigr, sigs);"}
    found: HEXLOTTO.sol lines 1137-1137: (sigok, signer) = safer_ecrecover(_tosignh, 27, sigr, sigs);
- [ok] cb: the callback accepts only the Provable sender
    {"source": "0x51a46d6f029bd7da36b16ea78baca80b2c447059", "file": "HEXLOTTO.sol", "line": 2090, "has": "require(msg.sender == provable_cbAddress());"}
    found: HEXLOTTO.sol lines 2090-2090: require(msg.sender == provable_cbAddress());
- [ok] revert: a failed proof reverts the callback
    {"source": "0x51a46d6f029bd7da36b16ea78baca80b2c447059", "file": "HEXLOTTO.sol", "line": 2099, "has": "revert(\"Proof verification failed.\");"}
    found: HEXLOTTO.sol lines 2099-2099: revert("Proof verification failed.");
- [ok] pick: draws run only in the success branch
    {"source": "0x51a46d6f029bd7da36b16ea78baca80b2c447059", "file": "HEXLOTTO.sol", "line": 2105, "has": "pickHourlyWinner(generateRandomNumber(_result));"}
    found: HEXLOTTO.sol lines 2105-2105: pickHourlyWinner(generateRandomNumber(_result));
- [ok] pay: the pot is paid in HEX to the winner
    {"source": "0x51a46d6f029bd7da36b16ea78baca80b2c447059", "file": "HEXLOTTO.sol", "line": 1934, "has": "require(ERC20(token).transfer(hourlyWinner, winnings), \"transfer failed\");"}
    found: HEXLOTTO.sol lines 1934-1934: require(ERC20(token).transfer(hourlyWinner, winnings), "transfer failed");
- [ok] zero: the pot is cleared only after the draw
    {"source": "0x51a46d6f029bd7da36b16ea78baca80b2c447059", "file": "HEXLOTTO.sol", "line": 1939, "has": "hourlyPot = 0;"}
    found: HEXLOTTO.sol lines 1939-1939: hourlyPot = 0;
- [ok] entry: players' ticket HEX fills the pots
    {"source": "0x51a46d6f029bd7da36b16ea78baca80b2c447059", "file": "HEXLOTTO.sol", "line": 1797, "has": "hourlyPot += quantities[0];"}
    found: HEXLOTTO.sol lines 1797-1797: hourlyPot += quantities[0];
- [ok] pot: hourly pot holds 34,500 HEX
    {"call": "0x51a46d6f029bd7da36b16ea78baca80b2c447059", "fn": "hourlyPot()(uint256)", "is": "3450000000000"}
    found: 3450000000000
- [ok] bal: the contract holds 42,000 HEX, the sum of the four pots
    {"call": "0x2b591e99afe9f32eaa6214f7b7629768c40eeb39", "fn": "balanceOf(address)(uint256)", "args": ["0x51a46d6f029bd7da36b16ea78baca80b2c447059"], "is": "4200000000000"}
    found: 4200000000000
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x51a46d6f029bd7da36b16ea78baca80b2c447059", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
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
