# The author proposes: question



Questions:
- Where does this executor recover signatures? Its runtime has no staticcall to the ecrecover precompile (the only precompile-free STATICCALLs are balanceOf/price reads); its one non-fallback DELEGATECALL (offset 0x2840) takes its target from call data or a computed value, not a constant. Which library address did the traced transactions (e.g. 0x3cf8bbd5f2b4b117d643137d492111293f776ee2caf337ccf66b2fcafd313f88) delegatecall, and which entry selector reaches it?
- Is that entry gated by the owner (slot 4) or an allowlist before the signature? Unlike sibling 0x2d53a516, this code has no slot-8 allowlist check.
- Did anyone call 0x32d96667 in the 90 days to block 26,438,999, and does any account approve tokens to it (Approval logs with it as spender)? It holds no ETH; if neither, the row has no finding.
- Known so far: owner (slot 4) is 0xef48...8819, an account without code and nonce 32,401, the same address the traces recovered; owner-only setOwner (0x13af4035) is present, so a live owner could replace itself as in the sibling's LOW card.

# The author's checks, as run

- [ok] owner: the owner at the block
    {"call": "0x32d96667be9986bea89dcef0aab29b3d1959f5a5", "fn": "getOwner()(address)", "is": "0xef482680be137edba1f6fea4516d314282318819"}
    found: 0xef482680be137edba1f6fea4516d314282318819
- [ok] slot4: slot 4 holds the owner
    {"storage": "0x32d96667be9986bea89dcef0aab29b3d1959f5a5", "slot": "0x4", "is": "0x000000000000000000000000ef482680be137edba1f6fea4516d314282318819"}
    found: 0x000000000000000000000000ef482680be137edba1f6fea4516d314282318819
- [ok] ownercode: the owner has no code
    {"code": "0xef482680be137edba1f6fea4516d314282318819", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner is live
    {"nonce": "0xef482680be137edba1f6fea4516d314282318819", "min": 32401}
    found: 32401
- [ok] setowner: setOwner is in the code
    {"selector": "0x32d96667be9986bea89dcef0aab29b3d1959f5a5", "fn": "setOwner(address)"}
    found: 0x13af4035 present
- [ok] gate: CALLER == slot 4 gates appear in the code
    {"bytecode": "0x32d96667be9986bea89dcef0aab29b3d1959f5a5", "has": "60045473ffffffffffffffffffffffffffffffffffffffff163314"}
    found: present in 16,764 bytes
- [ok] noallow: no slot-8 caller allowlist as in the sibling
    {"bytecode": "0x32d96667be9986bea89dcef0aab29b3d1959f5a5", "has": "5b335f90815260086020526040812054819060ff16", "absent": true}
    found: absent in 16,764 bytes
- [ok] norec: no direct ecrecover precompile call
    {"bytecode": "0x32d96667be9986bea89dcef0aab29b3d1959f5a5", "has": "60015afa", "absent": true}
    found: absent in 16,764 bytes
- [ok] no1271: no ERC-1271
    {"bytecode": "0x32d96667be9986bea89dcef0aab29b3d1959f5a5", "has": "1626ba7e", "absent": true}
    found: absent in 16,764 bytes
- [ok] eth: holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x32d96667be9986bea89dcef0aab29b3d1959f5a5"], "is": "0"}
    found: 0
- [ok] weth: holds no WETH
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "balanceOf(address)(uint256)", "args": ["0x32d96667be9986bea89dcef0aab29b3d1959f5a5"], "is": "0"}
    found: 0
