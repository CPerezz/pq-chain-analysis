# The author proposes: not-affected

The Ledger key comparison runs only after safer_ecrecover's fixed 3,000-gas call, which fails for every signature once EIP-8151 is live, whatever account the key belongs to. The fixed-gas-recovery card on this address covers the whole proof path.

# The author's checks, as run

- [ok] gas: every recovery in this code shares this fixed-gas call
    {"source": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "file": "MZT1.sol", "line": 1186, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: MZT1.sol lines 1186-1186: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] key: the fixed Ledger key is checked through the same recovery call
    {"source": "0x0bc146385d4a1b64bf214279d7b84784f1ade72b", "file": "MZT1.sol", "line": 1062, "has": "sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);"}
    found: MZT1.sol lines 1062-1062: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
