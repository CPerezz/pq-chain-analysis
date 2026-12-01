# The author proposes: not-affected

The Ledger key comparison runs only after safer_ecrecover's fixed 3,000-gas call, which fails for every signature once EIP-8151 is live, whatever account the key belongs to. The fixed-gas-recovery card on this address covers the whole proof path.

# The author's checks, as run

- [ok] gas: every recovery in this code shares this fixed-gas call
    {"source": "0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c", "file": "LuckyStrike.sol", "line": 1328, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: LuckyStrike.sol lines 1328-1328: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] key: the fixed Ledger key is checked through the same recovery call
    {"source": "0x56c66952a07e8463a9902a31a1ecf1fbd2253d2c", "file": "LuckyStrike.sol", "line": 1200, "has": "sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);"}
    found: LuckyStrike.sol lines 1200-1200: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
