# The author proposes: not-affected

The Ledger key comparison runs only after safer_ecrecover's fixed 3,000-gas call, which fails for every signature once EIP-8151 is live, whatever account the key belongs to. The fixed-gas-recovery card on this address covers the whole proof path.

# The author's checks, as run

- [ok] gas: every recovery in this code shares this fixed-gas call
    {"source": "0x48d8f22d45e40f34cb7c10799f31246f134e9b7f", "file": "EtherFlipGold.sol", "has": "ret := call(3000, 1, 0, size, 128, size, 32)", "line": 985}
    found: EtherFlipGold.sol lines 985-985: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] ver: verifySig recovers only through safer_ecrecover
    {"source": "0x48d8f22d45e40f34cb7c10799f31246f134e9b7f", "file": "EtherFlipGold.sol", "has": "(sigok, signer) = safer_ecrecover(tosignh, 27, sigr, sigs);", "lines": [814, 817]}
    found: EtherFlipGold.sol lines 814-817: (sigok, signer) = safer_ecrecover(tosignh, 27, sigr, sigs); if (address(sha3(pubkey)) == signer) return true; else { (si
- [ok] key: the fixed Ledger key is checked through the same recovery call
    {"source": "0x48d8f22d45e40f34cb7c10799f31246f134e9b7f", "file": "EtherFlipGold.sol", "has": "sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);", "line": 852}
    found: EtherFlipGold.sol lines 852-852: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
