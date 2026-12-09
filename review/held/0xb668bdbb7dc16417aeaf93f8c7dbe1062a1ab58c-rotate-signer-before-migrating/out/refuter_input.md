# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
XPSR deposit signer must be replaced before its key moves to real code

Contract: XPSRDeposit 0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c · deployed by XPSR-24: Deployer
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $3,284, users' funds
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c#code)

Why this severity: Withdrawals stop if the signer key's account takes real code; the owner can set a new signer.

What happens: XPSR's deposit contract repays depositors only with a withdrawal signed by one stored signer key. Deposits are closed, withdrawals open; it holds 1.82 ETH of deposits. If the signer's account takes real code, withdrawals fail until the owner sets a new signer; an EIP-7702 delegation still works.

What the team can do: Set a new signer with setSignerAddress before moving the current signer key's account to real code.

Evidence:
- [checkSigned](https://etherscan.io/address/0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c#code) requires the recovered address to equal the stored signer; setSignerAddress lets the owner replace it.

# Sentences of What happens

- what-1: XPSR's deposit contract repays depositors only with a withdrawal signed by one stored signer key.  (checks: recover, withdraw)
- what-2: Deposits are closed, withdrawals open; it holds 1.82 ETH of deposits.  (checks: deplive, wlive, balance, vault)
- what-3: If the signer's account takes real code, withdrawals fail until the owner sets a new signer; an EIP-7702 delegation still works.  (checks: recover, setter)

# Other parts and their checks

- evidence-1: checks recover, setter
- justification: checks recover, setter, owner, threshold, owners, safe-nonce, owner1-nonce
- action: checks setter, owner
- whose (users): checks vault, balance, credit
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"label": "deployed by XPSR-24: Deployer"}

# The author's checks, as run

- [ok] recover: the recovered address must equal the stored signer
    {"source": "0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c", "file": "XPSRDeposit.sol", "line": 66, "has": "signerAddress == ECDSA.recover(_messageHash, _signature)"}
    found: XPSRDeposit.sol lines 66-66: signerAddress == ECDSA.recover(_messageHash, _signature),
- [ok] withdraw: withdraw requires the signer's signature
    {"source": "0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c", "file": "XPSRDeposit.sol", "line": 155, "has": "checkSigned(msg.sender, _value, _nonce, _msgHash, _signature)"}
    found: XPSRDeposit.sol lines 155-155: checkSigned(msg.sender, _value, _nonce, _msgHash, _signature)
- [ok] credit: deposits are credited to each depositor
    {"source": "0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c", "file": "XPSRDeposit.sol", "line": 104, "has": "totalDeposit[msg.sender] = totalDeposit[msg.sender] + msg.value;"}
    found: XPSRDeposit.sol lines 104-104: totalDeposit[msg.sender] = totalDeposit[msg.sender] + msg.value;
- [ok] setter: the owner can replace the signer
    {"source": "0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c", "file": "XPSRDeposit.sol", "lines": [140, 145], "has": "function setSignerAddress(address _newSigner) external onlyOwner"}
    found: XPSRDeposit.sol lines 140-145: function setSignerAddress(address _newSigner) external onlyOwner { require(_newSigner != address(0), "Address is not val
- [ok] owner: the owner is a set, non-zero address
    {"call": "0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c", "fn": "owner()(address)", "is": "0xCC9B5D0FAC5c2B9bEd68341C79c23D34A8e72A9c"}
    found: 0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c
- [ok] deplive: deposits are closed
    {"call": "0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c", "fn": "isDepositLive()(bool)", "is": "false"}
    found: False
- [ok] wlive: withdrawals are open
    {"call": "0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c", "fn": "isWithdrawLive()(bool)", "is": "true"}
    found: True
- [ok] vault: nothing is booked to the operator's vault
    {"call": "0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c", "fn": "xpsrVault()(uint256)", "is": "0"}
    found: 0
- [ok] balance: the contract holds 1.82 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xb668bdbb7dc16417aeaf93f8c7dbe1062a1ab58c"], "is": "1820000000000000000"}
    found: 1820000000000000000
- [ok] threshold: the owner Safe needs 2 signatures
    {"call": "0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c", "fn": "getThreshold()(uint256)", "is": "2"}
    found: 2
- [ok] owners: the active key 0x2e0e...d395 is a Safe owner
    {"call": "0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c", "fn": "isOwner(address)(bool)", "args": ["0x2e0e10ea1ee4f224dba59a834085b13453b4d395"], "is": "true"}
    found: True
- [ok] safe-nonce: the Safe has executed 57 transactions
    {"call": "0xcc9b5d0fac5c2b9bed68341c79c23d34a8e72a9c", "fn": "nonce()(uint256)", "is": "57"}
    found: 57
- [ok] owner1-nonce: an owner key is active
    {"nonce": "0x2e0e10ea1ee4f224dba59a834085b13453b4d395", "min": 100}
    found: 109
