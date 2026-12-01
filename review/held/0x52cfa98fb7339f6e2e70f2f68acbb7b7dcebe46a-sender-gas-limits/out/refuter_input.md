# The author proposes: question



Questions:
- No replay of this Safe's own transactions exists. Replay execTransaction 0xbcdcc5db0361e57b4118e4dfc2e27851ce5fb10baf2fca38a5b82343288a48c9 (gas limit 109,998, used 107,974), and 0x4c02db3721a7a52d7ec398dba3263f1c912b4ad09b14ce22e2d20509db61ea8e and 0x976fb68db8de6d969f4d74d5d54ab6a59104a1b81455c85b3c6628eccc47fcd2, under runs today, eip8151 and eip8151_more_gas: a revert under eip8151 that passes with more gas makes this a LOW sender-gas-limits finding for their senders; passes under eip8151 make it not-affected.

# The author's checks, as run

- [ok] tx: the transaction was sent to this Safe and succeeded
    {"tx": "0xbcdcc5db0361e57b4118e4dfc2e27851ce5fb10baf2fca38a5b82343288a48c9", "to": "0x52cfa98fb7339f6e2e70f2f68acbb7b7dcebe46a", "ok": true}
    found: block 26,399,399, to 0x52cfa98fb7339f6e2e70f2f68acbb7b7dcebe46a, succeeded
- [ok] ecrecover: owner signatures are recovered with Solidity's ecrecover, which forwards all gas: no gas amount fixed in the code
    {"source": "0xd9db270c1b5e3bd161e8c8503c55ceabee709552", "file": "contracts/GnosisSafe.sol", "line": 299, "has": "currentOwner = ecrecover(dataHash, v, r, s);"}
    found: contracts/GnosisSafe.sol lines 299-299: currentOwner = ecrecover(dataHash, v, r, s);
- [ok] gs010: the signed safeTxGas is checked against the gas left after the signature check, which the sender's limit sets
    {"source": "0xd9db270c1b5e3bd161e8c8503c55ceabee709552", "file": "contracts/GnosisSafe.sol", "line": 170, "has": "require(gasleft() >= ((safeTxGas * 64) / 63).max(safeTxGas + 2500) + 500, \"GS010\");"}
    found: contracts/GnosisSafe.sol lines 170-170: require(gasleft() >= ((safeTxGas * 64) / 63).max(safeTxGas + 2500) + 500, "GS010");
