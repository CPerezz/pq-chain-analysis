# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
TriOGN holders whose accounts take real code lose permit

Contract: CurveTricryptoOptimizedWETH 0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; the direct call still works.

What happens: The TriOGN token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Its supply moved between two blocks, so it is in use.

What the team can do: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2#code) sets the caller's own allowance without a signature.

# Sentences of What happens

- what-1: The TriOGN token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call.  (checks: permit-fn, recover, approve-fn, name)
- what-2: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.  (checks: recover, no-1271, no-1271-legacy)
- what-3: Its supply moved between two blocks, so it is in use.  (checks: supply-old, supply)

# Other parts and their checks

- evidence-1: checks permit-body, recover, no-1271, no-1271-legacy
- evidence-2: checks approve-body, approve-fn
- justification: checks recover, approve-fn
- action: checks approve-fn, approve-body
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2", "has": "1626ba7e", "absent": true}
    found: absent in 21,789 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2", "has": "20c13b0b", "absent": true}
    found: absent in 21,789 bytes
- [ok] permit-fn: the code has the permit function
    {"selector": "0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-fn: the code has a direct approve
    {"selector": "0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] permit-body: permit is defined here
    {"source": "0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2", "file": "CurveTricryptoOptimizedWETH.vy", "line": 1540, "has": "permit"}
    found: CurveTricryptoOptimizedWETH.vy lines 1540-1540: def permit(
- [ok] recover: permit recovers the signer with ECDSA
    {"source": "0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2", "file": "CurveTricryptoOptimizedWETH.vy", "line": 1580, "has": "assert ecrecover(digest, _v, _r, _s) == _owner"}
    found: CurveTricryptoOptimizedWETH.vy lines 1580-1580: assert ecrecover(digest, _v, _r, _s) == _owner # dev: invalid signature
- [ok] approve-body: approve is a direct call of the holder
    {"source": "0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2", "file": "CurveTricryptoOptimizedWETH.vy", "line": 1478, "has": "approve"}
    found: CurveTricryptoOptimizedWETH.vy lines 1478-1478: def approve(_spender: address, _value: uint256) -> bool:
- [ok] name: the token's name is TriOGN
    {"call": "0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2", "fn": "name()(string)", "is": "TriOGN"}
    found: TriOGN
- [ok] supply-old: the supply at block 25,000,000
    {"call": "0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2", "fn": "totalSupply()(uint256)", "at": 25000000, "is": "361261869117359215834"}
    found: 361261869117359215834
- [ok] supply: the supply at the pinned block differs: the token is in use
    {"call": "0xb8ac7ce449ed72ff61de8043d67b507f9f523fa2", "fn": "totalSupply()(uint256)", "is": "295398606724536229660"}
    found: 295398606724536229660
