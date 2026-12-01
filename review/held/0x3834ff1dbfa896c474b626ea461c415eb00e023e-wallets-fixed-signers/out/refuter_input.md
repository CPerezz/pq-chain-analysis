# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
BitGo-style wallet locks only once all three fixed signers take real code

Contract: unnamed 0x3834ff1dbfa896c474b626ea461c415eb00e023e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: 1 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x22ff61ce8a4acf8fe140e8ddd628daa8a58c147f2ed388320182b79e2b8113ec.sol)

Why this severity: A signer with real code can still call; it locks only once all three signers have real code.

What happens: This wallet, last used in August 2026 and holding no ETH, pays out when one of three fixed signers calls and a different signer's ECDSA signature approves. A signer with real code can still call but not sign; a delegation keeps working. Funds lock once all three signers have real code.

What the team can do: Before the last signer gains real code, have two signers move the wallet's funds to a wallet whose signers can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x3834ff1dbfa896c474b626ea461c415eb00e023e#code) requires the caller to be a signer and recovers a second, different signer with ecrecover.
- [Its last payout](https://etherscan.io/tx/0xeab02ccc7351406bccef85c8f7ab135f87a8b072273fce6a2d51a290cb40e431) was sent by one signer with another signer's signature.

# Sentences of What happens

- what-1: This wallet, last used in August 2026 and holding no ETH, pays out when one of three fixed signers calls and a different signer's ECDSA signature approves.  (checks: lasttx, eth, dispatch, onlysigner, ecrecover, notself, s0, s1, s2, s3)
- what-2: A signer with real code can still call but not sign; a delegation keeps working. Funds lock once all three signers have real code.  (checks: onlysigner, notself, ecrecover, no1271, c0, c1, c2)

# Other parts and their checks

- evidence-1: checks onlysigner, ecrecover, notself
- evidence-2: checks lasttx, s0, s1
- justification: checks onlysigner, ecrecover, notself, dispatch, s0, s1, s2, s3
- action: checks s0, s1, s2, s3, c0, c1, c2, dispatch, lasttx
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists nine selectors, none of which sets a signer
    {"bytecode": "0x3834ff1dbfa896c474b626ea461c415eb00e023e", "has": "630dcd7a6c146101335780632079fb9a146101fa5780632da034091461026757806339125215146102ca5780637df73e27146103b7578063a0b7967b14610412578063a68a76cc1461043d578063abe3219c14610494578063fc0f392d146104c357"}
    found: present in 6,884 bytes
- [ok] onlysigner: sendMultiSig checks isSigner(caller) and reverts unless it is true
    {"bytecode": "0x3834ff1dbfa896c474b626ea461c415eb00e023e", "has": "60008061092133610ce2565b1515610995"}
    found: present in 6,884 bytes
- [ok] ecrecover: the co-signer is recovered through the ecrecover precompile
    {"bytecode": "0x3834ff1dbfa896c474b626ea461c415eb00e023e", "has": "60206040516020810390808403906000865af1"}
    found: present in 6,884 bytes
- [ok] notself: the recovered signer must differ from the caller
    {"bytecode": "0x3834ff1dbfa896c474b626ea461c415eb00e023e", "has": "3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16141561115c57"}
    found: present in 6,884 bytes
- [ok] no1271: the code never asks a signer through ERC-1271
    {"bytecode": "0x3834ff1dbfa896c474b626ea461c415eb00e023e", "has": "1626ba7e", "absent": true}
    found: absent in 6,884 bytes
- [ok] no1271legacy: nor through the legacy ERC-1271 selector
    {"bytecode": "0x3834ff1dbfa896c474b626ea461c415eb00e023e", "has": "20c13b0b", "absent": true}
    found: absent in 6,884 bytes
- [ok] s0: signer 1
    {"call": "0x3834ff1dbfa896c474b626ea461c415eb00e023e", "fn": "signers(uint256)(address)", "args": [0], "is": "0x8365c63000b5ed2a545d96e1a19e524315847ed7"}
    found: 0x8365c63000b5ed2a545d96e1a19e524315847ed7
- [ok] s1: signer 2
    {"call": "0x3834ff1dbfa896c474b626ea461c415eb00e023e", "fn": "signers(uint256)(address)", "args": [1], "is": "0x104464276b222a36e5f2834b5b12be3aee28438e"}
    found: 0x104464276b222a36e5f2834b5b12be3aee28438e
- [ok] s2: signer 3
    {"call": "0x3834ff1dbfa896c474b626ea461c415eb00e023e", "fn": "signers(uint256)(address)", "args": [2], "is": "0x75994abb849db112c69a5b90c1029352b718e4c2"}
    found: 0x75994abb849db112c69a5b90c1029352b718e4c2
- [ok] s3: there is no fourth signer
    {"call": "0x3834ff1dbfa896c474b626ea461c415eb00e023e", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': -32003, 'message': 'EVM error: InvalidFEOpcode'})
- [ok] c0: signer 1 has no code
    {"code": "0x8365c63000b5ed2a545d96e1a19e524315847ed7", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: signer 2 has no code
    {"code": "0x104464276b222a36e5f2834b5b12be3aee28438e", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 3 has no code
    {"code": "0x75994abb849db112c69a5b90c1029352b718e4c2", "is": "empty"}
    found: empty, 0 bytes
- [ok] safemode: safe mode is off
    {"call": "0x3834ff1dbfa896c474b626ea461c415eb00e023e", "fn": "safeMode()(bool)", "is": false}
    found: False
- [ok] lasttx: a sendMultiSig sent by signer 1 with signer 2's signature succeeded at block 25,864,023
    {"tx": "0xeab02ccc7351406bccef85c8f7ab135f87a8b072273fce6a2d51a290cb40e431", "to": "0x3834ff1dbfa896c474b626ea461c415eb00e023e", "ok": true}
    found: block 25,864,023, to 0x3834ff1dbfa896c474b626ea461c415eb00e023e, succeeded
- [ok] eth: the wallet holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x3834ff1dbfa896c474b626ea461c415eb00e023e"], "is": "0"}
    found: 0
