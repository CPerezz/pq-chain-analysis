# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Rescue account logic stops accepting its own key once run as real code

Contract: testclaim 0x5773303a580ebb18179aae36dc36d29d4604469c
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $0, users' funds
Activity: 36 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x5773303a580ebb18179aae36dc36d29d4604469c#code)

Why this severity: Breaks only if an account runs this logic as real code; an EIP-7702 delegation keeps working.

What happens: This EIP-7702 account logic lets a relay sweep a compromised account's tokens to a safe wallet on the account's own signature. Its ERC-1271 check accepts only signatures that recover to the account itself, so an account running it as real code gets none accepted.

What the team can do: Tell users to finish rescues and keep their EIP-7702 delegation before their accounts take real code.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x5773303a580ebb18179aae36dc36d29d4604469c#code) answers valid only when the signature recovers to the account the code runs at.
- [The relay](https://etherscan.io/address/0x5773303a580ebb18179aae36dc36d29d4604469c#code) serves only accounts whose code is an EIP-7702 delegation to this contract, which still recover.
- [A real rescue](https://etherscan.io/tx/0xf5c32d99558327c68a61ac84315a917383e1524bcf3ea3d393c4bec957e58e50) through this relay succeeded on the account's own signature.

# Sentences of What happens

- what-1: This EIP-7702 account logic lets a relay sweep a compromised account's tokens to a safe wallet on the account's own signature.  (checks: recover-rescue, execute-self)
- what-2: Its ERC-1271 check accepts only signatures that recover to the account itself, so an account running it as real code gets none accepted.  (checks: isvalid)

# Other parts and their checks

- evidence-1: checks isvalid
- evidence-2: checks delegation, delegation-revert
- evidence-3: checks rescue-tx
- justification: checks isvalid, delegation
- action: checks delegation, isvalid
- whose (users): checks recover-rescue, execute-self
- pattern PQ-20, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] isvalid: isValidSignature accepts only a signature that recovers to the account the code runs at
    {"source": "0x5773303a580ebb18179aae36dc36d29d4604469c", "file": "src/testclaim.sol", "lines": [300, 304], "has": "if (_recover(hash, signature) == address(this)) return 0x1626ba7e;"}
    found: src/testclaim.sol lines 300-304: function isValidSignature(bytes32 hash, bytes calldata signature) external view returns (bytes4) { if (address(this) == 
- [ok] delegation: the relay requires the account's code to be an EIP-7702 delegation to this contract
    {"source": "0x5773303a580ebb18179aae36dc36d29d4604469c", "file": "src/testclaim.sol", "line": 771, "has": "valid := and(eq(first3, 0xef0100), eq(codeAddr, self))"}
    found: src/testclaim.sol lines 771-771: valid := and(eq(first3, 0xef0100), eq(codeAddr, self))
- [ok] delegation-revert: an account without that delegation is refused
    {"source": "0x5773303a580ebb18179aae36dc36d29d4604469c", "file": "src/testclaim.sol", "line": 776, "has": "if (!valid) revert NotDelegatedTotestclaim();"}
    found: src/testclaim.sol lines 776-776: if (!valid) revert NotDelegatedTotestclaim();
- [ok] recover-rescue: rescue proceeds only when the signature recovers to the account named in the call
    {"source": "0x5773303a580ebb18179aae36dc36d29d4604469c", "file": "src/testclaim.sol", "line": 721, "has": "if (_recover(_digest(account, structHash), signature) != account) revert InvalidSignature();"}
    found: src/testclaim.sol lines 721-721: if (_recover(_digest(account, structHash), signature) != account) revert InvalidSignature();
- [ok] execute-self: the account's sweep runs only when this contract calls it
    {"source": "0x5773303a580ebb18179aae36dc36d29d4604469c", "file": "src/testclaim.sol", "line": 571, "has": "if (msg.sender != _SELF) revert Unauthorized();"}
    found: src/testclaim.sol lines 571-571: if (msg.sender != _SELF) revert Unauthorized();
- [ok] rescue-tx: a real rescue call to this contract succeeded
    {"tx": "0xf5c32d99558327c68a61ac84315a917383e1524bcf3ea3d393c4bec957e58e50", "to": "0x5773303a580ebb18179aae36dc36d29d4604469c", "ok": true}
    found: block 26,365,025, to 0x5773303a580ebb18179aae36dc36d29d4604469c, succeeded
- [ok] not-paused: the relay is not paused at the block
    {"call": "0x5773303a580ebb18179aae36dc36d29d4604469c", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] owner: the owner at the block
    {"call": "0x5773303a580ebb18179aae36dc36d29d4604469c", "fn": "owner()(address)", "is": "0xb5136a6956bb5da7bce4465c194d5b60e8c8e110"}
    found: 0xb5136a6956bb5da7bce4465c194d5b60e8c8e110
- [ok] owner-live: the owner has sent transactions
    {"nonce": "0xb5136a6956bb5da7bce4465c194d5b60e8c8e110", "min": 1}
    found: 94
