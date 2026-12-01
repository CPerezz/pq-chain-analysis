# The author proposes: not-affected

The Ledger key comparison runs only after safer_ecrecover's fixed 3,000-gas call, which fails for every signature once EIP-8151 is live, whatever account the key belongs to. The fixed-gas-recovery card on this address covers the whole proof path.

# The author's checks, as run

- [ok] gas: every recovery in this code shares this fixed-gas call
    {"source": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "file": "EtherFlip.sol", "line": 985, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: EtherFlip.sol lines 985-985: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] ver: verifySig recovers through safer_ecrecover
    {"source": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "file": "EtherFlip.sol", "lines": [814, 817], "has": "(sigok, signer) = safer_ecrecover(tosignh, 27, sigr, sigs);"}
    found: EtherFlip.sol lines 814-817: (sigok, signer) = safer_ecrecover(tosignh, 27, sigr, sigs); if (address(sha3(pubkey)) == signer) return true; else { (si
- [ok] key: the fixed Ledger key is checked through the same recovery call
    {"source": "0xe5a04d98538231b0fab9aba60cd73ce4ff3039df", "file": "EtherFlip.sol", "line": 852, "has": "sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);"}
    found: EtherFlip.sol lines 852-852: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
