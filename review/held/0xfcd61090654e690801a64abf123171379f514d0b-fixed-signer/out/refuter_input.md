# The author proposes: not-affected

The Ledger key is checked only through the proof's one call to the precompile, which has a fixed 3,000 gas and fails for every signature once EIP-8151 is live, whatever account the key belongs to. The fixed-gas-recovery card on this address covers the whole proof path.

# The author's checks, as run

- [ok] gas: PUSH1 1, PUSH2 3000, CALL: the precompile gets a fixed 3,000 gas
    {"bytecode": "0xfcd61090654e690801a64abf123171379f514d0b", "has": "6001610bb8f1"}
    found: present in 15,096 bytes
- [ok] key: the Ledger key of Provable's random-number proof is a constant in the code
    {"bytecode": "0xfcd61090654e690801a64abf123171379f514d0b", "has": "7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8"}
    found: present in 15,096 bytes
