# The card, as a reader sees it

[LOW] Breaks when another party migrates · candidate  (as of 2026-11-18)
Plasma exits fail when the signer of the exited transaction takes real code

Contract: unnamed 0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6
Found by: eip-8151-impact · Checks a signature again after others relied on it; if the signer moves its account to real code in between, whoever relied on it loses.
Holds in ETH and priced tokens: $1,917, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6#code)

Why this severity: A live owner can install a module once that changes exits; until then exits re-check another party's signature.

What happens: This plasma contract holds 1.06 ETH from 4 deposits; 14 blocks were submitted. To exit, a recipient re-submits the signed plasma transaction that paid it; the contract recovers that signer again. If the signer's account has real code, recovery returns nothing and the exit cannot start.

What the team can do: Before the fork, the owner installs a module with 0xcb78f233 that lets recipients exit without the re-checked signature; users exit first.

Evidence:
- [A startExit](https://etherscan.io/tx/0x6edc6a1ce21805b7865521d6caad4c89a95bbe7bcfe9c1584327f8d709d29476), sent by its own signer, shows the exit path recovers the transaction's signer.

# Sentences of What happens

- what-1: This plasma contract holds 1.06 ETH from 4 deposits; 14 blocks were submitted.  (checks: bal, deps, blocks)
- what-2: To exit, a recipient re-submits the signed plasma transaction that paid it; the contract recovers that signer again.  (checks: exitcaller, recstore)
- what-3: If the signer's account has real code, recovery returns nothing and the exit cannot start.  (checks: zerochk)

# Other parts and their checks

- evidence-1: checks tx
- justification: checks exitcaller, recstore, zerochk, slot5, setter5, guard5, chain6, chain4, ownercode, ownernonce
- action: checks setter5, guard5, slot5, ownercode, ownernonce
- whose (users): checks deps, bal
- pattern PQ-15, severity LOW, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] exitcaller: startExit requires the caller to be the recipient of the chosen output
    {"bytecode": "0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6", "has": "3373ffffffffffffffffffffffffffffffffffffffff16836000015173ffffffffffffffffffffffffffffffffffffffff1614151561"}
    found: present in 24,550 bytes
- [ok] recstore: the transaction parser stores the address recovered from the transaction's signature
    {"bytecode": "0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6", "has": "602060405103518b6080019073ffffffffffffffffffffffffffffffffffffffff16"}
    found: present in 24,550 bytes
- [ok] zerochk: a zero recovered address makes the parser return an empty transaction
    {"bytecode": "0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6", "has": "600073ffffffffffffffffffffffffffffffffffffffff168b6080015173ffffffffffffffffffffffffffffffffffffffff16141561"}
    found: present in 24,550 bytes
- [ok] bondsel: startExit
    {"selector": "0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6", "fn": "startExit(uint32,uint8,bytes,bytes)"}
    found: 0x50790907 present
- [ok] fallback: unknown selectors go to the fixed delegate in slot 6
    {"bytecode": "0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6", "has": "60066000905490610100"}
    found: present in 24,550 bytes
- [ok] slot7: the owner
    {"storage": "0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6", "slot": "0x7", "is": "0x0000000000000000000000000ee0d3f8558239fbf884d5e06bfd64c21874adc9"}
    found: 0x0000000000000000000000000ee0d3f8558239fbf884d5e06bfd64c21874adc9
- [ok] ownercode: the owner is a plain account
    {"code": "0x0ee0d3f8558239fbf884d5e06bfd64c21874adc9", "is": "empty"}
    found: empty, 0 bytes
- [ok] bsop: block submission looks up the recovered signer in the operator mapping
    {"bytecode": "0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7", "has": "600080600160008473ffffffffffffffffffffffffffffffffffffffff16"}
    found: present in 7,540 bytes
- [ok] bsprefix: block headers are signed as Ethereum signed messages
    {"bytecode": "0x5af7ce7a8065735fca87aa41b5dbc0945fb646d7", "has": "19457468657265756d205369676e6564204d6573736167653a0a"}
    found: present in 7,540 bytes
- [ok] setop: the owner sets operators
    {"selector": "0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6", "fn": "setOperator(address,uint256)"}
    found: 0x77754136 present
- [ok] blocks: 14 blocks submitted
    {"call": "0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6", "fn": "lastBlockNumber()(uint256)", "is": 14}
    found: 14
- [ok] deps: 4 deposits
    {"call": "0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6", "fn": "depositCounter()(uint256)", "is": 4}
    found: 4
- [ok] bal: ETH held
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6"], "is": "1062500000000000000"}
    found: 1062500000000000000
- [ok] tx: a startExit that recovered a signature succeeded
    {"tx": "0x6edc6a1ce21805b7865521d6caad4c89a95bbe7bcfe9c1584327f8d709d29476", "to": "0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6", "ok": true}
    found: block 6,530,847, to 0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6, succeeded
- [ok] slot5: the slot-5 module is not set at the block
    {"storage": "0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6", "slot": "0x5", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] setter5: the plasma dispatches 0xcb78f233, the slot-5 setter
    {"bytecode": "0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6", "has": "63cb78f233"}
    found: present in 24,550 bytes
- [ok] guard5: 0xcb78f233 requires the caller to be the owner in slot 7, a non-zero address, and compares slot 5 with zero (set once)
    {"bytecode": "0xc71d3638e2f14c115eb53163ae97ae76eae9d7f6", "has": "6000600760009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614151561354857600080fd5b600073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff161415151561358457600080fd5b600073ffffffffffffffffffffffffffffffffffffffff16600560"}
    found: present in 24,550 bytes
- [ok] chain6: the slot-6 delegate's fallback loads slot 4 to forward the call
    {"bytecode": "0xbde06754f9184f79227832d1621f57abed594a53", "has": "600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff169050604051"}
    found: present in 7,755 bytes
- [ok] chain4: the slot-4 delegate's fallback loads slot 5 to forward the call
    {"bytecode": "0x06b23cce779a797feab2a2adad6840649a137728", "has": "600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff169050604051"}
    found: present in 19,101 bytes
- [ok] ownernonce: the owner is a live account
    {"nonce": "0x0ee0d3f8558239fbf884d5e06bfd64c21874adc9", "is": 27}
    found: 27
