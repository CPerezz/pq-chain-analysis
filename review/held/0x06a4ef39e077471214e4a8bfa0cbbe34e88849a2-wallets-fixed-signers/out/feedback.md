# Sent back by the final reader

The refuter read the setup transaction 0x1d3c...: it stored five owners (0x8c3e51d2, 0xb523c331, 0x2f44fe97, 0x0a3305eb, 0x9f355762) and a spend needs any two of them, so the wallet is 2-of-5, not 2-of-2, and its funds lock only once four of the five owners take real code. Correct the title, what-1, what-2, evidence-2, justification and action, with a check for each owner (owner flag or array read at the block, and its code) and the threshold.

# The refuter's objections

- what-1/title/evidence-2: the wallet has five stored owners (8c3e51d2, b523c331, 2f44fe97, 0a3305eb, 9f355762) and needs two of them, not 2 of 2
- what-2/justification/action: funds lock only once four of the five owners take real code; the card should say so and time the move by that

# Parts the refuter says do not hold

- what-1: initialisation tx 0x1d3c... set five owners (8c3e, b523, 2f44, 0a33, 9f35) and signerNum 2; all five read 1 in the owners mapping: a spend needs two of five owners, not 'both of its two fixed signers'
- what-2: the per-signer effect holds (replays), but with five owners and two needed, the wallet locks only once four of five owners take real code, not 'both signers'
- evidence-2: 19.33 ETH holds and the two seen signers have no code, but the wallet needs 2 of 5 owners, not 2 of 2
- title: 'locks once both of its two fixed signers take real code': it has five fixed owners and locks once four of them take real code
- justification: 'nothing breaks unless both signers move' is wrong: it needs four of five owners to move; 'nobody can replace them' holds (initialize once)
- action: 'before its second signer moves its account to real code' names the wrong trigger: funds lock once a fourth of five owners has real code
