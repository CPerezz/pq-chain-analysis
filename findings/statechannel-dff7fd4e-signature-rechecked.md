---
id: statechannel-dff7fd4e-signature-rechecked
format: 2
title: Server loses player-signed losses if a player's key takes real code
status: candidate
severity: MEDIUM
justification: 'No update path, and only the operator''s own winnings are at stake: a player key moving to code
  voids its signed losses.'
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  name: StateChannel
  code: verified
  code_url: https://etherscan.io/address/0xdff7fd4e290b2a033e788ab21adccd3b3df31674#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 52
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
evidence_level: source
checks:
- id: recover
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  line: 620
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery goes to the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: srvsig
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  lines:
  - 1221
  - 1222
  has: return (addr == _signer);
  says: the server signature must recover to the session's stored server key
  for:
  - evidence-1
  - what
- id: plsig
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  lines:
  - 1209
  - 1210
  has: return playerPublicKeyToPlayerAddress[addr] == playerAddr;
  says: the player signature must recover to a key registered to the player
  for:
  - evidence-1
  - justification
  - what
- id: seq0
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  line: 1238
  has: require(bet == 0);
  says: a player close with seq 0 takes no signature and zero bet
  for:
  - what
- id: srvzero
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  line: 1314
  has: cannot close before player
  says: the server's seq 0 close needs no signature after the player closed
  for:
  - what
- id: timeout
  call: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  fn: getCounterCloseTimeout()(uint32)
  is: 604800
  says: the counter-close timeout is 7 days
  for:
  - what
- id: selfbatch
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  line: 961
  has: address to = address(this);
  says: the owner's batch only calls this contract itself
  for:
  - justification
- id: paymin
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  line: 1391
  has: uint128 payAmount = min(serverBalances[session.serverPublicKey], session.win - session.bet);
  says: a player's win is paid only up to the server's balance
  for:
  - whose
- id: withdraw
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  line: 1462
  has: serverBalances[serverPublicKey] -= amount;
  says: the server withdraws its balance at will
  for:
  - justification
  - whose
- id: pkey
  source: '0xdff7fd4e290b2a033e788ab21adccd3b3df31674'
  file: StateChannel.sol
  line: 1166
  has: playerPublicKeyToPlayerAddress[playerPublicKey] = msg.sender;
  says: player keys are only added
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dff7fd4e-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity/justification: MEDIUM, only the server operator''s own winnings are newly at stake (player-key
    migration voids the losses it holds); what-2/title: the server-key half is not a migration effect; the server
    can already drain the balance that pays a player''s win; whose: operator; the card should also state the contract
    is dormant (the card was edited after this answer)'
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'moved: Moved to signature-rechecked (PQ-15), MEDIUM: this payment channel settles a session from a balance
    both the player''s key and the server''s key signed, checked on chain at close; player keys can only be added.
    If a player''s key moves to real code, the losses it signed, which the server holds, stop counting and the session
    closes at the deposit: the operator''s own winnings, with no update path (MEDIUM). The author had rated it CRITICAL
    for both sides; the refuter showed the server-key side is no migration effect (a player''s win is paid only
    from the server''s balance, which the server can withdraw at will), and the card now says so, with whose = operator.
    Its call to describe the contract as dormant was declined: no check at the block backs it.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines confirm the server needs a player signature recovered by ecrecover to close with a signed seq>0, the player cannot void it without migrating, and a seq-0 close ends at the deposit. PQ-15 and MEDIUM (no update path, operator money only) follow the rules."
  claims: "7c5cd15c026a0a2c4dd03af2827464bd75ed2edaae7eae64a8efb162a150578d"
related: []
---

## What happens

This payment channel settles a session from a balance that both the player's key and the server's key signed off chain. If a player's key moves to real code, the losses it signed stop counting and the session closes at the deposit after a 7-day timeout; the server's winnings are lost.

## Evidence

- [playerClosesSession and serverClosesSession](https://etherscan.io/address/0xdff7fd4e290b2a033e788ab21adccd3b3df31674#code) recover both signatures on the balance with ECDSA and compare them with the session's stored keys.

## Reviewer notes

### Mechanism

Both close functions (lines 1229-1340) check the signed hash of (session, balance, seq) against the server key stored in the session (_verifySignature, line 1221-1222) and the player key registered to the player (_verifyPlayerSignature, line 1209-1210), via OpenZeppelin ECDSA, whose tryRecover calls ecrecover with all gas (line 620). A player may close with seq 0 and no signatures (line 1238), and the server may then close the same session with seq 0 and no signatures (line 1314-1315), or the player ends it after the counter-close timeout (line 1280; 604,800 seconds at the block). A player key that cannot sign any more therefore leaves the session at its deposit, and the losses the player signed, which the server holds, are lost to the operator. The server-key side is not a migration effect: a player's win is paid only up to the server's balance (line 1391), which the server can withdraw at any time (line 1462). Player keys are only ever added (line 1166). The owner's batch only calls this contract itself (line 961), and nothing replaces a session's keys.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for keys with code: the recovery compares the recovered address directly (lines 1209-1210, 1221-1222).
- Ruled out: a fixed gas amount: ecrecover is called as a builtin with all gas (line 620).

### Questions

- Which sessions are open at the block, and how much of the 0.02854 ETH it holds is server balance? That needs the session events.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
