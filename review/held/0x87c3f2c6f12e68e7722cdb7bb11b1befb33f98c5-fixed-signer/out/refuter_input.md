# The author proposes: not-affected

No key is fixed in the code: the address recovered is the account that delegates itself to this code with EIP-7702 in the same transaction, and EIP-8151 still recovers delegated accounts.

# The author's checks, as run

- [ok] absent: the recovered address is not a constant in the code
    {"bytecode": "0x87c3f2c6f12e68e7722cdb7bb11b1befb33f98c5", "has": "6bd36310cec97dcb2499fafe285b48a6f8d0fd13", "absent": true}
    found: absent in 13,668 bytes
- [ok] tx: the transaction that recovered this signer called this contract
    {"tx": "0x2c72856a34a43d6a090945400a7e1efd698ae13b5f90f2fd9690eb7f2c9b2f7e", "to": "0x87c3f2c6f12e68e7722cdb7bb11b1befb33f98c5", "ok": true}
    found: block 26,406,501, to 0x87c3f2c6f12e68e7722cdb7bb11b1befb33f98c5, succeeded
- [ok] n0: the signer's nonce before the transaction
    {"nonce": "0x6bd36310cec97dcb2499fafe285b48a6f8d0fd13", "at": 26406500, "is": 446}
    found: 446
- [ok] n1: the signer's nonce moved by one in that block, from its authorization
    {"nonce": "0x6bd36310cec97dcb2499fafe285b48a6f8d0fd13", "at": 26406501, "is": 447}
    found: 447
- [ok] del: in that block the signer delegated its own account to this code
    {"code": "0x6bd36310cec97dcb2499fafe285b48a6f8d0fd13", "at": 26406501, "is": "delegation", "target": "0x87c3f2c6f12e68e7722cdb7bb11b1befb33f98c5"}
    found: delegation, 23 bytes, delegated to 0x87c3f2c6f12e68e7722cdb7bb11b1befb33f98c5
- [ok] r-del: with the signer delegated, the transaction still succeeds under EIP-8151
    {"replay": "0x3539dde9d8202f41abeafac5cf0fad25b00defa80236b5569d5a1274c2cc049b", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
