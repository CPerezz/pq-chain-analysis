# Sent back by the final reader

The refuter found the keys are not fixed: function 0x72494bd6, which the wallet can call on itself through a signed operation, rewrites accountKey and backupKey, so the remedy is to rotate the keys before migrating: rewrite it under issue rotate-signer-before-migrating with that pattern, citing the setter (selector and the self-call gate) as checks. Also what-1's 'anyone may relay' is false: only a stored allow-list or the two keys may call, and the signing key must differ from the caller. The lock point (both keys with real code) holds.

# The refuter's objections

- title/justification/action: keys are not fixed; selector 0x72494bd6, reached by a signed self-call, replaces accountKey and backupKey, so the fix is to rotate keys, not move funds
- what-1: 'anyone may relay' is false; only the slot-3 allow-list or the two keys may call, and the signing key must differ from the caller

# Parts the refuter says do not hold

- what-1: signature from account or backup key holds, but 'anyone may relay' is false: the gate admits only the slot-3 allow-list or the two keys (0xdead reverts '!key'); also the signer must differ from the caller
- title: 'both its fixed keys': selector 0x72494bd6, reachable through a signed self-call, rewrites accountKey and backupKey; the keys are replaceable
- justification: threshold holds (either key suffices, both coded locks), but it rests on fixed keys; a still-ECDSA key can sign a self-call that replaces both keys
- action: no new wallet is needed: before both keys migrate, one key signs a self-call to 0x72494bd6 setting new keys (or a migrating holder rotates first)
