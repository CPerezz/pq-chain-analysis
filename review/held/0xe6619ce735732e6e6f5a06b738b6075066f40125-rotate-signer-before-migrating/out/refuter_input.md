# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Token launcher stops creating tokens if its signer moves to real code

Contract: ParlayCoreSimple 0xe6619ce735732e6e6f5a06b738b6075066f40125
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $2, the operator's own
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0xe6619ce735732e6e6f5a06b738b6075066f40125#code)

Why this severity: Breaks only if the signer's account takes real code; the owner can install a new signer key first.

What happens: This token launcher creates a token only when the request carries an ECDSA signature from one stored signer key. If that signer's account moves to real code, new launches fail until the owner sets a new key; an EIP-7702 delegation keeps working.

What the team can do: Replace the signer with setSigner before the signer's account moves to real code.

Evidence:
- The [deployed code](https://etherscan.io/address/0xe6619ce735732e6e6f5a06b738b6075066f40125#code) recovers the signer with ecrecover and reverts "invalid signature" unless it equals the stored signer.
- A [launch in July 2024](https://etherscan.io/tx/0xa7242f7a307806bfda4b22850c831a08355158596c0aae6330a25d8583d90351) succeeded with a request signed by the same stored signer key.
- Only the [owner](https://etherscan.io/address/0x4000e0ecb37a3917b93f82cea2dcf0052da480ed), an account that has sent transactions, can call setSigner to replace the key.

# Sentences of What happens

- what-1: This token launcher creates a token only when the request carries an ECDSA signature from one stored signer key.  (checks: ecrecover, compare, revert-text, signer)
- what-2: If that signer's account moves to real code, new launches fail until the owner sets a new key; an EIP-7702 delegation keeps working.  (checks: compare, ecrecover, set-store, set-owner, owner)

# Other parts and their checks

- evidence-1: checks ecrecover, compare, revert-text
- evidence-2: checks launch-tx, signer-then, signer
- evidence-3: checks owner, owner-live, set-owner, set-other, set-store
- justification: checks compare, ecrecover, set-store, set-owner, set-other, owner
- action: checks set-store, set-owner, owner, owner-live
- whose (operator): checks fee, balance, withdraw-other
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"name": "ParlayCoreSimple"}

# The author's checks, as run

- [ok] ecrecover: the code calls the ecrecover precompile with all remaining gas
    {"bytecode": "0xe6619ce735732e6e6f5a06b738b6075066f40125", "has": "60015afa"}
    found: present in 13,708 bytes
- [ok] compare: the recovered address is compared with the signer in slot 6 and a mismatch jumps to the revert at 0x690
    {"bytecode": "0xe6619ce735732e6e6f5a06b738b6075066f40125", "has": "6006546001600160a01b0390811691160361069057"}
    found: present in 13,708 bytes
- [ok] revert-text: the revert at 0x690 carries the reason ParlayCore: invalid signature
    {"bytecode": "0xe6619ce735732e6e6f5a06b738b6075066f40125", "has": "5061726c6179436f72653a20696e76616c6964207369676e6174757265"}
    found: present in 13,708 bytes
- [ok] signer: the stored signer at the block
    {"call": "0xe6619ce735732e6e6f5a06b738b6075066f40125", "fn": "signer()(address)", "is": "0x2ac054fd7760160a8087262f4a1d228b6292ad58"}
    found: 0x2ac054fd7760160a8087262f4a1d228b6292ad58
- [ok] signer-then: the same signer key was stored at the July 2024 launch
    {"storage": "0xe6619ce735732e6e6f5a06b738b6075066f40125", "slot": 6, "is": "0x2ac054fd7760160a8087262f4a1d228b6292ad58", "at": 20331930}
    found: 0x0000000000000000000000002ac054fd7760160a8087262f4a1d228b6292ad58
- [ok] launch-tx: a createToken call with a signed request succeeded
    {"tx": "0xa7242f7a307806bfda4b22850c831a08355158596c0aae6330a25d8583d90351", "to": "0xe6619ce735732e6e6f5a06b738b6075066f40125", "ok": true}
    found: block 20,331,930, to 0xe6619ce735732e6e6f5a06b738b6075066f40125, succeeded
- [ok] set-store: setSigner writes its argument into slot 6, the signer
    {"bytecode": "0xe6619ce735732e6e6f5a06b738b6075066f40125", "has": "600680546001600160a01b0319166001600160a01b039290921691909117905500"}
    found: present in 13,708 bytes
- [ok] set-owner: the owner can call setSigner at the block
    {"call": "0xe6619ce735732e6e6f5a06b738b6075066f40125", "data": "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead", "from": "0x4000e0ecb37a3917b93f82cea2dcf0052da480ed", "is": "0x"}
    found: 0x
- [ok] set-other: any other caller, the signer included, is refused as not the owner
    {"call": "0xe6619ce735732e6e6f5a06b738b6075066f40125", "data": "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead", "from": "0x2ac054fd7760160a8087262f4a1d228b6292ad58", "reverts_with": "0x118cdaa7"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x118cdaa70000000000000000000000002ac054fd7760160a8087262f4a1d228b6292ad58'})
- [ok] owner: the owner at the block
    {"call": "0xe6619ce735732e6e6f5a06b738b6075066f40125", "fn": "owner()(address)", "is": "0x4000e0ecb37a3917b93f82cea2dcf0052da480ed"}
    found: 0x4000e0ecb37a3917b93f82cea2dcf0052da480ed
- [ok] owner-live: the owner account has sent 34 transactions
    {"nonce": "0x4000e0ecb37a3917b93f82cea2dcf0052da480ed", "is": 34}
    found: 34
- [ok] domain: the contract names itself ParlayCoreSimple in its signing domain
    {"call": "0xe6619ce735732e6e6f5a06b738b6075066f40125", "fn": "eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])", "is": ["0x0f", "ParlayCoreSimple", "1", 1, "0xe6619ce735732e6e6f5a06b738b6075066f40125", "0x0000000000000000000000000000000000000000000000000000000000000000", []]}
    found: 0x0f, ParlayCoreSimple, 1, 1, 0xe6619ce735732e6e6f5a06b738b6075066f40125, 0x0000000000000000000000000000000000000000000000000000000000000000, ()
- [ok] fee: the contract records 0.001 ETH of collected fees
    {"call": "0xe6619ce735732e6e6f5a06b738b6075066f40125", "fn": "etherFeeBalance()(uint256)", "is": 1000000000000000}
    found: 1000000000000000
- [ok] balance: the contract holds 0.001 ETH, the fee balance
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0xe6619ce735732e6e6f5a06b738b6075066f40125"], "is": 1000000000000000}
    found: 1000000000000000
- [ok] withdraw-other: withdrawEtherFee is refused to anyone but the owner
    {"call": "0xe6619ce735732e6e6f5a06b738b6075066f40125", "data": "0x73df6162", "from": "0x2ac054fd7760160a8087262f4a1d228b6292ad58", "reverts_with": "0x118cdaa7"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x118cdaa70000000000000000000000002ac054fd7760160a8087262f4a1d228b6292ad58'})
