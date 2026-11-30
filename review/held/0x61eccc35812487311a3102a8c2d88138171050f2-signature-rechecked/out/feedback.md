# Sent back by the final reader

Reader's answers from the logs (eth_getLogs over the contract's whole life, blocks 11,972,677 to 26,438,999): one Deposit, 0.1 ETH by 0xd4df27d68b53b52e8ebb40081b1d773325748d64 in block 11,972,692 (tx 0xb1a511fd35a20a103911044bfe6f236476d8166d9a6cf3e6e409d258855d3299); no Withdraw; no BlockClaimed ever. timestampOfPossibleExit(0xd4df27d6) = 1,614,959,363 (March 2021), before the block's timestamp 1,794,969,479: that lock has expired, so its producer can withdraw without signing. The contract is dormant but anyone can deposit and lock again, and while a lock runs a pool operator mines against the producer's signed commitment and claims later, which a producer moving to real code voids (a closed path only when nothing can reopen it; patterns.md). Write the PQ-15 finding, rated by AGENTS.md's table, stating the dormancy with checks: logs checks (topic, from 11972677, count 1 for Deposit, count 0 for BlockClaimed), the timestampOfPossibleExit call, the balance. If the code shows the producer can always take back a commitment before a claim, it is a notice instead: say why.

# The refuter's objections

(none)

# Parts the refuter says do not hold

(none)
