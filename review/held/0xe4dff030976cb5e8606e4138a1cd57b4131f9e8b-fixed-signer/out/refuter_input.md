# The author proposes: not-affected

The Ledger key comparison runs only after safer_ecrecover's fixed 3,000-gas call, which fails for every signature once EIP-8151 is live, whatever account the key belongs to. The fixed-gas-recovery card on this address covers the whole proof path.

# The author's checks, as run

- [ok] gas: every recovery in this code shares this fixed-gas call
    {"source": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "file": "LuckyStrike.sol", "has": "ret := call(3000, 1, 0, size, 128, size, 32)", "line": 1325}
    found: LuckyStrike.sol lines 1325-1325: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] key: the fixed Ledger key is checked through the same recovery call
    {"source": "0xe4dff030976cb5e8606e4138a1cd57b4131f9e8b", "file": "LuckyStrike.sol", "has": "sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);", "line": 1197}
    found: LuckyStrike.sol lines 1197-1197: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
