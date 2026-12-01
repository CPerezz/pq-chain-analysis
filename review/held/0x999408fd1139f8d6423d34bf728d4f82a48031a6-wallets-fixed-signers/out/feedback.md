# Sent back by the final reader

The refuter found the owner is not fixed: the forward/batch path (callType 1) DELEGATECALLs owner-chosen code after the signature check, and that code can rewrite slot 1 (the owner). So the owner can rotate its key before migrating: rewrite the card under issue rotate-signer-before-migrating (PQ-17), with checks for the DELEGATECALL after the owner check and slot 1 as the owner; the action names rotating the key (or moving the funds) before the owner's account takes real code. The ETH still locks only if the owner migrates unprepared.

# The refuter's objections

- what-3: 'the owner is set once and cannot be changed' is false: a signed forward/batch with callType 1 DELEGATECALLs owner-chosen code that can rewrite slot 1, so the owner can rotate; the ETH still locks only if the owner migrates unprepared
- action: should also say the owner can rotate to a new key by a signed DELEGATE forward, not only move the ETH out

# Parts the refuter says do not hold

- what-3: The ETH does lock if the owner migrates unprepared, but 'the owner is set once and cannot be changed' is false. In forward, callType 1 runs DELEGATECALL(target, data) after the owner check (bytes from the callType==1 test through 0x5af4), and batch has the same DELEGATECALL (batch-deleg2). Signed code then runs in the account's own storage and can rewrite slot 1, which rotates the owner. init is closed, but it is not the only writer.
- action: It is incomplete: the owner can also rotate itself to a new key with a signed DELEGATE forward that rewrites slot 1, so moving the ETH out is not the only way to prepare.
