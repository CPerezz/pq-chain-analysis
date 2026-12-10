# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
GHOBTCwstE holders whose accounts take real code lose permit

Contract: CurveTricryptoOptimizedWETH 0x8cd52ee292313c4d851e71a7064f096504ab3ee9
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $3,049, whose funds not established (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8cd52ee292313c4d851e71a7064f096504ab3ee9#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The GHOBTCwstE pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Its supply is the same at blocks 25,500,000 and 26,438,999.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x8cd52ee292313c4d851e71a7064f096504ab3ee9#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x8cd52ee292313c4d851e71a7064f096504ab3ee9#code) sets the caller's own allowance without a signature.

# Sentences of What happens

- what-1: The GHOBTCwstE pool token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call.  (checks: symbol, permit-fn, approve-fn, recover)
- what-2: A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.  (checks: recover, no-1271, no-1271-legacy)
- what-3: Its supply is the same at blocks 25,500,000 and 26,438,999.  (checks: supply-old, supply)

# Other parts and their checks

- evidence-1: checks permit-body, recover, no-1271, no-1271-legacy
- evidence-2: checks approve-fn, approve-body
- justification: checks approve-fn, recover
- action: checks approve-fn, approve-body, recover
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x8cd52ee292313c4d851e71a7064f096504ab3ee9", "has": "1626ba7e", "absent": true}
    found: absent in 21,789 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x8cd52ee292313c4d851e71a7064f096504ab3ee9", "has": "20c13b0b", "absent": true}
    found: absent in 21,789 bytes
- [ok] permit-fn: the code has the permit function
    {"selector": "0x8cd52ee292313c4d851e71a7064f096504ab3ee9", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the code has a direct approve
    {"selector": "0x8cd52ee292313c4d851e71a7064f096504ab3ee9", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] permit-body: permit is defined here
    {"source": "0x8cd52ee292313c4d851e71a7064f096504ab3ee9", "file": "CurveTricryptoOptimizedWETH.vy", "line": 1540, "has": "permit"}
    found: CurveTricryptoOptimizedWETH.vy lines 1540-1540: def permit(
- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0x8cd52ee292313c4d851e71a7064f096504ab3ee9", "file": "CurveTricryptoOptimizedWETH.vy", "line": 1580, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: CurveTricryptoOptimizedWETH.vy lines 1580-1580: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] approve-body: approve is a direct call of the holder
    {"source": "0x8cd52ee292313c4d851e71a7064f096504ab3ee9", "file": "CurveTricryptoOptimizedWETH.vy", "line": 1478, "has": "approve"}
    found: CurveTricryptoOptimizedWETH.vy lines 1478-1478: def approve(_spender: address, _value: uint256) -> bool:
- [ok] supply: the supply at the pinned block
    {"call": "0x8cd52ee292313c4d851e71a7064f096504ab3ee9", "fn": "totalSupply()(uint256)", "is": "1897463991779097039"}
    found: 1897463991779097039
- [ok] supply-old: the same supply at block 25,500,000
    {"call": "0x8cd52ee292313c4d851e71a7064f096504ab3ee9", "fn": "totalSupply()(uint256)", "at": 25500000, "is": "1897463991779097039"}
    found: 1897463991779097039
- [ok] symbol: the token's symbol is GHOBTCwstE
    {"call": "0x8cd52ee292313c4d851e71a7064f096504ab3ee9", "fn": "symbol()(string)", "is": "GHOBTCwstE"}
    found: GHOBTCwstE
