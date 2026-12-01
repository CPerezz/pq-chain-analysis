# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Three-of-three fixed-owner wallet locks once one owner moves to real code

Contract: unnamed 0x01229270e0ccc1c1236771f47d870cd8119f0b13
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xa606c087d4d94b996be57c72c8d763a2957245a8bcce7629a771adf6da3eff42.sol)

Why this severity: Breaks only if an owner moves its account to real code; before that, the three owners can sign the funds out.

What happens: This wallet spends only on ECDSA signatures of all three of its owners, which no function can change; the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once one owner takes real code, its 1.81 USDT is locked.

What the team can do: Before any owner moves its account to real code, have all three owners sign a transfer of the USDT to a wallet whose owners can change.

Evidence:
- [The wallet's code](https://etherscan.io/address/0x01229270e0ccc1c1236771f47d870cd8119f0b13#code) recovers each signature with ecrecover and requires as many distinct stored owners as getRequired, which is three.
- [A signed spend](https://etherscan.io/tx/0x158d59f94d097ebf10d800e2013d52a68250b457ba9afaad71d780600751bad9) on this wallet succeeded.

# Sentences of What happens

- what-1: This wallet spends only on ECDSA signatures of all three of its owners, which no function can change; the caller never counts as an owner.  (checks: dispatch, spendsel, owners, req, reqc, ecrec, isown, distinct, sstore)
- what-2: An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once one owner takes real code, its 1.81 USDT is locked.  (checks: ecrec, isown, no1271a, no1271b, req, usdt)

# Other parts and their checks

- evidence-1: checks ecrec, isown, distinct, reqc, req
- evidence-2: checks payout
- justification: checks owners, req, reqc, ecrec, c0, c1, c2
- action: checks owners, req, usdt, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists eight functions; none sets owners
    {"bytecode": "0x01229270e0ccc1c1236771f47d870cd8119f0b13", "has": "60806040526004361061007e575f3560e01c8063c6a2a9f11161004d578063c6a2a9f11461017b578063cc79f97b146101a5578063d74f8edd146101cf578063f23a6e61146101f95761007f565b80631398a5f6146100c3578063150b7a02146100ed5780637c99df4a14610129578063a0e67e2b146101515761007f56"}
    found: present in 5,159 bytes
- [ok] spendsel: spend is in the dispatcher
    {"selector": "0x01229270e0ccc1c1236771f47d870cd8119f0b13", "fn": "spend(address,uint256,uint8[],bytes32[],bytes32[],bytes)"}
    found: 0x7c99df4a present
- [ok] reqc: the signature count must be at most the owner count (slot 1) and at least the required count (slot 2)
    {"bytecode": "0x01229270e0ccc1c1236771f47d870cd8119f0b13", "has": "60018054905085511115610530575f80fd5b6002548551101561053f575f80fd"}
    found: present in 5,159 bytes
- [ok] ecrec: each signature is recovered by the precompile with all remaining gas
    {"bytecode": "0x01229270e0ccc1c1236771f47d870cd8119f0b13", "has": "602081039080840390855afa158015"}
    found: present in 5,159 bytes
- [ok] isown: each recovered address must be flagged as an owner
    {"bytecode": "0x01229270e0ccc1c1236771f47d870cd8119f0b13", "has": "ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f9054906101000a900460ff166107db575f915050610883"}
    found: present in 5,159 bytes
- [ok] distinct: a recovered address equal to another one is rejected
    {"bytecode": "0x01229270e0ccc1c1236771f47d870cd8119f0b13", "has": "160361085657"}
    found: present in 5,159 bytes
- [ok] sstore: the spend increments the nonce in slot 3
    {"bytecode": "0x01229270e0ccc1c1236771f47d870cd8119f0b13", "has": "5b600160035461037891906110e8565b6003819055"}
    found: present in 5,159 bytes
- [ok] owners: the wallet has three owners
    {"call": "0x01229270e0ccc1c1236771f47d870cd8119f0b13", "fn": "getOwners()(address[])", "is": ["0xe85ebd1541c0e48ef5fee688ecd253ea9ed6ce95", "0xf7ea3791af4fbd6501babe051b3930241a866395", "0xdc6ccd020ce65caf5436bcd8c929eef1b48b4f5b"]}
    found: ('0xe85ebd1541c0e48ef5fee688ecd253ea9ed6ce95', '0xf7ea3791af4fbd6501babe051b3930241a866395', '0xdc6ccd020ce65caf5436bcd8c929eef1b48b4f5b')
- [ok] req: three owner signatures are needed
    {"call": "0x01229270e0ccc1c1236771f47d870cd8119f0b13", "fn": "getRequired()(uint256)", "is": 3}
    found: 3
- [ok] payout: a signed spend on this wallet succeeded
    {"tx": "0x158d59f94d097ebf10d800e2013d52a68250b457ba9afaad71d780600751bad9", "to": "0x01229270e0ccc1c1236771f47d870cd8119f0b13", "ok": true}
    found: block 17,260,314, to 0x01229270e0ccc1c1236771f47d870cd8119f0b13, succeeded
- [ok] usdt: the wallet holds 1.81 USDT
    {"call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x01229270e0ccc1c1236771f47d870cd8119f0b13"], "is": 1812213}
    found: 1812213
- [ok] no1271a: the code never asks an owner through ERC-1271
    {"bytecode": "0x01229270e0ccc1c1236771f47d870cd8119f0b13", "has": "1626ba7e", "absent": true}
    found: absent in 5,159 bytes
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"bytecode": "0x01229270e0ccc1c1236771f47d870cd8119f0b13", "has": "20c13b0b", "absent": true}
    found: absent in 5,159 bytes
- [ok] c0: owner 1 has no code
    {"code": "0xe85ebd1541c0e48ef5fee688ecd253ea9ed6ce95", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: owner 2 has no code
    {"code": "0xf7ea3791af4fbd6501babe051b3930241a866395", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: owner 3 has no code
    {"code": "0xdc6ccd020ce65caf5436bcd8c929eef1b48b4f5b", "is": "empty"}
    found: empty, 0 bytes
