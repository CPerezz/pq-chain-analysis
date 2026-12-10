# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Holders of a dormant sfrxETH vault lose permit if accounts take real code

Contract: sfrxETH 0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5#code)

Why this severity: Breaks only if a holder moves its account to real code; a direct approve still works.

What happens: This sfrxETH vault lets a holder approve a spender by ECDSA signature (permit) or by a direct approve call. It is dormant: no shares or assets, and its frxETH has no minter until that token's owner adds one. A holder whose account takes real code loses permit; an EIP-7702 delegation still signs.

What the team can do: Tell holders to use approve instead of permit before their accounts take real code; EIP-7702 delegations keep working.

Evidence:
- [permit](https://etherscan.io/address/0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5#code) sets an allowance only when the recovered signer is the owner; approve does it by direct call.
- [The vault](https://etherscan.io/address/0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5#readContract) has no shares and no assets, and has never synced rewards.
- [Its frxETH](https://etherscan.io/address/0x67218f66a84809201cfba5c8b46dbd3ab95a42da#readContract) has no supply or minter; its owner, a Safe with threshold 3, or its timelock can add one.

# Sentences of What happens

- what-1: This sfrxETH vault lets a holder approve a spender by ECDSA signature (permit) or by a direct approve call.  (checks: permit-line, approve)
- what-2: It is dormant: no shares or assets, and its frxETH has no minter until that token's owner adds one.  (checks: supply, assets, fxsupply, nominter, fx-owner, addminter-by-owner)
- what-3: A holder whose account takes real code loses permit; an EIP-7702 delegation still signs.  (checks: permit-line)

# Other parts and their checks

- evidence-1: checks permit-line, approve
- evidence-2: checks supply, assets, lastsync
- evidence-3: checks asset, fxsupply, nominter, fx-owner, safe-threshold, safe-nonce, timelock, addminter-by-owner, addminter-by-timelock, addminter-by-other
- justification: checks permit-line, approve
- action: checks permit-line, approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-line: permit accepts only the recovered owner's ECDSA signature
    {"source": "0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5", "file": "lib/solmate/src/tokens/ERC20.sol", "line": 154, "has": "require(recoveredAddress != address(0) && recoveredAddress == owner, \"INVALID_SIGNER\");"}
    found: lib/solmate/src/tokens/ERC20.sol lines 154-154: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
- [ok] approve: approve sets the allowance by a direct call
    {"source": "0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5", "file": "lib/solmate/src/tokens/ERC20.sol", "lines": [68, 69], "has": "allowance[msg.sender][spender] = amount;"}
    found: lib/solmate/src/tokens/ERC20.sol lines 68-69: function approve(address spender, uint256 amount) public virtual returns (bool) { allowance[msg.sender][spender] = amoun
- [ok] supply: no shares exist
    {"call": "0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] assets: the vault holds no frxETH
    {"call": "0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5", "fn": "totalAssets()(uint256)", "is": "0"}
    found: 0
- [ok] lastsync: rewards were never synced
    {"call": "0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5", "fn": "lastSync()(uint32)", "is": "0"}
    found: 0
- [ok] asset: the vault's asset is this frxETH
    {"call": "0xc0497c072d3015fd7d45893157bcdcc1bcfeb6b5", "fn": "asset()(address)", "is": "0x67218f66a84809201CfBa5c8b46dBd3aB95A42da"}
    found: 0x67218f66a84809201cfba5c8b46dbd3ab95a42da
- [ok] fxsupply: the asset has no supply
    {"call": "0x67218f66a84809201cfba5c8b46dbd3ab95a42da", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
- [ok] nominter: the asset has no minter
    {"call": "0x67218f66a84809201cfba5c8b46dbd3ab95a42da", "fn": "minters_array(uint256)(address)", "args": [0], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] fx-owner: the asset's owner
    {"call": "0x67218f66a84809201cfba5c8b46dbd3ab95a42da", "fn": "owner()(address)", "is": "0xB1748C79709f4Ba2Dd82834B8c82D4a505003f27"}
    found: 0xb1748c79709f4ba2dd82834b8c82d4a505003f27
- [ok] timelock: the asset's timelock
    {"call": "0x67218f66a84809201cfba5c8b46dbd3ab95a42da", "fn": "timelock_address()(address)", "is": "0x8412ebf45bAC1B340BbE8F318b928C466c4E39CA"}
    found: 0x8412ebf45bac1b340bbe8f318b928c466c4e39ca
- [ok] safe-threshold: the owner is a Safe with threshold 3
    {"call": "0xb1748c79709f4ba2dd82834b8c82d4a505003f27", "fn": "getThreshold()(uint256)", "is": "3"}
    found: 3
- [ok] safe-nonce: the owner Safe has executed 8,112 transactions
    {"call": "0xb1748c79709f4ba2dd82834b8c82d4a505003f27", "fn": "nonce()(uint256)", "is": "8112"}
    found: 8112
- [ok] addminter-by-owner: the owner can add a minter
    {"call": "0x67218f66a84809201cfba5c8b46dbd3ab95a42da", "data": "0x983b2d560000000000000000000000000000000000000000000000000000000000000001", "from": "0xB1748C79709f4Ba2Dd82834B8c82D4a505003f27", "is": "0x"}
    found: 0x
- [ok] addminter-by-timelock: the timelock can add a minter
    {"call": "0x67218f66a84809201cfba5c8b46dbd3ab95a42da", "data": "0x983b2d560000000000000000000000000000000000000000000000000000000000000001", "from": "0x8412ebf45bAC1B340BbE8F318b928C466c4E39CA", "is": "0x"}
    found: 0x
- [ok] addminter-by-other: anyone else is refused
    {"call": "0x67218f66a84809201cfba5c8b46dbd3ab95a42da", "data": "0x983b2d560000000000000000000000000000000000000000000000000000000000000001", "from": "0x0000000000000000000000000000000000000002", "reverts_with": "Not owner or timelock"}
    found: reverted (eth_call: {'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000154e)
