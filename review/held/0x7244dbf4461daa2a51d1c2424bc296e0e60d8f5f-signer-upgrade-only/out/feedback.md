# Sent back by the final reader

The refuter settles your question from the code: the multisig checks on chain, later, a commitment both owners signed, and nothing can cancel it; the owners can upgrade only with both signatures, including the node whose migration would void the commitment. Rewrite it as the PQ-15 finding (issue signature-rechecked), rated by AGENTS.md's table from the code (does a party that relied on the commitment lose, or are funds only locked?), with the lines that recover both owners and the absence of a cancel path as checks. Which owner is the Connext node, and so whose the 0.76 ETH is, stays a question on the card (a candidate).

# The refuter's objections

- settled from code: the user's way out is a commitment both owners signed, which this multisig checks later on chain, and the code has no cancel, so a node key that migrates voids it: PQ-15 (rechecked-later), not a notice
- update path: the owners can delegatecall-rewrite slot 0, but that needs both signatures, including the party that would void; whose (which owner is the node) stays off chain

# Parts the refuter says do not hold

(none)
