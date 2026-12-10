# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Batch-call account logic accepts only its own key, not real code

Contract: unnamed 0x1c2b1d69eb70e72445a020b4c9f43c148bf12b0f
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x1c2b1d69eb70e72445a020b4c9f43c148bf12b0f#code)

Why this severity: Works as an EIP-7702 delegation; breaks only if the account takes this logic as real code.

What happens: This account runs batch-call logic through an EIP-7702 delegation and holds no ETH. A signed batch runs only if the signature recovers to the account itself; an unsigned batch needs a call from the account itself. As real code, its own signatures would stop counting; the delegation keeps working.

What the team can do: Keep the EIP-7702 delegation, or move to account logic with another key, before giving this account real code.

Evidence:
- The account's [code](https://etherscan.io/address/0x1c2b1d69eb70e72445a020b4c9f43c148bf12b0f#code) is an EIP-7702 delegation to unverified logic.
- The [logic's bytecode](https://etherscan.io/address/0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4#code) compares the recovered signer with the account's own address and reverts with "Invalid signature".

# Sentences of What happens

- what-1: This account runs batch-call logic through an EIP-7702 delegation and holds no ETH.  (checks: deleg, eth, sel-exec-sig, sel-exec)
- what-2: A signed batch runs only if the signature recovers to the account itself; an unsigned batch needs a call from the account itself.  (checks: self-sig, self-caller, msg-sig, msg-auth)
- what-3: As real code, its own signatures would stop counting; the delegation keeps working.  (checks: self-sig, no-1271, no-1271-legacy)

# Other parts and their checks

- evidence-1: checks deleg
- evidence-2: checks self-sig, msg-sig
- justification: checks deleg, self-sig, self-caller
- action: checks deleg, self-sig, no-1271, no-1271-legacy
- whose (users): checks deleg, self-sig
- pattern PQ-20, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] deleg: the account's code is an EIP-7702 delegation to 0x9831fd65
    {"code": "0x1c2b1d69eb70e72445a020b4c9f43c148bf12b0f", "is": "delegation", "target": "0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4"}
    found: delegation, 23 bytes, delegated to 0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4
- [ok] eth: the account holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1c2b1d69eb70e72445a020b4c9f43c148bf12b0f"], "is": "0"}
    found: 0
- [ok] nonce: the logic's batch nonce at this account is 4: batches have run here
    {"call": "0x1c2b1d69eb70e72445a020b4c9f43c148bf12b0f", "fn": "nonce()(uint256)", "is": "4"}
    found: 4
- [ok] sel-exec-sig: the logic has a signed batch execute
    {"selector": "0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4", "fn": "execute((address,uint256,bytes)[],bytes)"}
    found: 0x6171d1c9 present
- [ok] sel-exec: the logic has an unsigned batch execute
    {"selector": "0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4", "fn": "execute((address,uint256,bytes)[])"}
    found: 0x3f707e6b present
- [ok] self-sig: the recovered address is compared with ADDRESS, the account itself
    {"bytecode": "0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4", "has": "3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614"}
    found: present in 6,102 bytes
- [ok] self-caller: the unsigned path compares CALLER with ADDRESS, the account itself
    {"bytecode": "0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4", "has": "3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614"}
    found: present in 6,102 bytes
- [ok] msg-sig: the logic holds the revert text Invalid signature
    {"bytecode": "0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4", "has": "496e76616c6964207369676e6174757265"}
    found: present in 6,102 bytes
- [ok] msg-auth: the logic holds the revert text Invalid authority
    {"bytecode": "0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4", "has": "496e76616c696420617574686f72697479"}
    found: present in 6,102 bytes
- [ok] all-gas: the recovery STATICCALL forwards all remaining gas
    {"bytecode": "0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4", "has": "855afa"}
    found: present in 6,102 bytes
- [ok] no-1271: the logic holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4", "has": "1626ba7e", "absent": true}
    found: absent in 6,102 bytes
- [ok] no-1271-legacy: the logic holds no legacy isValidSignature selector
    {"bytecode": "0x9831fd655b6bc18ea19ca91c85da8e85cf5302e4", "has": "20c13b0b", "absent": true}
    found: absent in 6,102 bytes
