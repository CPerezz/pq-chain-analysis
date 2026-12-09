# The card, as a reader sees it

[CRITICAL] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Betting game's draw fails at EIP-8151: its proof check has fixed 3,000 gas

Contract: unnamed 0x4220698be33a9738898f430018f28aeceecaa6ff
Found by: eip-8151-impact · Gives the signature check a fixed amount of gas; once the check costs more, every signature fails.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x4220698be33a9738898f430018f28aeceecaa6ff#code)

Why this severity: The 3,000 gas is a constant in code with no proxy slot or upgrade function, so no draw can complete again.

What happens: This betting game sets its winning number in Provable's callback, after a proof check with a fixed 3,000 gas per signature. Under EIP-8151 that check costs more, so every callback reverts and no draw completes. No bet is open, and Provable's known senders have sent nothing since January 2022.

What the team can do: (left empty)

Evidence:
- [Runtime code](https://etherscan.io/address/0x4220698be33a9738898f430018f28aeceecaa6ff#code) calls address 1 with a constant 3,000 gas (0x0bb8), the Provable proof-check idiom.
- [Runtime code](https://etherscan.io/address/0x4220698be33a9738898f430018f28aeceecaa6ff#code): the callback reverts when the random proof fails, before it sets the winning number.

# Sentences of What happens

- what-1: This betting game sets its winning number in Provable's callback, after a proof check with a fixed 3,000 gas per signature.  (checks: gas, cbsel, proofrevert, setwinner, oar)
- what-2: Under EIP-8151 that check costs more, so every callback reverts and no draw completes.  (checks: gas, proofrevert)
- what-3: No bet is open, and Provable's known senders have sent nothing since January 2022.  (checks: bets, pot, bal, n1a, n1b, n2a, n2b, n2c, resolver, unreg, s2unreg)

# Other parts and their checks

- evidence-1: checks gas
- evidence-2: checks proofrevert, setwinner
- justification: checks gas, proofrevert, noproxy, noupgrade
- pattern PQ-14, severity CRITICAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] gas: the runtime code calls address 1 with a constant 3,000 gas
    {"bytecode": "0x4220698be33a9738898f430018f28aeceecaa6ff", "has": "60208160808360006001610bb8f1"}
    found: present in 14,177 bytes
- [ok] cbsel: the proof-checked callback selector 0x38bbfa50 is in the dispatcher
    {"bytecode": "0x4220698be33a9738898f430018f28aeceecaa6ff", "has": "806338bbfa5014"}
    found: present in 14,177 bytes
- [ok] proofrevert: the callback reverts when the proof check returns false
    {"bytecode": "0x4220698be33a9738898f430018f28aeceecaa6ff", "has": "5b90506000151581151514156106205760006000fd"}
    found: present in 14,177 bytes
- [ok] setwinner: after the proof passes, the callback stores the winning number in slot 0x0a and calls distributePrizes
    {"bytecode": "0x4220698be33a9738898f430018f28aeceecaa6ff", "has": "5b0601600a819055506106ed61088d56"}
    found: present in 14,177 bytes
- [ok] noproxy: the EIP-1967 implementation slot is empty
    {"storage": "0x4220698be33a9738898f430018f28aeceecaa6ff", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] noupgrade: the code has no upgrade function
    {"selector": "0x4220698be33a9738898f430018f28aeceecaa6ff", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] oar: slot 0 holds the mainnet Provable resolver
    {"storage": "0x4220698be33a9738898f430018f28aeceecaa6ff", "slot": "0x0", "is": "0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed"}
    found: 0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
- [ok] bets: no bet is open at the block
    {"call": "0x4220698be33a9738898f430018f28aeceecaa6ff", "fn": "numberOfBets()(uint256)", "is": 0}
    found: 0
- [ok] pot: the pot is empty at the block
    {"call": "0x4220698be33a9738898f430018f28aeceecaa6ff", "fn": "totalBet()(uint256)", "is": 0}
    found: 0
- [ok] bal: the game holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x4220698be33a9738898f430018f28aeceecaa6ff"], "is": 0}
    found: 0
- [ok] resolver: the resolver names connector 0x3dbd...fcf6
    {"call": "0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed", "fn": "getAddress()(address)", "is": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6"}
    found: 0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6
- [ok] unreg: Provable's first known sender is not a registered callback sender
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] s2unreg: the second known sender is not registered either
    {"call": "0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6", "fn": "cbAddress()(address)", "from": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] n1a: the first sender's count at block 12,000,000
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "at": 12000000, "is": 584553}
    found: 584553
- [ok] n1b: unchanged at the block
    {"nonce": "0x26588a9301b0428d95e6fc3a5024fce8bec12d51", "is": 584553}
    found: 584553
- [ok] n2a: the second sender's count at block 13,000,000 (2021-08-10)
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "at": 13000000, "is": 63418}
    found: 63418
- [ok] n2b: its count at block 14,000,000 (2022-01-13)
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "at": 14000000, "is": 63426}
    found: 63426
- [ok] n2c: unchanged at the block: silent since January 2022
    {"nonce": "0x000042425e06b0b1e8e20a811c91d6864608324b", "is": 63426}
    found: 63426
