# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
USDT account's own signatures stop counting if it moves to real code

Contract: unnamed 0x010fad2e907d03a0bcec613614ab6b740621f83f
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $1, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xb8d88407e877f2573cd438874c4b4f8b7bc5486a#code)

Why this severity: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.

What happens: This account sends USDT through an EIP-7702 delegation, only on a signature that recovers to the account itself. The delegation keeps working; as real code, its key would recover nothing and it could not send, so its 0.51 USDT would be locked.

What the team can do: Keep the EIP-7702 delegation, or move the USDT out, before this account takes real code.

Evidence:
- [transfer and transferBatch](https://etherscan.io/address/0xb8d88407e877f2573cd438874c4b4f8b7bc5486a#code) move USDT only when ECDSA recovers the account's own address.
- The [account](https://etherscan.io/address/0x010fad2e907d03a0bcec613614ab6b740621f83f) delegates to this logic, has run 4 signed transfers and holds about 0.51 USDT.

# Sentences of What happens

- what-1: This account sends USDT through an EIP-7702 delegation, only on a signature that recovers to the account itself.  (checks: deleg, usdt, ecrec, cmp, sig1, sig2)
- what-2: The delegation keeps working; as real code, its key would recover nothing and it could not send, so its 0.51 USDT would be locked.  (checks: eip, eip3607, bal)

# Other parts and their checks

- evidence-1: checks ecrec, cmp, sig1, sig2
- evidence-2: checks deleg, slot0, noncevar, bal
- justification: checks deleg, cmp, eip
- action: checks deleg, cmp, eip, eip3607
- whose (users): checks deleg, bal
- pattern PQ-20, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] deleg: the account's code is an EIP-7702 delegation to GaslessUsdt
    {"code": "0x010fad2e907d03a0bcec613614ab6b740621f83f", "is": "delegation", "target": "0xb8d88407e877f2573cd438874c4b4f8b7bc5486a"}
    found: delegation, 23 bytes, delegated to 0xb8d88407e877f2573cd438874c4b4f8b7bc5486a
- [ok] usdt: the account's logic handles Tether USD only
    {"call": "0x010fad2e907d03a0bcec613614ab6b740621f83f", "fn": "USDT()(address)", "args": [], "is": "0xdAC17F958D2ee523a2206206994597C13D831ec7"}
    found: 0xdac17f958d2ee523a2206206994597c13d831ec7
- [ok] ecrec: the signature is recovered with ECDSA
    {"source": "0xb8d88407e877f2573cd438874c4b4f8b7bc5486a", "file": "src/GaslessUsdt.sol", "line": 198, "has": "address signer = ecrecover(digest, v, r, s);"}
    found: src/GaslessUsdt.sol lines 198-198: address signer = ecrecover(digest, v, r, s);
- [ok] cmp: the recovered address must be the account itself
    {"source": "0xb8d88407e877f2573cd438874c4b4f8b7bc5486a", "file": "src/GaslessUsdt.sol", "line": 131, "has": "if (_recover(digest, signature) != address(this)) revert BadSignature();"}
    found: src/GaslessUsdt.sol lines 131-131: if (_recover(digest, signature) != address(this)) revert BadSignature();
- [ok] sig1: transfer checks the signature before it moves USDT
    {"source": "0xb8d88407e877f2573cd438874c4b4f8b7bc5486a", "file": "src/GaslessUsdt.sol", "lines": [68, 79], "has": "_checkSig(structHash, signature);"}
    found: src/GaslessUsdt.sol lines 68-79: function transfer(TransferIntent calldata intent, bytes calldata signature) external { uint256 gasStart = gasleft(); _va
- [ok] sig2: transferBatch checks the signature before it moves USDT
    {"source": "0xb8d88407e877f2573cd438874c4b4f8b7bc5486a", "file": "src/GaslessUsdt.sol", "lines": [88, 106], "has": "_checkSig(structHash, signature);"}
    found: src/GaslessUsdt.sol lines 88-106: function transferBatch(BatchTransferIntent calldata intent, bytes calldata signature) external { uint256 gasStart = gasl
- [ok] gas: the ecrecover precompile (address 1) is called with all remaining gas
    {"bytecode": "0xb8d88407e877f2573cd438874c4b4f8b7bc5486a", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 3,695 bytes
- [ok] noncevar: the intent nonce is the logic's first storage variable (slot 0)
    {"source": "0xb8d88407e877f2573cd438874c4b4f8b7bc5486a", "file": "src/GaslessUsdt.sol", "line": 25, "has": "uint256 public nonce;"}
    found: src/GaslessUsdt.sol lines 25-25: uint256 public nonce;
- [ok] slot0: the account's intent nonce is 4: four signed transfers ran
    {"storage": "0x010fad2e907d03a0bcec613614ab6b740621f83f", "slot": "0x0", "is": "0x0000000000000000000000000000000000000000000000000000000000000004"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000004
- [ok] bal: the account holds about 0.51 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x010fad2e907d03a0bcec613614ab6b740621f83f"], "is": "508779"}
    found: 508779
- [skip] eip: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [skip] eip3607: an account with real code cannot send transactions
    {"ref": "https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md"}
    found: a written record, not re-run
