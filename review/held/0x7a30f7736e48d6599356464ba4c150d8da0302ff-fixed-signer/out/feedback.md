# Sent back by the final reader

PR #108's verifier: 0xdc9fbea2 (decompiled code line 326) lets a registered oracle confirm by direct call with no ecrecover, and an eth_call from the oracle with code set returned true, so a migrated oracle keeps confirming. By patterns.md 'Choosing between patterns' step 3, a holder that can still do the same act by a direct call is PQ-19 (signed-shortcut-lost, INFORMATIONAL): rewrite it as that (the relayed signed confirmation is what a migrated oracle loses), with a check for the direct confirm; or propose removal if nothing at all is lost. Submit until ACCEPTED.

# The refuter's objections

(none)

# Parts the refuter says do not hold

(none)
