# Sent back by the final reader

Second refuter round: (1) 4178bf52 moves no money: each operator sends its own call and checks one signature, the second call only marks the stored record done, and the delegate's only outside call is skipped while slot 0xf is zero. Say what the signed act does and gates, and drop 'payout' from the title, what-1 and the justification; if nothing of value depends on it, the row is not affected. (2) evidence-2's link must point to the delegate 0xa2a849 it describes. (3) A notice needs an action: say what an operator does before migrating; who sets the pending implementation stays a question if you cannot read it. Resubmit until ACCEPTED.

# The refuter's objections

- title/what-1/justification: 4178bf52 pays nothing; each operator's call records its own signed submission (one signature per call) and the second marks it done (0x4aad); the library's external call is skipped while slot 0xf is zero
- evidence-2: the link points to the implementation 0xfdfc25, not the delegate 0xa2a849 it describes
- action: left empty; a notice must say what to do first (who can set the pending implementation is unestablished)

# Parts the refuter says do not hold

- what-1: each 4178bf52 call delegatecalls the library once, which recovers one 65-byte signature (a2a849 0x579) and checks isOperator; each operator sends its own call (seen txs from 0x4319 and 0xed3e), and a second record for the same key is marked done at fd 0x4aad (SSTORE + LOG3). Nothing is paid: the library's only external call is skipped while slot 0xf is zero, and 0x4837/0x489e write a record and log with no CALL
- evidence-2: the text describes the delegate 0xa2a849 but the link points to the implementation 0xfdfc25, which has the ERC-1271 routine; and 'pays out' has no check
- title: 'payout check': 4178bf52 records signed submissions and emits logs; no transfer on this path
- justification: same 'payout' claim; the ECDSA-only and ERC-1271 split holds
- action: left empty; a notice must say what to do first. upgradeToAndCall needs pending slot 0x19 set; who sets it was not traced
