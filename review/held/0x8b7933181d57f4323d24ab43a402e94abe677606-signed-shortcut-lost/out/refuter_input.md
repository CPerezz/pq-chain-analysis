# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
namko token holders whose accounts take real code lose permit

Contract: __Token__ 0x8b7933181d57f4323d24ab43a402e94abe677606
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' and the operator's (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x8b7933181d57f4323d24ab43a402e94abe677606#code)

Why this severity: A holder loses permit only after moving its account to real code, and it can still call approve.

What happens: The namko (nam) token lets a holder set an allowance by a direct approve call or by an ECDSA-signed permit, which is open today. A holder whose account takes real code can no longer use permit and keeps approve; an EIP-7702 delegation keeps permit working.

What the team can do: Tell holders whose accounts will take real code to approve spenders with a direct approve call instead of permit.

Evidence:
- [permit](https://etherscan.io/address/0x8b7933181d57f4323d24ab43a402e94abe677606#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0x8b7933181d57f4323d24ab43a402e94abe677606#code) sets the caller's allowance for a spender with no signature.

# Sentences of What happens

- what-1: The namko (nam) token lets a holder set an allowance by a direct approve call or by an ECDSA-signed permit, which is open today.  (checks: approve, recover, live, name, symbol)
- what-2: A holder whose account takes real code can no longer use permit and keeps approve; an EIP-7702 delegation keeps permit working.  (checks: recover, ecrec, no1271, approve)

# Other parts and their checks

- evidence-1: checks recover, no1271
- evidence-2: checks approve
- justification: checks recover, approve
- action: checks approve, recover
- whose (mixed): checks supply, ownerbal
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: permit recovers the signer with ECDSA and reverts with ERC2612InvalidSigner unless it equals the owner argument
    {"source": "0x8b7933181d57f4323d24ab43a402e94abe677606", "file": "__Token__.sol", "lines": [1368, 1371], "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: __Token__.sol lines 1368-1371: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
- [ok] ecrec: the recovery calls the ecrecover builtin
    {"source": "0x8b7933181d57f4323d24ab43a402e94abe677606", "file": "__Token__.sol", "line": 841, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: __Token__.sol lines 841-841: address signer = ecrecover(hash, v, r, s);
- [ok] approve: approve sets the allowance of msg.sender for a spender without a signature
    {"source": "0x8b7933181d57f4323d24ab43a402e94abe677606", "file": "__Token__.sol", "lines": [1161, 1165], "has": "_approve(owner, spender, amount);"}
    found: __Token__.sol lines 1161-1165: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner = _msgSender();
- [ok] approve-int: _approve writes the allowance with no list or context check
    {"source": "0x8b7933181d57f4323d24ab43a402e94abe677606", "file": "__Token__.sol", "lines": [1295, 1301], "has": "_allowances[owner][spender] = amount;"}
    found: __Token__.sol lines 1295-1301: function _approve(address owner, address spender, uint256 amount) internal virtual { require(owner != address(0), "ERC20
- [ok] no1271: the runtime code holds no ERC-1271 isValidSignature selector
    {"selector": "0x8b7933181d57f4323d24ab43a402e94abe677606", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-upgrade: the code has no upgradeTo function
    {"selector": "0x8b7933181d57f4323d24ab43a402e94abe677606", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] no-proxy: the EIP-1967 implementation slot is empty
    {"storage": "0x8b7933181d57f4323d24ab43a402e94abe677606", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] live: a permit with a wrong signature reverts at the signer comparison (ERC2612InvalidSigner), so the path is live
    {"call": "0x8b7933181d57f4323d24ab43a402e94abe677606", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()", "args": ["0x3a0ef5bc012a6c7e30698367aa2f57a49ef44d12", "0x0000000000000000000000000000000000000001", 1, 99999999999, 27, "0x0000000000000000000000000000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000000000000000000000000000001"], "reverts_with": "0x4b800e46000000000000000000000000525e2a33938b5cd3fb2e8e08b69186d89cc71fbb0000000000000000000000003a0ef5bc012a6c7e30698367aa2f57a49ef44d12"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x4b800e46000000000000000000000000525e2a33938b5cd3fb2e8e08b69186d89cc71fbb0000000000000000000000)
- [ok] nonce0: the contract owner has never used permit: its permit nonce is 0
    {"call": "0x8b7933181d57f4323d24ab43a402e94abe677606", "fn": "nonces(address)(uint256)", "args": ["0x3a0ef5bc012a6c7e30698367aa2f57a49ef44d12"], "is": 0}
    found: 0
- [ok] supply: the total supply is 1000000000000000 raw units
    {"call": "0x8b7933181d57f4323d24ab43a402e94abe677606", "fn": "totalSupply()(uint256)", "is": 1000000000000000}
    found: 1000000000000000
- [ok] ownerbal: the contract owner holds 999896277037145 raw units; other addresses hold the rest
    {"call": "0x8b7933181d57f4323d24ab43a402e94abe677606", "fn": "balanceOf(address)(uint256)", "args": ["0x3a0ef5bc012a6c7e30698367aa2f57a49ef44d12"], "is": 999896277037145}
    found: 999896277037145
- [ok] owner: owner() is 0x3a0e...4d12
    {"call": "0x8b7933181d57f4323d24ab43a402e94abe677606", "fn": "owner()(address)", "is": "0x3a0ef5bc012a6c7e30698367aa2f57a49ef44d12"}
    found: 0x3a0ef5bc012a6c7e30698367aa2f57a49ef44d12
- [ok] owner-code: the owner account has no code
    {"code": "0x3a0ef5bc012a6c7e30698367aa2f57a49ef44d12", "is": "empty"}
    found: empty, 0 bytes
- [ok] dec: the token has 6 decimals
    {"call": "0x8b7933181d57f4323d24ab43a402e94abe677606", "fn": "decimals()(uint8)", "is": 6}
    found: 6
- [ok] name: the token's name is namko
    {"call": "0x8b7933181d57f4323d24ab43a402e94abe677606", "fn": "name()(string)", "is": "namko"}
    found: namko
- [ok] symbol: the token's symbol is nam
    {"call": "0x8b7933181d57f4323d24ab43a402e94abe677606", "fn": "symbol()(string)", "is": "nam"}
    found: nam
