# Sent back by the final reader

The second refuter found an update path: calls the plasma does not recognise pass through slot 6 and slot 4 to slot 5, which is unset; the owner, a live plain account, can set slot 5 once with 0xcb78f233, and that code would then run on the plasma's own funds. By AGENTS.md (a live owner upgrade) the rating is LOW. Re-rate it LOW, with checks for slot 5 empty at the block, the 0xcb78f233 setter and its once-only guard, and the owner (code empty, its nonce); write the action (the owner installs a module that lets recipients exit without the re-checked signature, or users exit before the fork). Evidence-1: the example exit was sent by the signer itself, so do not present it as a recipient relying on another's signature; keep PQ-15 on the ground that startExit checks only that the caller is the recipient. Whether the payer can cancel a recipient's exit stays a question if you cannot settle it.

# The refuter's objections

- severity/justification: not 'no update path': the owner (live EOA) can set slot 5 once via 0xcb78f233, a module reached by the delegate chain 6->4->5 in the plasma's storage; rate LOW
- action: empty; should name the owner's slot-5 module as the fix and users exiting before the fork
- evidence-1: the example exit was by the signer itself (tx sender = recovered signer), so it does not show a recipient relying on another's signature

# Parts the refuter says do not hold

- justification: there is an update path: the plasma delegate-calls unknown selectors to slot 6, which delegate-calls to slot 4, which delegate-calls to slot 5; slot 5 is unset and the owner (a plain, live account) can set it once with 0xcb78f233, putting code of its choosing in the plasma's own storage, e.g. an exit that does not re-recover the signer
- severity: with a live owner able to install a module (an upgrade), the rule is LOW (a simple update fixes it), not HIGH
- action: empty; it should say the owner can set the slot-5 module (0xcb78f233) to a fix before the fork, and that users can exit before then
