# Sent back by the final reader

PR #108's verifier: a player credits themselves without a signature: tx 0x87596303 shows the trusted router 0xb467 (msg.sender 0xfe4e...) calling prepareAttackContext(msg.sender), then core.recordVerifiedAttack(user). By patterns.md step 3, when the player can still earn the same credit by its own direct call (the trusted router, which a contract account can call), the card is PQ-19 (signed-shortcut-lost, INFORMATIONAL): the signed hookData path through other routers is what a migrated player loses. Check whether the router path gives the same credit to a contract caller; rewrite as PQ-19 with checks, or propose removal if nothing is lost. Submit until ACCEPTED.

# The refuter's objections

(none)

# Parts the refuter says do not hold

(none)
