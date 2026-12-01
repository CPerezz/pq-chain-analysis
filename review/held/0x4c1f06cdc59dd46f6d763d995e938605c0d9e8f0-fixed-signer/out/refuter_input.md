# The author proposes: not-affected

The only recovery in this code is the Oraclize proof check, made through one call that gives the precompile a fixed 3,000 gas. Under EIP-8151 that call fails for every proof whatever account the key belongs to, so the key comparison has no separate effect; the fixed-gas-recovery card on this address covers it.

# The author's checks, as run

- [ok] fixed-gas: the call to the signature-recovery precompile (address 1) gets a constant 3,000 gas
    {"bytecode": "0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0", "has": "60208160808360006001610bb8f19250"}
    found: present in 18,641 bytes
- [ok] proof-fail: the oracle callbacks emit 'Proof Verification Failed' when the proof check fails
    {"bytecode": "0x4c1f06cdc59dd46f6d763d995e938605c0d9e8f0", "has": "50726f6f6620566572696669636174696f6e204661696c6564"}
    found: present in 18,641 bytes
