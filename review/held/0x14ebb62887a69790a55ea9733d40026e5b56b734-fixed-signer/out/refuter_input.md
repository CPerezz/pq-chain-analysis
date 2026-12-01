# The author proposes: not-affected

No key is fixed in the code: the address recovered is the account that delegates itself to this code with EIP-7702 in the same transaction, and EIP-8151 still recovers delegated accounts.

# The author's checks, as run

- [ok] absent: the recovered address is not a constant in the code
    {"bytecode": "0x14ebb62887a69790a55ea9733d40026e5b56b734", "has": "bc376f8d9ec9a5ebe24bbd2b48a9ff98847965fd", "absent": true}
    found: absent in 13,311 bytes
- [ok] tx: the transaction that recovered this signer called this contract
    {"tx": "0xfb09a973676faa9a09ed938b60c0abc95137e991756a4e29a732bee9c51bace3", "to": "0x14ebb62887a69790a55ea9733d40026e5b56b734", "ok": true}
    found: block 26,387,920, to 0x14ebb62887a69790a55ea9733d40026e5b56b734, succeeded
- [ok] n0: the signer's nonce before the transaction
    {"nonce": "0xbc376f8d9ec9a5ebe24bbd2b48a9ff98847965fd", "at": 26387919, "is": 14}
    found: 14
- [ok] n1: the signer's nonce moved by one in that block, from its authorization
    {"nonce": "0xbc376f8d9ec9a5ebe24bbd2b48a9ff98847965fd", "at": 26387920, "is": 15}
    found: 15
- [ok] del: in that block the signer delegated its own account to this code
    {"code": "0xbc376f8d9ec9a5ebe24bbd2b48a9ff98847965fd", "at": 26387920, "is": "delegation", "target": "0x14ebb62887a69790a55ea9733d40026e5b56b734"}
    found: delegation, 23 bytes, delegated to 0x14ebb62887a69790a55ea9733d40026e5b56b734
