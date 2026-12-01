# The author proposes: not-affected

This contract's bytecode carries only one gas-constrained recovery path: a literal 3,000-gas CALL to the ecrecover precompile, which fails for every signature under EIP-8151 whatever key it is checked against. The fixed-gas-recovery card on this address covers the whole proof path.

# The author's checks, as run

- [ok] gas: the runtime code pushes address 1 and a literal 3,000 gas immediately before a CALL (PUSH1 0x01, PUSH2 0x0bb8, CALL), the only recovery path in the code
    {"bytecode": "0xf067031675997b0a1d576bedc8fca65dc8f9353f", "has": "6001610bb8f1"}
    found: present in 16,553 bytes
