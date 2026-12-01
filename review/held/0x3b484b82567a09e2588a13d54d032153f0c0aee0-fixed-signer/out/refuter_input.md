# The author proposes: not-affected

The only signed path, claim, can no longer mint anything: total supply already equals the maximum supply, claim requires the new total to stay at or below it, and the contract has no function that lowers the supply. The claim path is closed for good whatever happens to the signer key; plain token transfers use no signature.

# The author's checks, as run

- [ok] supply: total supply at the block equals the maximum supply
    {"call": "0x3b484b82567a09e2588a13d54d032153f0c0aee0", "fn": "totalSupply()(uint256)", "is": "100000000000000000000000000000000"}
    found: 100000000000000000000000000000000
- [ok] max: the maximum supply constant
    {"call": "0x3b484b82567a09e2588a13d54d032153f0c0aee0", "fn": "MAX_SUPPLY()(uint256)", "is": "100000000000000000000000000000000"}
    found: 100000000000000000000000000000000
- [ok] cap: claim reverts when the new total would exceed the maximum supply
    {"source": "0x3b484b82567a09e2588a13d54d032153f0c0aee0", "file": "contracts/OpenDAO.sol", "lines": [41, 42], "has": "require(total <= MAX_SUPPLY, \"OpenDAO: Exceed max supply\");"}
    found: contracts/OpenDAO.sol lines 41-42: uint256 total = _totalSupply + amount; require(total <= MAX_SUPPLY, "OpenDAO: Exceed max supply");
- [ok] onlyfn: claim is the contract's only function of its own; it only adds to the supply
    {"source": "0x3b484b82567a09e2588a13d54d032153f0c0aee0", "file": "contracts/OpenDAO.sol", "lines": [38, 51], "has": "function claim(uint256 amountV, bytes32 r, bytes32 s) external {"}
    found: contracts/OpenDAO.sol lines 38-51: function claim(uint256 amountV, bytes32 r, bytes32 s) external { uint256 amount = uint248(amountV); uint8 v = uint8(amou
- [ok] burnint: the only code that lowers the supply is internal and OpenDAO does not call it
    {"source": "0x3b484b82567a09e2588a13d54d032153f0c0aee0", "file": "contracts/ERC20.sol", "line": 283, "has": "function _burn(address account, uint256 amount) internal virtual {"}
    found: contracts/ERC20.sol lines 283-283: function _burn(address account, uint256 amount) internal virtual {
