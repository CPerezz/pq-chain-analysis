# The author proposes: not-affected

The fixed Ledger key is compared only after the proof's recovery, which this code makes in one place: a CALL to 0x01 with a constant 3,000 gas that fails for every signature once EIP-8151 is live. The fixed-gas-recovery card on this address covers the whole proof path.

# The author's checks, as run

- [ok] gas: the recovery is a CALL to 0x01 with a constant 3,000 gas
    {"bytecode": "0x59c10dff7cf241836a341898d3bf8f3130985fbe", "has": "6001610bb8f1"}
    found: present in 13,595 bytes
- [ok] key: the fixed Ledger root key is in the code
    {"bytecode": "0x59c10dff7cf241836a341898d3bf8f3130985fbe", "has": "7fb956469c5c9b89"}
    found: present in 13,595 bytes
- [ok] no-other: no all-gas STATICCALL to 0x01 elsewhere
    {"bytecode": "0x59c10dff7cf241836a341898d3bf8f3130985fbe", "has": "60015afa", "absent": true}
    found: absent in 13,595 bytes
