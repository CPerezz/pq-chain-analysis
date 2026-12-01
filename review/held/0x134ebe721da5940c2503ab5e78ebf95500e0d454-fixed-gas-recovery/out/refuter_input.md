# The author proposes: not-affected

Both proof callbacks (0x27dc297e, 0x38bbfa50), once a proof passes, jump to a shared payout block that loads the stored 'world' registry (storage slot 9) and requires its code before paying the winner, reverting otherwise. world (0xc20a...c638) has no code and nonce 0 at the block, and no function in the runtime writes slot 9 (all 8 reads of it are SLOAD, never SSTORE), so that payout always reverts, with or without EIP-8151. A failing proof already reverts directly on its own ('No proof random number'), and draw() itself already reverts earlier with 'Insufficient funds' because the contract's 0.0278 ETH is short of the query price. buy() is independently dead: a plain-address simulation with a valid, unused number reverts bare because world returns no data to the length check it relies on. The fixed 3,000-gas ecrecover in the proof check changes nothing here: every path through this contract already reverts today, for reasons unrelated to EIP-8151.

# The author's checks, as run

- [ok] gas: the proof check's ecrecover gets a constant 3,000 (0x0bb8) gas
    {"bytecode": "0x134ebe721da5940c2503ab5e78ebf95500e0d454", "has": "60208160808360006001610bb8f1"}
    found: present in 23,118 bytes
- [ok] proofrevert: a failing proof reverts with 'No proof random number'
    {"bytecode": "0x134ebe721da5940c2503ab5e78ebf95500e0d454", "has": "4e6f2070726f6f662072616e646f6d206e756d626572"}
    found: present in 23,118 bytes
- [ok] world: the stored world registry
    {"storage": "0x134ebe721da5940c2503ab5e78ebf95500e0d454", "slot": "0x9", "is": "0x000000000000000000000000c20ae494098761d97fa52c0ab5a0873418c9c638"}
    found: 0x000000000000000000000000c20ae494098761d97fa52c0ab5a0873418c9c638
- [ok] worldcode: the world registry has no code at the block
    {"code": "0xc20ae494098761d97fa52c0ab5a0873418c9c638", "is": "empty"}
    found: empty, 0 bytes
- [ok] worldnonce: the world registry's account has nonce 0 (no code, never recreated)
    {"nonce": "0xc20ae494098761d97fa52c0ab5a0873418c9c638", "is": 0}
    found: 0
- [ok] payoutworld: the shared payout code loads slot 9 (world) and calls its selector 0xd1a1beb4
    {"bytecode": "0x134ebe721da5940c2503ab5e78ebf95500e0d454", "has": "0960009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1663d1a1beb4600a"}
    found: present in 23,118 bytes
- [ok] payoutgate: that call is gated by EXTCODESIZE on the loaded address (world), reverting when it has no code
    {"bytecode": "0x134ebe721da5940c2503ab5e78ebf95500e0d454", "has": "803b1580156125df57600080fd5b505af115"}
    found: present in 23,118 bytes
- [ok] draw-insufficient: draw already reverts before it can send a query, even for the live owner
    {"call": "0x134ebe721da5940c2503ab5e78ebf95500e0d454", "fn": "draw(uint8)", "args": [0], "from": "0x00830acafc8d651d12f588f0aaee646b048f0ee6", "reverts_with": "Insufficient funds"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Insufficient funds', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000)
- [ok] buy-dead: buy reverts bare on a valid, unused number because world returns no data
    {"call": "0x134ebe721da5940c2503ab5e78ebf95500e0d454", "fn": "buy(uint8,uint8)", "args": [0, 4], "from": "0x2222222222222222222222222222222222222222", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
