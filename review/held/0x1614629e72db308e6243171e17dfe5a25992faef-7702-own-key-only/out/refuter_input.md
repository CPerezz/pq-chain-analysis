# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Account's funds lock if it takes this delegate logic as real code

Contract: unnamed 0x1614629e72db308e6243171e17dfe5a25992faef
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: decompiled (code/0xf87f3413e9d39f7b298e84d4fa9c43c69f4d7f2a7b2e15d3f8f3f5171b48dcfa.sol)

Why this severity: Breaks only if the holder takes this logic as real code; its EIP-7702 delegation keeps working.

What happens: This account runs its transfer logic through an EIP-7702 delegation, which keeps working. Its signed transfers run only when the signature recovers to the account itself; it answers no ERC-1271 request. Taken as real code, the signature stops verifying and the account cannot send: its funds lock.

What the team can do: Keep the EIP-7702 delegation, or move to account logic that accepts another key, before this account takes real code.

Evidence:
- The [delegate code](https://etherscan.io/address/0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861#code) recovers each signature and accepts it only when it returns the account's own address, reverting otherwise.
- The [account](https://etherscan.io/address/0x1614629e72db308e6243171e17dfe5a25992faef) delegates to it, has sent 46 transactions, and holds 0.000000099967 ETH.

# Sentences of What happens

- what-1: This account runs its transfer logic through an EIP-7702 delegation, which keeps working.  (checks: deleg, eip)
- what-2: Its signed transfers run only when the signature recovers to the account itself; it answers no ERC-1271 request.  (checks: selfcheck, selferr, no1271, no1271old)
- what-3: Taken as real code, the signature stops verifying and the account cannot send: its funds lock.  (checks: eip, eip3607)

# Other parts and their checks

- evidence-1: checks selfcheck, selferr, logic
- evidence-2: checks deleg, nonce, bal
- justification: checks eip, deleg
- action: checks eip, selfcheck, no1271
- whose (users): checks deleg, nonce
- pattern PQ-20, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] deleg: the account's code is an EIP-7702 delegation to the 4,147-byte transfer logic
    {"code": "0x1614629e72db308e6243171e17dfe5a25992faef", "is": "delegation", "target": "0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861"}
    found: delegation, 23 bytes, delegated to 0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861
- [ok] nonce: the account has sent 46 transactions: an EOA in use
    {"nonce": "0x1614629e72db308e6243171e17dfe5a25992faef", "is": 46}
    found: 46
- [ok] bal: the account holds 0.000000099967 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1614629e72db308e6243171e17dfe5a25992faef"], "is": "99967000000"}
    found: 99967000000
- [ok] logic: the delegate is 4,147 bytes of deployed, unverified code
    {"code": "0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861", "is": "contract", "bytes": 4147}
    found: contract, 4,147 bytes
- [ok] selfcheck: the recovered address is masked and compared with the address the code runs at
    {"bytecode": "0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861", "has": "0x6001600160a01b0381163014"}
    found: present in 4,147 bytes
- [ok] selferr: a failed own-address comparison reverts with custom error 0x05312688
    {"bytecode": "0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861", "has": "0x62a624d160e3"}
    found: present in 4,147 bytes
- [ok] no1271: the logic answers no final ERC-1271 request
    {"selector": "0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271old: the logic answers no legacy ERC-1271 request either
    {"selector": "0x2a88ba7a9ec433e7ee57c2d47b9ad8c518d15861", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] counter: the per-account counter the logic reads and bumps stands at 46
    {"call": "0x1614629e72db308e6243171e17dfe5a25992faef", "data": "0x9ba28d2f0000000000000000000000001614629e72db308e6243171e17dfe5a25992faef", "is": "0x000000000000000000000000000000000000000000000000000000000000002e"}
    found: 0x000000000000000000000000000000000000000000000000000000000000002e
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [skip] eip3607: an account with real code cannot send transactions
    {"ref": "https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md"}
    found: a written record, not re-run
