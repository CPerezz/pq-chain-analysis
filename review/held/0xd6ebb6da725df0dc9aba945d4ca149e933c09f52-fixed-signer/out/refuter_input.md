# The author proposes: not-affected

The pool asks for delegateSigner's signature only when antiSnipeEnabled is true. For this pool that flag is false and is read from arguments fixed in the clone's own code, so no function or key can turn the check on.

# The author's checks, as run

- [ok] clone: the pool is a clone that delegates to the fixed code at 0xdf448fd6
    {"bytecode": "0xd6ebb6da725df0dc9aba945d4ca149e933c09f52", "has": "df448fd61b6511f076b5afa1ab116d06c3cc57fb"}
    found: present in 532 bytes
- [ok] off: the anti-snipe signature check is off
    {"call": "0xd6ebb6da725df0dc9aba945d4ca149e933c09f52", "fn": "antiSnipeEnabled()(bool)", "is": false}
    found: False
- [ok] imm: antiSnipeEnabled reads byte 0x10f of the arguments the clone appends from its own code, not storage
    {"bytecode": "0xdf448fd61b6511f076b5afa1ab116d06c3cc57fb", "has": "610e9d61010f61159956"}
    found: present in 13,449 bytes
- [ok] cdl: that reader takes the byte with CALLDATALOAD
    {"bytecode": "0xdf448fd61b6511f076b5afa1ab116d06c3cc57fb", "has": "929092013560f81c"}
    found: present in 13,449 bytes
- [ok] gate: buy calls the signature check 0x213b only when antiSnipeEnabled is true
    {"bytecode": "0xdf448fd61b6511f076b5afa1ab116d06c3cc57fb", "has": "6118ee610e90565b156118ff576118ff8587868661213b56"}
    found: present in 13,449 bytes
- [ok] rec: the check 0x213b recovers the signer
    {"bytecode": "0xdf448fd61b6511f076b5afa1ab116d06c3cc57fb", "has": "61218982846125d956"}
    found: present in 13,449 bytes
- [ok] cmp: and compares it with delegateSigner
    {"bytecode": "0xdf448fd61b6511f076b5afa1ab116d06c3cc57fb", "has": "612193610d6756"}
    found: present in 13,449 bytes
- [ok] status: the pool's status at the block
    {"call": "0xd6ebb6da725df0dc9aba945d4ca149e933c09f52", "fn": "status()(uint8)", "is": 2}
    found: 2
