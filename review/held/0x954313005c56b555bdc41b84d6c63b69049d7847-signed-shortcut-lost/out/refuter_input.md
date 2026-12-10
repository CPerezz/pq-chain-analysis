# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
triSDT holders whose accounts take real code lose permit

Contract: CurveTricryptoOptimizedWETH 0x954313005c56b555bdc41b84d6c63b69049d7847
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $345, whose funds not established (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x954313005c56b555bdc41b84d6c63b69049d7847#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The triSDT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply has not moved since block 26,000,000.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x954313005c56b555bdc41b84d6c63b69049d7847#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x954313005c56b555bdc41b84d6c63b69049d7847#code) sets the caller's own allowance without a signature.

# Sentences of What happens

- what-1: The triSDT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call.  (checks: permit-fn, approve-fn, recover, symbol)
- what-2: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.  (checks: recover, no-1271, no-1271-legacy)
- what-3: Its supply has not moved since block 26,000,000.  (checks: supply-early, supply)

# Other parts and their checks

- evidence-1: checks permit-body, recover, no-1271, no-1271-legacy
- evidence-2: checks approve-body, approve-fn
- justification: checks approve-fn, approve-body, recover
- action: checks approve-fn, approve-body, recover
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x954313005c56b555bdc41b84d6c63b69049d7847", "has": "1626ba7e", "absent": true}
    found: absent in 21,789 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x954313005c56b555bdc41b84d6c63b69049d7847", "has": "20c13b0b", "absent": true}
    found: absent in 21,789 bytes
- [ok] permit-fn: the code has the permit function
    {"selector": "0x954313005c56b555bdc41b84d6c63b69049d7847", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the code has a direct approve
    {"selector": "0x954313005c56b555bdc41b84d6c63b69049d7847", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] permit-body: permit is defined here
    {"source": "0x954313005c56b555bdc41b84d6c63b69049d7847", "file": "CurveTricryptoOptimizedWETH.vy", "line": 1540, "has": "permit"}
    found: CurveTricryptoOptimizedWETH.vy lines 1540-1540: def permit(
- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0x954313005c56b555bdc41b84d6c63b69049d7847", "file": "CurveTricryptoOptimizedWETH.vy", "line": 1580, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: CurveTricryptoOptimizedWETH.vy lines 1580-1580: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] approve-body: approve is a direct call of the holder
    {"source": "0x954313005c56b555bdc41b84d6c63b69049d7847", "file": "CurveTricryptoOptimizedWETH.vy", "line": 1478, "has": "approve"}
    found: CurveTricryptoOptimizedWETH.vy lines 1478-1478: def approve(_spender: address, _value: uint256) -> bool:
- [ok] supply: the token has a supply at this address: it is in use here
    {"call": "0x954313005c56b555bdc41b84d6c63b69049d7847", "fn": "totalSupply()(uint256)", "is": "64327432430276015352"}
    found: 64327432430276015352
- [ok] supply-early: the supply was the same at block 26,000,000
    {"call": "0x954313005c56b555bdc41b84d6c63b69049d7847", "fn": "totalSupply()(uint256)", "at": 26000000, "is": "64327432430276015352"}
    found: 64327432430276015352
- [ok] symbol: the token's symbol is triSDT
    {"call": "0x954313005c56b555bdc41b84d6c63b69049d7847", "fn": "symbol()(string)", "is": "triSDT"}
    found: triSDT
