# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
EthBridge holding 8,921 USDT stops paying in once its canister key takes code

Contract: EthBridge 0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $9,238, users' and the operator's (this address)
Activity: 15 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413#code)

Why this severity: Nothing breaks unless the canister migrates; the key is immutable, so the pool must move first.

What happens: Bridge-ins pay out pooled tokens only on a voucher signed with ECDSA by CANISTER, an ICP canister key fixed at deployment. If that account takes real code (an EIP-7702 delegation still works), bridge-ins stop and the pool locks; only fees and discount-token deposits have other exits.

What the team can do: Before 0x0cd939706e49d8efe297cafc365f1d4a6d9622ca takes real code, redeem vouchers and move the pool to a new bridge.

Evidence:
- [bridgeIn](https://etherscan.io/address/0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413#code) recovers the voucher's ECDSA signature and reverts unless it is CANISTER.
- [A real bridge-in](https://etherscan.io/tx/0x16c9a5d30f025f2393d565084d877efe89797ab5ab22a0c7ae8dd690d83fe72c) succeeded; CANISTER holds no code and has never sent a transaction.
- [The bridge](https://etherscan.io/address/0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413) holds 8,920.93 USDT, of which 2,359.87 USDT are fees.

# Sentences of What happens

- what-1: Bridge-ins pay out pooled tokens only on a voucher signed with ECDSA by CANISTER, an ICP canister key fixed at deployment.  (checks: canister, comment, rec, match, pay, cancall, tx1)
- what-2: If that account takes real code (an EIP-7702 delegation still works), bridge-ins stop and the pool locks; only fees and discount-token deposits have other exits.  (checks: rec, zero, match, feew, disc)

# Other parts and their checks

- evidence-1: checks rec, match, zero
- evidence-2: checks tx1, cancode, cannonce
- evidence-3: checks bal, fees
- justification: checks canister, match
- action: checks cancall, pay
- whose (mixed): checks bal, fees, out
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] canister: CANISTER is immutable
    {"source": "0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413", "file": "EthBridge.sol", "line": 1667, "has": "address immutable public CANISTER;"}
    found: EthBridge.sol lines 1667-1667: address immutable public CANISTER;
- [ok] comment: the key belongs to an ICP canister
    {"source": "0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413", "file": "EthBridge.sol", "line": 1674, "has": "@param canister Address of the icp canister"}
    found: EthBridge.sol lines 1674-1674: /// @param canister Address of the icp canister
- [ok] rec: the voucher signature is recovered with ECDSA
    {"source": "0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413", "file": "EthBridge.sol", "line": 1714, "has": "address signer = ECDSA.recover(messageHash, signature);"}
    found: EthBridge.sol lines 1714-1714: address signer = ECDSA.recover(messageHash, signature);
- [ok] match: the recovered address must be CANISTER
    {"source": "0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413", "file": "EthBridge.sol", "line": 1715, "has": "if (signer != CANISTER) revert AddressMismatch(CANISTER, signer);"}
    found: EthBridge.sol lines 1715-1715: if (signer != CANISTER) revert AddressMismatch(CANISTER, signer);
- [ok] zero: an empty recovery is an error, so the call reverts
    {"source": "0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413", "file": "EthBridge.sol", "lines": [1522, 1525], "has": "return (address(0), RecoverError.InvalidSignature, bytes32(0));"}
    found: EthBridge.sol lines 1522-1525: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] pay: bridgeIn pays the account from the pool
    {"source": "0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413", "file": "EthBridge.sol", "line": 1723, "has": "SafeERC20.safeTransfer(ERC20(token), account, amountToBridge);"}
    found: EthBridge.sol lines 1723-1723: SafeERC20.safeTransfer(ERC20(token), account, amountToBridge);
- [ok] out: bridgeOut pulls users' tokens into the pool
    {"source": "0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413", "file": "EthBridge.sol", "line": 1792, "has": "SafeERC20.safeTransferFrom(ERC20(token), _msgSender(), address(this), value);"}
    found: EthBridge.sol lines 1792-1792: SafeERC20.safeTransferFrom(ERC20(token), _msgSender(), address(this), value);
- [ok] feew: feeWithdraw moves only the booked fees
    {"source": "0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413", "file": "EthBridge.sol", "lines": [1763, 1768], "has": "SafeERC20.safeTransfer(ERC20(token), feeReceiver, balance);"}
    found: EthBridge.sol lines 1763-1768: function feeWithdraw(address token) public payable onlyRole(ADMIN_ROLE) { uint256 balance = bridgeBalance[token]; if (ba
- [ok] disc: withdrawDiscountToken returns only a caller's own discount-token deposit
    {"source": "0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413", "file": "EthBridge.sol", "line": 1739, "has": "SafeERC20.safeTransfer(ERC20(DISCOUNT_TOKEN), _msgSender(), value);"}
    found: EthBridge.sol lines 1739-1739: SafeERC20.safeTransfer(ERC20(DISCOUNT_TOKEN), _msgSender(), value);
- [ok] cancall: the canister key at the block
    {"call": "0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413", "fn": "CANISTER()(address)", "is": "0x0cd939706e49d8efe297cafc365f1d4a6d9622ca"}
    found: 0x0cd939706e49d8efe297cafc365f1d4a6d9622ca
- [ok] cancode: the canister's address holds no code
    {"code": "0x0cd939706e49d8efe297cafc365f1d4a6d9622ca", "is": "empty"}
    found: empty, 0 bytes
- [ok] cannonce: the canister's address has never sent a transaction
    {"nonce": "0x0cd939706e49d8efe297cafc365f1d4a6d9622ca", "is": 0}
    found: 0
- [ok] bal: the bridge holds 8,920.93 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413"], "is": "8920932517"}
    found: 8920932517
- [ok] fees: 2,359.87 USDT of it are booked fees; the rest is users' bridged tokens
    {"call": "0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413", "fn": "bridgeBalance(address)(uint256)", "args": ["0xdac17f958d2ee523a2206206994597c13d831ec7"], "is": "2359869557"}
    found: 2359869557
- [ok] tx1: a real bridge-in on this address succeeded
    {"tx": "0x16c9a5d30f025f2393d565084d877efe89797ab5ab22a0c7ae8dd690d83fe72c", "to": "0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413", "ok": true}
    found: block 26,416,566, to 0xd40ffe9bfcc977051029c01f0fd4c93f10ed6413, succeeded
