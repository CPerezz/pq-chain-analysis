# Sent back by the final reader

Keep PQ-19 (withdraw is a direct call with no signature, so the same act stays open), but: (1) ETH leaves only by a 2,300-gas send on both paths, so by AGENTS.md impact is funds-locked: a user whose new code cannot take a 2,300-gas transfer cannot get its ETH out; say so in What happens and make the action tell users to withdraw ETH before moving to code, or to make sure the new code accepts such a transfer (tokens are not affected by this); (2) say the idle wait is the admin's setting (240 blocks at the block, at most 1,000,000 by the code) with a check on the cap's source line. Resubmit until ACCEPTED.

# The refuter's objections

- impact: the only ETH exit without a signature is a 2,300-gas send (withdraw line 115; adminWithdraw line 133 also sends 2,300 and needs the signature), so per AGENTS.md impact is funds-locked, not liveness
- title/justification/action: 'withdraw stays' and 'call withdraw directly afterwards' hold for tokens only; the action should be to withdraw ETH before moving to real code
- pattern: PQ-19 needs nothing to lock once the user has real code; trade has no direct path and ETH may lock, so PQ-16 fits the ETH balance better
- what-3: 240 blocks is the value at the block; an admin can raise it to 1,000,000 (lines 72-74)

# Parts the refuter says do not hold

- title: 'withdraw stays' holds for tokens; for ETH both exits pay by a 2,300-gas send (line 115 withdraw, line 133 adminWithdraw), which a code account whose receive costs more than the stipend refuses, so its ETH stays locked
- justification: 'direct withdraw stays' is true for tokens only; the ETH exit is a 2,300-gas send on both paths
- pattern: impact is stated as liveness, but AGENTS.md: when the holder's only ETH exit is a 2,300-gas transfer and every other path needs its signature, impact is funds-locked; here withdraw (send) is the only exit without a signature and adminWithdraw needs it. PQ-19 also needs nothing to lock once the user has real code, and trade has no direct path at all; for the ETH balance the card is PQ-16 territory (recovered address = user named in the call, releasing the user's own funds)
- action: 'call withdraw directly after the inactivity period' does not get ETH to a code account whose receive needs more than 2,300 gas; the action should be to withdraw ETH before moving to real code
