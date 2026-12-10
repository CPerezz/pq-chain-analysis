# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
sDola holders lose signed permits once their accounts take real code

Contract: sDola 0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71#code)

Why this severity: Permit takes only the holder's ECDSA signature; a holder can still approve directly, and none exists yet.

What happens: This sDola vault lets a holder grant an allowance by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. At the block it has no shares and holds nothing, but anyone can still deposit.

What the team can do: Holders: approve spenders with a direct approve call instead of a signed permit once your account takes real code.

Evidence:
- [permit](https://etherscan.io/address/0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71#code) requires the ECDSA-recovered address to equal the owner; approve sets the same allowance without a signature.

# Sentences of What happens

- what-1: This sDola vault lets a holder grant an allowance by an ECDSA-signed permit or by a direct approve call.  (checks: permit-line, approve-line)
- what-2: A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.  (checks: permit-line, no-1271)
- what-3: At the block it has no shares and holds nothing, but anyone can still deposit.  (checks: supply0, holds0, deposit-open, preview-1dola)

# Other parts and their checks

- evidence-1: checks permit-line, approve-line
- justification: checks permit-line, approve-line, supply0
- action: checks approve-line, permit-line
- whose (users): checks deposit-open, approve-line
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] supply0: no sDOLA shares exist at this address
    {"call": "0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71", "fn": "totalSupply()(uint256)", "args": [], "is": "0"}
    found: 0
- [ok] holds0: the vault has nothing staked in DolaSavings
    {"call": "0xe5f24791e273cb96a1f8e5b67bc2397f0ad9b8b4", "fn": "balanceOf(address)(uint256)", "args": ["0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71"], "is": "0"}
    found: 0
- [ok] deposit-open: deposit is public with no access gate; depositors receive the shares
    {"source": "0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71", "file": "lib/solmate/src/mixins/ERC4626.sol", "line": 46, "has": "function deposit(uint256 assets, address receiver) public virtual returns (uint256 shares) {"}
    found: lib/solmate/src/mixins/ERC4626.sol lines 46-46: function deposit(uint256 assets, address receiver) public virtual returns (uint256 shares) {
- [ok] preview-1dola: a first deposit of 1 DOLA mints 1e18 shares, meeting MIN_SHARES
    {"call": "0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71", "fn": "previewDeposit(uint256)(uint256)", "args": ["1000000000000000000"], "is": "1000000000000000000"}
    found: 1000000000000000000
- [ok] permit-line: permit accepts only the holder's ECDSA signature
    {"source": "0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71", "file": "lib/solmate/src/tokens/ERC20.sol", "line": 154, "has": "require(recoveredAddress != address(0) && recoveredAddress == owner, \"INVALID_SIGNER\");"}
    found: lib/solmate/src/tokens/ERC20.sol lines 154-154: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
- [ok] approve-line: a direct approve sets the same allowance without a signature
    {"source": "0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71", "file": "lib/solmate/src/tokens/ERC20.sol", "lines": [68, 69], "has": "allowance[msg.sender][spender] = amount;"}
    found: lib/solmate/src/tokens/ERC20.sol lines 68-69: function approve(address spender, uint256 amount) public virtual returns (bool) { allowance[msg.sender][spender] = amoun
- [ok] no-1271: the ERC-1271 selector is not in the code
    {"bytecode": "0x2142c7c052e3b4a92e7d9f47410d6a7e6ede8f71", "has": "1626ba7e", "absent": true}
    found: absent in 9,320 bytes
