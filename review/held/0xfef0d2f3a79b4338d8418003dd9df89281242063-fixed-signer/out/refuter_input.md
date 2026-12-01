# The author proposes: not-affected

The only recoveries are in the oracle's random-number proof check, which gives the precompile a fixed 3,000 gas and checks a Ledger key fixed in the code. The callback reaches that check only while a supply generation is pending, and generateSupply starts one only for a day with no supply. At the block every one of the 50 investment days has its supply, none is pending, and no owner or setter exists, so the path is closed for good. The fixed Ledger key sits on this same closed path; the fixed-gas-recovery row of this address carries the same disproof.

# The author's checks, as run

- [ok] gas3000: the recovery gets a fixed 3,000 gas
    {"source": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "file": "LiquidityTransformer.sol", "line": 1138, "has": "ret := call(3000, 1, 0, size, 128, size, 32)"}
    found: LiquidityTransformer.sol lines 1138-1138: ret := call(3000, 1, 0, size, 128, size, 32) // NOTE: we can reuse the request memory because we deal with the return co
- [ok] verify: verifySig, used only in the oracle's random-proof check, recovers with that call
    {"source": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "file": "LiquidityTransformer.sol", "lines": [1003, 1008], "has": "safer_ecrecover(_tosignh, 27, sigr, sigs);"}
    found: LiquidityTransformer.sol lines 1003-1008: (sigok, signer) = safer_ecrecover(_tosignh, 27, sigr, sigs); if (address(uint160(uint256(keccak256(_pubkey)))) == signer
- [ok] ledger: the proof is checked against a Ledger key fixed in the code
    {"source": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "file": "LiquidityTransformer.sol", "lines": [1029, 1035], "has": "verifySig(sha256(tosign3), sig3, LEDGERKEY);"}
    found: LiquidityTransformer.sol lines 1029-1035: bytes memory LEDGERKEY = hex"7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8537a2f8e86a46baec82864e98dd
- [ok] cbreq: the callback refuses before the proof check unless a generation is pending
    {"source": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "file": "LiquidityTransformer.sol", "lines": [1775, 1779], "has": "g.generationDayBuffer > 0 &&"}
    found: LiquidityTransformer.sol lines 1775-1779: require( g.generationDayBuffer > 0 && g.generationDayBuffer <= INVESTMENT_DAYS, 'WISE: incorrect generation day' );
- [ok] bufset: only generateSupply sets a pending day, and only for a day whose supply is zero
    {"source": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "file": "LiquidityTransformer.sol", "lines": [1696, 1702], "has": "g.generationDayBuffer = _investmentDay;"}
    found: LiquidityTransformer.sol lines 1696-1702: require( dailyTotalSupply[_investmentDay] == 0, 'WISE: supply already generated' ); g.generationDayBuffer = _investmentD
- [ok] gstate: at the block 50 days are generated and no generation is pending (generationDayBuffer 0)
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "data": "0xe2179b8e", "is": "0x000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000086b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x00000000000000000000000000000000000000000000000000000000000000320000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
- [ok] funded: 50 days were funded
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "fundedDays()(uint8)", "is": 50}
    found: 50
- [ok] sup1: day 1's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [1], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup2: day 2's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [2], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup3: day 3's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [3], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup4: day 4's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [4], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup5: day 5's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [5], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup6: day 6's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [6], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup7: day 7's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [7], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup8: day 8's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [8], "is": 4753838000000000000000000}
    found: 4753838000000000000000000
- [ok] sup9: day 9's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [9], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup10: day 10's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [10], "is": 5243147000000000000000000}
    found: 5243147000000000000000000
- [ok] sup11: day 11's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [11], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup12: day 12's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [12], "is": 2580931000000000000000000}
    found: 2580931000000000000000000
- [ok] sup13: day 13's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [13], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup14: day 14's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [14], "is": 5238558000000000000000000}
    found: 5238558000000000000000000
- [ok] sup15: day 15's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [15], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup16: day 16's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [16], "is": 4996006000000000000000000}
    found: 4996006000000000000000000
- [ok] sup17: day 17's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [17], "is": 5688081000000000000000000}
    found: 5688081000000000000000000
- [ok] sup18: day 18's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [18], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup19: day 19's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [19], "is": 5727150000000000000000000}
    found: 5727150000000000000000000
- [ok] sup20: day 20's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [20], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup21: day 21's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [21], "is": 4550019000000000000000000}
    found: 4550019000000000000000000
- [ok] sup22: day 22's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [22], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup23: day 23's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [23], "is": 5853506000000000000000000}
    found: 5853506000000000000000000
- [ok] sup24: day 24's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [24], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup25: day 25's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [25], "is": 4735010000000000000000000}
    found: 4735010000000000000000000
- [ok] sup26: day 26's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [26], "is": 133872000000000000000000}
    found: 133872000000000000000000
- [ok] sup27: day 27's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [27], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup28: day 28's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [28], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup29: day 29's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [29], "is": 4228904000000000000000000}
    found: 4228904000000000000000000
- [ok] sup30: day 30's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [30], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup31: day 31's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [31], "is": 3841646000000000000000000}
    found: 3841646000000000000000000
- [ok] sup32: day 32's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [32], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup33: day 33's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [33], "is": 6265713000000000000000000}
    found: 6265713000000000000000000
- [ok] sup34: day 34's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [34], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup35: day 35's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [35], "is": 6350219000000000000000000}
    found: 6350219000000000000000000
- [ok] sup36: day 36's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [36], "is": 6194153000000000000000000}
    found: 6194153000000000000000000
- [ok] sup37: day 37's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [37], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup38: day 38's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [38], "is": 4455811000000000000000000}
    found: 4455811000000000000000000
- [ok] sup39: day 39's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [39], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup40: day 40's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [40], "is": 2559090000000000000000000}
    found: 2559090000000000000000000
- [ok] sup41: day 41's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [41], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup42: day 42's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [42], "is": 4132049000000000000000000}
    found: 4132049000000000000000000
- [ok] sup43: day 43's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [43], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup44: day 44's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [44], "is": 3808813000000000000000000}
    found: 3808813000000000000000000
- [ok] sup45: day 45's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [45], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup46: day 46's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [46], "is": 7330678000000000000000000}
    found: 7330678000000000000000000
- [ok] sup47: day 47's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [47], "is": 7272510000000000000000000}
    found: 7272510000000000000000000
- [ok] sup48: day 48's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [48], "is": 7166391000000000000000000}
    found: 7166391000000000000000000
- [ok] sup49: day 49's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [49], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
- [ok] sup50: day 50's supply is already generated
    {"call": "0xfef0d2f3a79b4338d8418003dd9df89281242063", "fn": "dailyTotalSupply(uint256)(uint256)", "args": [50], "is": 5000000000000000000000000}
    found: 5000000000000000000000000
