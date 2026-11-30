# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
StakingManager holding 20,100 USDT locks once its fixed signer takes real code

Contract: StakingManager 0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $20,080, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b#code)

Why this severity: Nothing breaks unless the signer migrates; the signer is fixed, so payouts must finish first.

What happens: Withdrawals pay out this contract's tokens only with an ECDSA signature from signOwner_, a key set at deployment. If that key's account takes real code (an EIP-7702 delegation still works), withdrawals stop and the 20,100 USDT held lock.

What the team can do: Before 0xb76ccb35c7bf6526966c65ec248930d8efed0db2 takes real code, sign withdrawals for every balance owed.

Evidence:
- [withdraw](https://etherscan.io/address/0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b#code) recovers one ECDSA signature and requires signOwner_ before paying the caller.
- [The contract](https://etherscan.io/address/0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b) holds 20,100 USDT; its signer holds no code.

# Sentences of What happens

- what-1: Withdrawals pay out this contract's tokens only with an ECDSA signature from signOwner_, a key set at deployment.  (checks: ctor, rec, match, wd, pay, signer)
- what-2: If that key's account takes real code (an EIP-7702 delegation still works), withdrawals stop and the 20,100 USDT held lock.  (checks: rec, match, bal)

# Other parts and their checks

- evidence-1: checks wd, rec, match, pay
- evidence-2: checks bal, scode, signer
- justification: checks ctor, match
- action: checks signer, wd, pay
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] ctor: the signer is set in the constructor
    {"source": "0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b", "file": "StakingManager.sol", "lines": [102, 105], "has": "signOwner_ = _signOwner;"}
    found: StakingManager.sol lines 102-105: constructor(address _custodian, address _signOwner) { custodian_ = _custodian; signOwner_ = _signOwner; }
- [ok] wd: withdraw checks the signature before paying
    {"source": "0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b", "file": "StakingManager.sol", "line": 129, "has": "_verify(message, _signature);"}
    found: StakingManager.sol lines 129-129: _verify(message, _signature);
- [ok] pay: withdraw pays the caller from this contract's tokens
    {"source": "0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b", "file": "StakingManager.sol", "line": 133, "has": "_asset.safeTransfer(msg.sender, _amount);"}
    found: StakingManager.sol lines 133-133: _asset.safeTransfer(msg.sender, _amount);
- [ok] rec: the signature is recovered with ECDSA
    {"source": "0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b", "file": "StakingManager.sol", "line": 178, "has": "return ecrecover(_hash, v, r, s);"}
    found: StakingManager.sol lines 178-178: return ecrecover(_hash, v, r, s);
- [ok] match: the recovered address must be signOwner_
    {"source": "0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b", "file": "StakingManager.sol", "line": 156, "has": "require(messageSigner == signOwner_, \"ERR_VERIFICATION_FAILED\");"}
    found: StakingManager.sol lines 156-156: require(messageSigner == signOwner_, "ERR_VERIFICATION_FAILED");
- [ok] signer: the signer at the block
    {"call": "0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b", "fn": "signOwner_()(address)", "is": "0xb76ccb35c7bf6526966c65ec248930d8efed0db2"}
    found: 0xb76ccb35c7bf6526966c65ec248930d8efed0db2
- [ok] scode: the signer holds no code
    {"code": "0xb76ccb35c7bf6526966c65ec248930d8efed0db2", "is": "empty"}
    found: empty, 0 bytes
- [ok] bal: the contract holds 20,100 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0xa1c4d914ce176df69fa94bb6be8422e2582cfd0b"], "is": "20100000000"}
    found: 20100000000
