# The author proposes: not-affected

Covered by the fixed-gas-recovery card on this address: every recovery here gets a fixed 3,000 gas, so under EIP-8151 none succeeds for anyone; the fixed Ledger key moving to real code changes nothing beyond that.

# The author's checks, as run

- [ok] gas: all recoveries share this fixed-gas call
    {"source": "0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9", "file": "LuckyStrike.sol", "line": 1326, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: LuckyStrike.sol lines 1326-1326: ret := call(3000, 1, 0, size, 128, size, 32)
- [ok] key: the fixed Ledger key is checked through the same call
    {"source": "0xbfb45549e5630e1f4e6bb4d3f7132563100e08c9", "file": "LuckyStrike.sol", "line": 1198, "has": "sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);"}
    found: LuckyStrike.sol lines 1198-1198: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
