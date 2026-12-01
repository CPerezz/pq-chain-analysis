# The author proposes: not-affected

The fixed Ledger key is checked only through the Oraclize helper's recovery, which gets a constant 3,000 gas and fails for every signer under EIP-8151 with nobody migrating; the card fixed-gas-recovery on this address covers it, and the code shows no second, separate issue.

# The author's checks, as run

- [ok] gas: PUSH1 0, PUSH1 1 (the precompile), PUSH2 3000, CALL: the only recovery gets a constant 3,000 gas
    {"bytecode": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "has": "60006001610bb8f1"}
    found: present in 21,360 bytes
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the code has no upgradeTo
    {"selector": "0x5f2c33230c668325374f36fdc520e8c23bc75ef5", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
