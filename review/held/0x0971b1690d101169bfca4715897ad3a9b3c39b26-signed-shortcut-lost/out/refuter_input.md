# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
DAI market borrowers whose accounts take real code lose signed withdrawals

Contract: Market 0x0971b1690d101169bfca4715897ad3a9b3c39b26
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0971b1690d101169bfca4715897ad3a9b3c39b26#code)

Why this severity: A borrower loses only the signed way, and only by moving its account to real code; a direct withdraw still works.

What happens: This market holds borrowers' DAI collateral in escrows; a borrower withdraws by a direct call or lets another party act on its ECDSA signature. Borrowing is paused; governance can unpause it. A borrower whose account takes real code loses the signed path; an EIP-7702 delegation keeps working.

What the team can do: Tell borrowers that signed withdrawals stop once their account takes real code; a direct withdraw call keeps working.

Evidence:
- [withdrawOnBehalf](https://etherscan.io/address/0x0971b1690d101169bfca4715897ad3a9b3c39b26#code) recovers the signer with ECDSA and requires it to be the borrower; it never asks the borrower's account.
- [withdraw](https://etherscan.io/address/0x0971b1690d101169bfca4715897ad3a9b3c39b26#code) pays out the caller's own collateral without a signature.
- In [this transaction](https://etherscan.io/tx/0x8f250134003ba4934305f5d8fd131eb3709e4dda16dae24090617b9beca01fb2) a helper contract withdrew a borrower's collateral on its signature.

# Sentences of What happens

- what-1: This market holds borrowers' DAI collateral in escrows; a borrower withdraws by a direct call or lets another party act on its ECDSA signature.  (checks: collateral, escrow-of, recover-w, match-w, withdraw-body)
- what-2: Borrowing is paused; governance can unpause it.  (checks: paused, unpause, gov)
- what-3: A borrower whose account takes real code loses the signed path; an EIP-7702 delegation keeps working.  (checks: recover-w, match-w, no-1271, no-1271-legacy)

# Other parts and their checks

- evidence-1: checks recover-w, match-w, no-1271, no-1271-legacy
- evidence-2: checks withdraw-body
- evidence-3: checks tx-helper, log-helper
- justification: checks recover-w, match-w, withdraw-body
- action: checks recover-w, match-w, withdraw-body
- whose (users): checks escrow-of, escrow-balance, debt-total
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover-w: withdrawOnBehalf recovers the signer with ecrecover
    {"source": "0x0971b1690d101169bfca4715897ad3a9b3c39b26", "file": "src/Market.sol", "line": 512, "has": "address recoveredAddress = ecrecover("}
    found: src/Market.sol lines 512-512: address recoveredAddress = ecrecover(
- [ok] match-w: the recovered address must be the borrower before the withdrawal runs
    {"source": "0x0971b1690d101169bfca4715897ad3a9b3c39b26", "file": "src/Market.sol", "lines": [535, 536], "has": "recoveredAddress == from"}
    found: src/Market.sol lines 535-536: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); withdrawInternal(from, msg.sender
- [ok] withdraw-body: withdraw pays the caller's own collateral without a signature
    {"source": "0x0971b1690d101169bfca4715897ad3a9b3c39b26", "file": "src/Market.sol", "lines": [486, 488], "has": "withdrawInternal(msg.sender, msg.sender, amount);"}
    found: src/Market.sol lines 486-488: function withdraw(uint amount) public { withdrawInternal(msg.sender, msg.sender, amount); }
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x0971b1690d101169bfca4715897ad3a9b3c39b26", "has": "1626ba7e", "absent": true}
    found: absent in 13,108 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x0971b1690d101169bfca4715897ad3a9b3c39b26", "has": "20c13b0b", "absent": true}
    found: absent in 13,108 bytes
- [ok] collateral: the market's collateral is DAI
    {"call": "0x0971b1690d101169bfca4715897ad3a9b3c39b26", "fn": "collateral()(address)", "is": "0x6B175474E89094C44Da98b954EedeAC495271d0F"}
    found: 0x6b175474e89094c44da98b954eedeac495271d0f
- [ok] paused: borrowing is paused at the block
    {"call": "0x0971b1690d101169bfca4715897ad3a9b3c39b26", "fn": "borrowPaused()(bool)", "is": true}
    found: True
- [ok] unpause: only gov can unpause borrowing
    {"source": "0x0971b1690d101169bfca4715897ad3a9b3c39b26", "file": "src/Market.sol", "lines": [225, 231], "has": "require(msg.sender == gov, \"Only governance can unpause\");"}
    found: src/Market.sol lines 225-231: function pauseBorrows(bool _value) public { if(_value) { require(msg.sender == pauseGuardian || msg.sender == gov, "Only
- [ok] gov: gov is set to a live address
    {"call": "0x0971b1690d101169bfca4715897ad3a9b3c39b26", "fn": "gov()(address)", "is": "0x926dF14a23BE491164dCF93f4c468A50ef659D5B"}
    found: 0x926df14a23be491164dcf93f4c468a50ef659d5b
- [ok] gov-delay: gov is a timelock with a two-day delay
    {"call": "0x926df14a23be491164dcf93f4c468a50ef659d5b", "fn": "delay()(uint256)", "is": 172800}
    found: 172800
- [ok] escrow-of: a borrower has an escrow of its own
    {"call": "0x0971b1690d101169bfca4715897ad3a9b3c39b26", "fn": "escrows(address)(address)", "args": ["0xED9376094Ce37635827E0Cfddc23bFbb6D788469"], "is": "0x327626971791A4CdEe05A67D47b570D1eCCC13c1"}
    found: 0x327626971791a4cdee05a67d47b570d1eccc13c1
- [ok] escrow-balance: that borrower's escrow holds about 0.6 DAI of collateral
    {"call": "0x327626971791a4cdee05a67d47b570d1eccc13c1", "fn": "balance()(uint256)", "is": 600589515893181400}
    found: 600589515893181400
- [ok] debt-total: borrowers owe about 26.2 DOLA in this market
    {"call": "0x0971b1690d101169bfca4715897ad3a9b3c39b26", "fn": "totalDebt()(uint256)", "is": 26231693322637037541}
    found: 26231693322637037541
- [ok] tx-helper: a helper contract's transaction succeeded
    {"tx": "0x8f250134003ba4934305f5d8fd131eb3709e4dda16dae24090617b9beca01fb2", "to": "0x958979432a7c58fd3f30be8071bba79401bbae3e", "ok": true}
    found: block 18,870,100, to 0x958979432a7c58fd3f30be8071bba79401bbae3e, succeeded
- [ok] log-helper: the market paid a borrower's collateral to the helper contract in that block
    {"logs": "0x0971b1690d101169bfca4715897ad3a9b3c39b26", "topic": "0x9b1bfa7fa9ee420a16e124f794c35ac9f90472acc99140eb2f6447c714cad8eb", "from": 18870100, "to": 18870100, "has": "958979432a7c58fd3f30be8071bba79401bbae3e", "count": 1}
    found: 1 logs in blocks 18,870,100 to 18,870,100, the last in block 18,870,100
