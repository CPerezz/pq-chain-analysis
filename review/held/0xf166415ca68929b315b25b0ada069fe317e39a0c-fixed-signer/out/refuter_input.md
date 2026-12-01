# The author proposes: not-affected

The fixed Ledger key is checked only through the proof's signature recovery, whose single call to ecrecover gets a fixed 3,000 gas; that fault is the fixed-gas card on this address, which covers this key.

# The author's checks, as run

- [ok] gas: the call to the ecrecover precompile (address 1) gets a fixed 3,000 gas (PUSH1 1, PUSH2 0x0bb8, CALL)
    {"bytecode": "0xf166415ca68929b315b25b0ada069fe317e39a0c", "has": "606082015260208160808360006001610bb8f1"}
    found: present in 16,477 bytes
- [ok] key: the fixed Ledger key is in the code, checked through the proof's signature recovery
    {"bytecode": "0xf166415ca68929b315b25b0ada069fe317e39a0c", "has": "7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8"}
    found: present in 16,477 bytes
- [ok] proof: the callback runs the proof check and jumps to 0x98f when it fails
    {"bytecode": "0xf166415ca68929b315b25b0ada069fe317e39a0c", "has": "61140c565b60ff16151561098f57"}
    found: present in 16,477 bytes
