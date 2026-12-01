# Sent back by the final reader

The refuter's objection (copy its checks from refute.json in this DIR): the crate is really unopened and its query still pending, but Provable did answer at block 5,036,097 and that callback failed, so the crate has been unopened since February 2018; EIP-8151 stops only an answer sent again. Fix the title and evidence-2 to say so; also check why that callback failed (the same deployer's 0x8cd2bbc4 had an empty network name in slot 2): if no proof can ever pass here, resubmit as not-affected. Submit until ACCEPTED.

# The refuter's objections

- title/evidence-2: the crate is already unopened since Feb 2018: Provable answered at block 5,036,097 (0x2658...2d51, then registered) and that callback failed; the card should say so and say EIP-8151 stops only a re-sent answer

# Parts the refuter says do not hold

- evidence-2: 'queued a Provable query' is true but incomplete: Provable answered it at block 5,036,097 and the callback failed; the crate is unopened because that answer was rejected in 2018, not because of EIP-8151
- title: the fixed gas does not leave the crate unopened: the crate was left unopened in Feb 2018 when Provable's answer failed; EIP-8151 only stops any re-sent answer
