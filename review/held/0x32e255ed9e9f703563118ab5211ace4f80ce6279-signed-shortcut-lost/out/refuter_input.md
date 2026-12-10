# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
RAI-named token with no supply: permit stops for accounts with real code

Contract: Coin 0x32e255ed9e9f703563118ab5211ace4f80ce6279
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x32e255ed9e9f703563118ab5211ace4f80ce6279#code)

Why this severity: A holder loses only the signed way, and only by moving its account to real code; approve still works.

What happens: This token, named Rai Reflex Index (RAI), has no supply at this block: nobody holds any. A holder can approve a spender with an ECDSA-signed permit or with a direct approve call. An account that takes real code can no longer use permit; an EIP-7702 delegation keeps working.

What the team can do: Tell any future holders that permit stops once their account takes real code; a direct approve call keeps working.

Evidence:
- [permit](https://etherscan.io/address/0x32e255ed9e9f703563118ab5211ace4f80ce6279#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x32e255ed9e9f703563118ab5211ace4f80ce6279#code) sets the caller's own allowance without a signature.
- [totalSupply](https://etherscan.io/address/0x32e255ed9e9f703563118ab5211ace4f80ce6279#readContract) is zero at this block.

# Sentences of What happens

- what-1: This token, named Rai Reflex Index (RAI), has no supply at this block: nobody holds any.  (checks: supply, name, symbol)
- what-2: A holder can approve a spender with an ECDSA-signed permit or with a direct approve call.  (checks: permit-fn, recover, approve-fn, approve-body)
- what-3: An account that takes real code can no longer use permit; an EIP-7702 delegation keeps working.  (checks: recover, no-1271, no-1271-legacy)

# Other parts and their checks

- evidence-1: checks permit-body, recover, no-1271, no-1271-legacy
- evidence-2: checks approve-body
- evidence-3: checks supply
- justification: checks recover, approve-body
- action: checks recover, approve-body, supply
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] supply: the token has no supply at this block
    {"call": "0x32e255ed9e9f703563118ab5211ace4f80ce6279", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] name: the token's name on chain is Rai Reflex Index
    {"call": "0x32e255ed9e9f703563118ab5211ace4f80ce6279", "fn": "name()(string)", "is": "Rai Reflex Index"}
    found: Rai Reflex Index
- [ok] symbol: the token's symbol on chain is RAI
    {"call": "0x32e255ed9e9f703563118ab5211ace4f80ce6279", "fn": "symbol()(string)", "is": "RAI"}
    found: RAI
- [ok] permit-fn: the code has the DAI-style permit function
    {"selector": "0x32e255ed9e9f703563118ab5211ace4f80ce6279", "fn": "permit(address,address,uint256,uint256,bool,uint8,bytes32,bytes32)"}
    found: 0x8fcbaf0c present
- [ok] approve-fn: the code has a direct approve
    {"selector": "0x32e255ed9e9f703563118ab5211ace4f80ce6279", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] no-1271: the code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x32e255ed9e9f703563118ab5211ace4f80ce6279", "has": "1626ba7e", "absent": true}
    found: absent in 4,731 bytes
- [ok] no-1271-legacy: the code holds no legacy isValidSignature selector
    {"bytecode": "0x32e255ed9e9f703563118ab5211ace4f80ce6279", "has": "20c13b0b", "absent": true}
    found: absent in 4,731 bytes
- [ok] permit-body: permit is defined here
    {"source": "0x32e255ed9e9f703563118ab5211ace4f80ce6279", "file": "Coin.sol", "line": 138, "has": "function permit("}
    found: Coin.sol lines 138-138: function permit(
- [ok] recover: permit requires the address recovered with ECDSA to equal the holder
    {"source": "0x32e255ed9e9f703563118ab5211ace4f80ce6279", "file": "Coin.sol", "line": 162, "has": "require(holder == ecrecover(digest, v, r, s), \"Coin/invalid-permit\");"}
    found: Coin.sol lines 162-162: require(holder == ecrecover(digest, v, r, s), "Coin/invalid-permit");
- [ok] approve-body: approve sets the caller's own allowance without a signature
    {"source": "0x32e255ed9e9f703563118ab5211ace4f80ce6279", "file": "Coin.sol", "lines": [120, 121], "has": "allowance[msg.sender][usr] = amount;"}
    found: Coin.sol lines 120-121: function approve(address usr, uint256 amount) external returns (bool) { allowance[msg.sender][usr] = amount;
