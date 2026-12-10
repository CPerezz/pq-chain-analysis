# Sent back by the final reader

Redo: the refuter showed the address is a standalone vault with open deposits, not an unused copy, so it gets a notice that states its zero supply; feedback.md says what to write.

# The refuter's objections

- Removal is wrong: an idle standalone vault with open, ungated deposits is not 'not in use' (not an implementation, not shown retired); per 'file everything we find' it keeps its own PQ-19 INFORMATIONAL card (permit ECDSA-only at ERC20.sol 154, approve at line 68), stating zero supply at the block.
- Keep the author's proposal to add a row for the live copy 0xb45ad160 as well; it does not replace this address's card.

# Parts the refuter says do not hold

- disproof: The reads hold (totalSupply 0, operator 0, lastKUpdate 0, holds nothing), but they do not make the address 'not in use' in AGENTS.md's sense: it is neither an implementation never used alone nor shown to be a retired copy. It is a standalone, non-upgradeable vault whose deposit and mint (ERC4626.sol lines 46-71, no gate; sDola overrides neither) are open to anyone, and previewDeposit(1 DOLA) gives 1e18 shares, exactly MIN_SHARES, so the first depositor gets holders and the permit path applies. The author concedes 'deposits stay open here'. The owner's rule (2026-12-07, 'file everything we find') files an address that holds nothing and that nothing called like any other, and filed cards keep tokens with zero supply and open mint (BullPair 0x0adbb603, Well 0x944b6828, LiquidityGaugeV6 0xbeb468be).
