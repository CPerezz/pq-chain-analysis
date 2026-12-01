# The author proposes: not-affected

The Ledger key comparison runs only after safer_ecrecover's fixed 3,000-gas call, which fails for every signature once EIP-8151 is live, whatever account the key belongs to. The fixed-gas-recovery card on this address covers the whole proof path.

# The author's checks, as run

- [ok] gas: every recovery in this code shares this fixed-gas call
    {"source": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "file": "EthereumPot.sol", "line": 973, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: EthereumPot.sol lines 973-973: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] key: the fixed Ledger key is checked through the same recovery call
    {"source": "0xc797f7d82962157b4c73d43dc7723df0f82c0194", "file": "EthereumPot.sol", "line": 851, "has": "sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);"}
    found: EthereumPot.sol lines 851-851: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
