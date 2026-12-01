# Sent back by the final reader

Both you and the refuter showed the old claim is wrong (slot 6 is a delegate target settable only while zero, not an upgrade). Settle the open points from the disassembly, not leave them: (1) does the exit function 0x50790907 require the recovered signer to be msg.sender, and whose signature does it recover (the plasma transaction's owner)? (2) what do the challenge functions recover, and from whom? (3) can the operator or anyone release funds without those signatures? Then file the row under the pattern that fits (own-signature-only-exit PQ-16 if a user's own signature gates only its own exit; signature-rechecked PQ-15 if a signature someone else relied on is checked later), or not-affected if no signed path moves value. For 0x968de1a8 (no block, no deposit, 1 ETH): say only whether any path, signed or not, can move that ETH; if none can, today, it is not affected by the change. Who the operator is may stay a question on the card.

# The refuter's objections

- same code family as 0xc71d3638 (decompiles differ only in finalizeExits); startExit/challenge signature semantics not settled from bytecode
- slot 6 is set (0x5cb34848), so the once-only delegate setter is closed; old 'upgrade' mechanism does not hold
- no plasma block and no deposit, so no exit can be proven; how the 1 ETH arrived and whether any path withdraws it is open (needs funding tx/logs); if none, the ETH is stuck regardless of EIP-8151
- blockStorage 0xbde98bce is owned by this contract and has no block counter set; operator unknown without setOperator logs

# Parts the refuter says do not hold

(none)
