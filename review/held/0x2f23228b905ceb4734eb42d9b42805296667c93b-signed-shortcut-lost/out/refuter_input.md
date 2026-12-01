# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Coinchangex makers whose accounts take real code can no longer post orders

Contract: Coinchangex 0x2f23228b905ceb4734eb42d9b42805296667c93b
Found by: eip-8151-impact · Joining or registering needs the account's own signature; an account with real code can no longer join.
Holds in ETH and priced tokens: $31,305, users' funds
Activity: 6 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2f23228b905ceb4734eb42d9b42805296667c93b#code)

Why this severity: Breaks only if a trader moves its own account to real code; ETH leaves only by a 2,300-gas transfer.

What happens: Coinchangex fills an order only if its ECDSA signature recovers to the maker named in it, and has no on-chain way to post one. A maker whose account takes real code can post no order; an EIP-7702 delegation keeps working. Deposited ETH leaves only by a 2,300-gas transfer to the trader.

What the team can do: Tell traders to withdraw their ETH before moving to real code, unless the new code accepts a 2,300-gas transfer.

Evidence:
- [trade](https://etherscan.io/address/0x2f23228b905ceb4734eb42d9b42805296667c93b#code) requires ecrecover of the order hash to return the maker.
- [withdraw](https://etherscan.io/address/0x2f23228b905ceb4734eb42d9b42805296667c93b#code) pays ETH with transfer, a 2,300-gas stipend.

# Sentences of What happens

- what-1: Coinchangex fills an order only if its ECDSA signature recovers to the maker named in it, and has no on-chain way to post one.  (checks: trade)
- what-2: A maker whose account takes real code can post no order; an EIP-7702 delegation keeps working.  (checks: trade)
- what-3: Deposited ETH leaves only by a 2,300-gas transfer to the trader.  (checks: ethout)

# Other parts and their checks

- evidence-1: checks trade
- evidence-2: checks ethout
- justification: checks trade, ethout
- action: checks ethout
- whose (users): checks deposit, ethout
- pattern PQ-21, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] trade: an order fills only if its signature recovers to its maker
    {"source": "0x2f23228b905ceb4734eb42d9b42805296667c93b", "file": "Coinchangex.sol", "line": 325, "has": "(ecrecover(keccak256(\"\\x19Ethereum Signed Message:\\n32\", hash), v, r, s) == user) &&"}
    found: Coinchangex.sol lines 325-325: (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user) &&
- [ok] ethout: ETH is paid out with a 2,300-gas transfer
    {"source": "0x2f23228b905ceb4734eb42d9b42805296667c93b", "file": "Coinchangex.sol", "line": 231, "has": "msg.sender.transfer(amount);"}
    found: Coinchangex.sol lines 231-231: msg.sender.transfer(amount);
- [ok] deposit: the ETH held is traders' deposits
    {"source": "0x2f23228b905ceb4734eb42d9b42805296667c93b", "file": "Coinchangex.sol", "line": 218, "has": "tokens[0][msg.sender] = tokens[0][msg.sender].add(msg.value);"}
    found: Coinchangex.sol lines 218-218: tokens[0][msg.sender] = tokens[0][msg.sender].add(msg.value);
