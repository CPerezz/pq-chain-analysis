# Sent back by the final reader

The PR #42 verifier found, and the reader confirmed in the bytes, that when CALLER equals the stored key the implementation jumps (JUMPI to 0x0617, a JUMPDEST) straight into the execution loop, past the ECDSA recovery (STATICCALL near 0xb5c) and the nonce SSTORE at 0x616: the key executes directly with no signature. So the key loses only the relayed, signed path when its account takes real code, and nothing locks: rewrite the card as PQ-19 (issue signed-shortcut-lost), INFORMATIONAL, impact liveness, with checks for the CALLER branch and its target (bytecode has), and correct the mechanism and ruled_out that said the branch skips only the deadline. Action: relayed or gasless use stops for a key with code; the key keeps executing directly.

# The refuter's objections

(none)

# Parts the refuter says do not hold

(none)
