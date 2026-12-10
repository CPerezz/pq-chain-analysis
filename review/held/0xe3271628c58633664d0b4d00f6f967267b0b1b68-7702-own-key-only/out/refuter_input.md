# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Account's delegated transfer logic accepts only its own key, not real code

Contract: unnamed 0xe3271628c58633664d0b4d00f6f967267b0b1b68
Found by: eip-8151-impact · An account's own logic accepts only its own key; once the account has real code, those signatures stop counting.
Holds in ETH and priced tokens: $4, users' funds (this address)
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0xf67b710f95eb8aa07a3180f0addd469fe6e6bde0#code)

Why this severity: Works while the account keeps its EIP-7702 delegation; with real code its own key stops counting here.

What happens: This account delegates to CTOCDelegate, whose executeTransfer sends tokens from the account when the account's own key signs the request. An EIP-7702 delegation keeps working. If the account takes real code, its key no longer counts here; it holds about 0.002 ETH.

What the team can do: Keep the EIP-7702 delegation, or move the account's funds out, before giving this account real code.

Evidence:
- [executeTransfer](https://etherscan.io/address/0xf67b710f95eb8aa07a3180f0addd469fe6e6bde0#code) recovers the signer and reverts unless it is the account itself.
- [The account](https://etherscan.io/address/0xe3271628c58633664d0b4d00f6f967267b0b1b68) holds an EIP-7702 delegation to that code.

# Sentences of What happens

- what-1: This account delegates to CTOCDelegate, whose executeTransfer sends tokens from the account when the account's own key signs the request.  (checks: deleg, recover, self, transfer)
- what-2: An EIP-7702 delegation keeps working. If the account takes real code, its key no longer counts here; it holds about 0.002 ETH.  (checks: deleg, self, eth)

# Other parts and their checks

- evidence-1: checks recover, self
- evidence-2: checks deleg
- justification: checks deleg, recover, self
- action: checks deleg, self
- whose (users): checks deleg, eth
- pattern PQ-20, severity INFORMATIONAL, impact funds-locked, evidence level source

# The author's checks, as run

- [ok] deleg: the account holds an EIP-7702 delegation to CTOCDelegate
    {"code": "0xe3271628c58633664d0b4d00f6f967267b0b1b68", "is": "delegation", "target": "0xf67b710f95eb8aa07a3180f0addd469fe6e6bde0"}
    found: delegation, 23 bytes, delegated to 0xf67b710f95eb8aa07a3180f0addd469fe6e6bde0
- [ok] recover: executeTransfer recovers the signer with ecrecover
    {"source": "0xf67b710f95eb8aa07a3180f0addd469fe6e6bde0", "file": "src/CTOCDelegate.sol", "line": 104, "has": "address signer = ecrecover(digest, v, r, s);"}
    found: src/CTOCDelegate.sol lines 104-104: address signer = ecrecover(digest, v, r, s);
- [ok] self: the recovered signer must be the account the code runs at
    {"source": "0xf67b710f95eb8aa07a3180f0addd469fe6e6bde0", "file": "src/CTOCDelegate.sol", "lines": [107, 108], "has": "signer != address(this)"}
    found: src/CTOCDelegate.sol lines 107-108: if (signer == address(0) || signer != address(this)) revert InvalidSignature();
- [ok] transfer: a valid signature moves tokens from the account
    {"source": "0xf67b710f95eb8aa07a3180f0addd469fe6e6bde0", "file": "src/CTOCDelegate.sol", "line": 115, "has": "IERC20Minimal(token).transfer(to, amount);"}
    found: src/CTOCDelegate.sol lines 115-115: IERC20Minimal(token).transfer(to, amount);
- [ok] eth: the account holds about 0.002 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe3271628c58633664d0b4d00f6f967267b0b1b68"], "is": "1995247921436198"}
    found: 1995247921436198
