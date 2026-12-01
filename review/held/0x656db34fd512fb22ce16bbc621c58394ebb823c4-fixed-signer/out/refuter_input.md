# The author proposes: not-affected

The Ledger key comparison runs only after safer_ecrecover's fixed 3,000-gas call, which fails for every signature once EIP-8151 is live, whatever account the key belongs to. The fixed-gas-recovery card on this address covers the whole proof path.

# The author's checks, as run

- [ok] gas: every recovery in this code shares this fixed-gas call
    {"source": "0x656db34fd512fb22ce16bbc621c58394ebb823c4", "file": "Game.sol", "line": 1175, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: Game.sol lines 1175-1175: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] key: the fixed Ledger key is checked through the same recovery call
    {"source": "0x656db34fd512fb22ce16bbc621c58394ebb823c4", "file": "Game.sol", "line": 1051, "has": "sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);"}
    found: Game.sol lines 1051-1051: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
