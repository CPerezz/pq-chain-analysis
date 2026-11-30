# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Custody vault's three fixed signers: two losing real-code accounts locks unlocks

Contract: unnamed 0x635c7e2de558a04a33525a9489045a7245281db7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $3,609, whose funds not established (this address)
Activity: 1,233 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x1c3e9d6e5a7b00ae0729530d0198a5afb379ba7d871743db6015e49e76838a2c.sol)

Why this severity: Two of three fixed signers taking real code stops every unlock; a third key keeps working.

What happens: This vault completes an unlock request only with two different signatures from its three signer keys, which no function replaces. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. If two of three move, no unlock completes.

What the team can do: Keep two of the three signer keys without real code, or deploy a new vault and move custody before a second key migrates.

Evidence:
- [An unlock](https://etherscan.io/tx/0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a) passes under EIP-8151 and reverts when one of its signers has real code.
- [Bytecode](https://etherscan.io/address/0x635c7e2de558a04a33525a9489045a7245281db7#code): completion reverts with 'invalid sig1', 'invalid sig2' or 'duplicate sig'.

# Sentences of What happens

- what-1: This vault completes an unlock request only with two different signatures from its three signer keys, which no function replaces.  (checks: sig1, sig2, dup, s1, s2, s3)
- what-2: A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. If two of three move, no unlock completes.  (checks: replay-code, replay-deleg, replay-8151)

# Other parts and their checks

- evidence-1: checks tx, replay-8151, replay-code, replay-deleg
- evidence-2: checks sig1, sig2, dup
- justification: checks sig1, sig2, dup, s1, s2, s3, replay-code, replay-deleg
- action: checks s1, s2, s3, c1, c2, c3
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level executed

# The author's checks, as run

- [ok] sig1: the first signature must recover a listed signer ('invalid sig1')
    {"bytecode": "0x635c7e2de558a04a33525a9489045a7245281db7", "has": "696e76616c69642073696731"}
    found: present in 5,715 bytes
- [ok] sig2: the second signature must recover a listed signer ('invalid sig2')
    {"bytecode": "0x635c7e2de558a04a33525a9489045a7245281db7", "has": "696e76616c69642073696732"}
    found: present in 5,715 bytes
- [ok] dup: the two signers must differ ('duplicate sig')
    {"bytecode": "0x635c7e2de558a04a33525a9489045a7245281db7", "has": "6475706c696361746520736967"}
    found: present in 5,715 bytes
- [ok] s1: 0x7f669bfc… is a signer
    {"call": "0x635c7e2de558a04a33525a9489045a7245281db7", "fn": "signerSet(address)(bool)", "args": ["0x7f669bfc0e8e58d7725428974e5d96d1aee59969"], "is": true}
    found: True
- [ok] s2: 0xcf81afeb… is a signer
    {"call": "0x635c7e2de558a04a33525a9489045a7245281db7", "fn": "signerSet(address)(bool)", "args": ["0xcf81afebda49f2be906efe9fb79da324ec8bf713"], "is": true}
    found: True
- [ok] s3: 0x2bdb56ed… is a signer
    {"call": "0x635c7e2de558a04a33525a9489045a7245281db7", "fn": "signerSet(address)(bool)", "args": ["0x2bdb56ed15daa309036865f9972013ebe76c6c57"], "is": true}
    found: True
- [ok] c1: signer 1 has no code
    {"code": "0x7f669bfc0e8e58d7725428974e5d96d1aee59969", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 has no code
    {"code": "0xcf81afebda49f2be906efe9fb79da324ec8bf713", "is": "empty"}
    found: empty, 0 bytes
- [ok] c3: signer 3 has no code
    {"code": "0x2bdb56ed15daa309036865f9972013ebe76c6c57", "is": "empty"}
    found: empty, 0 bytes
- [ok] tx: the replayed unlock calls this vault directly and succeeded
    {"tx": "0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a", "to": "0x635c7e2de558a04a33525a9489045a7245281db7", "ok": true}
    found: block 26,380,299, to 0x635c7e2de558a04a33525a9489045a7245281db7, succeeded
- [ok] replay-8151: the unlock passes under EIP-8151 when nobody migrates
    {"replay": "0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
- [ok] replay-code: it reverts once signer 0xcf81afeb… has real code
    {"replay": "0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a", "run": "eip8151_signer_code", "ok": false}
    found: eip8151_signer_code: failed
- [ok] replay-deleg: it passes when that signer has only an EIP-7702 delegation
    {"replay": "0x295bb0957df885632fb9796c98ef28bc968f154bb3a6d6867674964713ec832a", "run": "eip8151_signer_delegated", "ok": true}
    found: eip8151_signer_delegated: succeeded
