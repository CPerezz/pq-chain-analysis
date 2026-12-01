# The author proposes: not-affected

The only recovery in this code is the Oraclize proof check, made through one call that gives the precompile a fixed 3,000 gas. Under EIP-8151 that call fails for every proof whatever account the key belongs to, so the key comparison has no separate effect; the fixed-gas-recovery card on this address covers it.

# The author's checks, as run

- [ok] fixed-gas: the call to the signature-recovery precompile (address 1) gets a constant 3,000 gas
    {"bytecode": "0xca09b7f77739c9c7868d20f8e3c7965321549746", "has": "60208160808360006001610bb8f1"}
    found: present in 11,073 bytes
- [ok] one-recovery: the precompile is called with the fixed gas
    {"bytecode": "0xca09b7f77739c9c7868d20f8e3c7965321549746", "has": "6001610bb8f1"}
    found: present in 11,073 bytes
