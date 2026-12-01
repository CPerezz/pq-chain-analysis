# Sent back by the final reader

Two points (copy the refuter's checks from refute.json in this DIR): (1) say buy() is dead for good: the world registry 0xc20a...c638 it needs has no code and nothing can change it; (2) check whether the draw callback also needs that registry: if it does, draws are closed with or without EIP-8151, and then the row is not affected (submit not-affected with the checks); if not, keep PQ-14 CRITICAL and say the game cannot take new bets. Submit until ACCEPTED.

# The refuter's objections

- what-2: must state that buy() is dead for good (world registry 0xc20a...c638 has no code and nothing sets it), so the game is dormant for reasons beyond the oracle and funds; only rooms already holding tickets could still be drawn
- path-closed: whether the draw callback also needs the dead world contract is unchecked; if it does, the draw path is closed independently of EIP-8151 and the card should say so

# Parts the refuter says do not hold

- what-2: draw does lack funds, but the card leaves out that buy() is dead for good: the world registry at slot 9 (0xc20a...c638) has no code, buy requires world.code.length, and no function sets slot 9 (functions: buy, destruct, draw, getRoomInfo, the two provable setters, renounce/transferOwnership). No new tickets can come; only rooms already holding tickets could be drawn
