# The author proposes: question



Questions:
- No replay of this Safe's own transaction exists. Replay execTransaction 0x5d9cb224266b6782b63a6529a2bb765f4b993fa7833cf9ef51bd761cf263ebea (gas limit 79,584, used 78,689) under runs today, eip8151 and eip8151_more_gas: a revert under eip8151 that passes with more gas makes this a LOW sender-gas-limits finding for its sender; a pass under eip8151 makes it not-affected.

# The author's checks, as run

- [ok] tx: the transaction was sent to this Safe and succeeded
    {"tx": "0x5d9cb224266b6782b63a6529a2bb765f4b993fa7833cf9ef51bd761cf263ebea", "to": "0x29065a4c1f2f20d1e263930088890d6f49fe715a", "ok": true}
    found: block 26,351,289, to 0x29065a4c1f2f20d1e263930088890d6f49fe715a, succeeded
- [ok] ecrecover: owner signatures are recovered with Solidity's ecrecover, which forwards all gas: no gas amount fixed in the code
    {"source": "0xd9db270c1b5e3bd161e8c8503c55ceabee709552", "file": "contracts/GnosisSafe.sol", "line": 299, "has": "currentOwner = ecrecover(dataHash, v, r, s);"}
    found: contracts/GnosisSafe.sol lines 299-299: currentOwner = ecrecover(dataHash, v, r, s);
- [ok] gs010: the signed safeTxGas is checked against the gas left after the signature check, which the sender's limit sets
    {"source": "0xd9db270c1b5e3bd161e8c8503c55ceabee709552", "file": "contracts/GnosisSafe.sol", "line": 170, "has": "require(gasleft() >= ((safeTxGas * 64) / 63).max(safeTxGas + 2500) + 500, \"GS010\");"}
    found: contracts/GnosisSafe.sol lines 170-170: require(gasleft() >= ((safeTxGas * 64) / 63).max(safeTxGas + 2500) + 500, "GS010");
