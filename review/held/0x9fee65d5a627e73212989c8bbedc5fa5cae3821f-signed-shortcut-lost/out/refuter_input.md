# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
BobrCRV holders whose accounts take real code lose permit

Contract: CurveTricryptoOptimizedWETH 0x9fee65d5a627e73212989c8bbedc5fa5cae3821f
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $1,680, whose funds not established (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9fee65d5a627e73212989c8bbedc5fa5cae3821f#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The BobrCRV token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. Its supply moved in the months before the block, so it is in use. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x9fee65d5a627e73212989c8bbedc5fa5cae3821f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x9fee65d5a627e73212989c8bbedc5fa5cae3821f#code) sets the caller's own allowance without a signature.

# Sentences of What happens

- what-1: The BobrCRV token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call.  (checks: permit-fn, approve-fn, symbol)
- what-2: Its supply moved in the months before the block, so it is in use.  (checks: supply-before, supply)
- what-3: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.  (checks: recover, no-1271, no-1271-legacy)

# Other parts and their checks

- evidence-1: checks permit-body, recover, no-1271, no-1271-legacy
- evidence-2: checks approve-fn, approve-body
- justification: checks approve-fn, recover
- action: checks approve-fn, approve-body, recover
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x9fee65d5a627e73212989c8bbedc5fa5cae3821f", "has": "1626ba7e", "absent": true}
    found: absent in 21,789 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x9fee65d5a627e73212989c8bbedc5fa5cae3821f", "has": "20c13b0b", "absent": true}
    found: absent in 21,789 bytes
- [ok] permit-fn: the code has the permit function
    {"selector": "0x9fee65d5a627e73212989c8bbedc5fa5cae3821f", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the code has a direct approve
    {"selector": "0x9fee65d5a627e73212989c8bbedc5fa5cae3821f", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] permit-body: permit is defined here
    {"source": "0x9fee65d5a627e73212989c8bbedc5fa5cae3821f", "file": "CurveTricryptoOptimizedWETH.vy", "line": 1540, "has": "permit"}
    found: CurveTricryptoOptimizedWETH.vy lines 1540-1540: def permit(
- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0x9fee65d5a627e73212989c8bbedc5fa5cae3821f", "file": "CurveTricryptoOptimizedWETH.vy", "line": 1580, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: CurveTricryptoOptimizedWETH.vy lines 1580-1580: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] approve-body: approve is a direct call of the holder
    {"source": "0x9fee65d5a627e73212989c8bbedc5fa5cae3821f", "file": "CurveTricryptoOptimizedWETH.vy", "line": 1478, "has": "approve"}
    found: CurveTricryptoOptimizedWETH.vy lines 1478-1478: def approve(_spender: address, _value: uint256) -> bool:
- [ok] supply: the supply at the pinned block
    {"call": "0x9fee65d5a627e73212989c8bbedc5fa5cae3821f", "fn": "totalSupply()(uint256)", "is": "445364733507638496274"}
    found: 445364733507638496274
- [ok] supply-before: the supply at block 26,000,000 was lower, so tokens were minted since
    {"call": "0x9fee65d5a627e73212989c8bbedc5fa5cae3821f", "fn": "totalSupply()(uint256)", "at": 26000000, "is": "295924556075053621963"}
    found: 295924556075053621963
- [ok] symbol: the token's symbol is BobrCRV
    {"call": "0x9fee65d5a627e73212989c8bbedc5fa5cae3821f", "fn": "symbol()(string)", "is": "BobrCRV"}
    found: BobrCRV
