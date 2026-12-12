# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Trading bot's signed entry refuses listed senders whose accounts take real code

Contract: unnamed 0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: 53 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b#code)

Why this severity: Only the signed entry needs a signature; listed senders keep the unsigned entry, so nothing is locked.

What happens: This unverified trading contract lets allow-listed senders run a trade through two entries; one also needs the sender's own ECDSA signature. A sender whose account takes real code fails that check; the unsigned entry, used in the latest call, keeps working. Both entries work today.

What the team can do: Send trades through the unsigned entry for any listed sender that moves its account to real code.

Evidence:
- [The deployed code](https://etherscan.io/address/0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b#code) recovers the sender's signature in the signed entry and requires it to be the transaction's sender.
- [The latest call](https://etherscan.io/tx/0xdb2c2db654766be7e423e89bc0902de992476a08458c1474f663ffdbe1d402a3) uses the unsigned entry from a listed sender and succeeds.

# Sentences of What happens

- what-1: This unverified trading contract lets allow-listed senders run a trade through two entries; one also needs the sender's own ECDSA signature.  (checks: dispatch, unsigned, signed, recover)
- what-2: A sender whose account takes real code fails that check; the unsigned entry, used in the latest call, keeps working.  (checks: sig-origin, trade-unsigned, latest-tx)
- what-3: Both entries work today.  (checks: sig-live, listed, sender-code, sender-nonce)

# Other parts and their checks

- evidence-1: checks sig-origin, recover
- evidence-2: checks latest-tx, unsigned, listed
- justification: checks sig-origin, unsigned, latest-tx
- action: checks unsigned, latest-tx
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the code dispatches the two trade entries cd0dd49a and e8b5901f
    {"bytecode": "0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b", "has": "8063cd0dd49a11610043578063cd0dd49a146100c3578063e8b5901f146100e357"}
    found: present in 22,107 bytes
- [ok] unsigned: the unsigned entry checks tx.origin against the list and runs the trade routine with no signature
    {"bytecode": "0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b", "has": "5b610628326106b0565b610630614840565b61063b81858561072856"}
    found: present in 22,107 bytes
- [ok] signed: the signed entry checks tx.origin against the list and a deadline
    {"bytecode": "0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b", "has": "5b610273614801565b61027c326106b0565b428410156102a557"}
    found: present in 22,107 bytes
- [ok] sig-origin: the signed entry recovers a signature and requires the recovered address to equal tx.origin
    {"bytecode": "0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b", "has": "60006106f732868686866112c5565b9050326001600160a01b0382161461072157"}
    found: present in 22,107 bytes
- [ok] recover: the recovery is a staticcall to precompile 0x01 with all remaining gas
    {"bytecode": "0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b", "has": "6020604051602081039080840390855afa"}
    found: present in 22,107 bytes
- [ok] listed-check: the list check reads a mapping at slot 2 keyed by the sender
    {"bytecode": "0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b", "has": "6001600160a01b03811660009081526002602052604090205460ff1661061c57"}
    found: present in 22,107 bytes
- [ok] listed: the sender 0xa145d36e1dd6fb8c0379323ba1acc83da6e8b288 is listed at the block
    {"storage": "0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b", "slot": "0x76fc2881a587348d5c34dc47a1f5652fe9a61fb1f04a6abd132ae706175adb7a", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] sender-code: the listed sender has no code
    {"code": "0xa145d36e1dd6fb8c0379323ba1acc83da6e8b288", "is": "empty"}
    found: empty, 0 bytes
- [ok] sender-nonce: the listed sender is a live account: nonce 1,729 at the block
    {"nonce": "0xa145d36e1dd6fb8c0379323ba1acc83da6e8b288", "is": 1729}
    found: 1729
- [ok] sig-live: a call from the listed sender with a future deadline reaches the signature check and fails only on a dummy signature
    {"call": "0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b", "data": "0xe8b5901f04000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b", "from": "0xa145d36e1dd6fb8c0379323ba1acc83da6e8b288", "reverts_with": "E sig"}
    found: reverted (eth_call: {'message': 'execution reverted: E sig', 'data': '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000)
- [ok] latest-tx: the latest call uses the unsigned entry from the listed sender and succeeds
    {"tx": "0xdb2c2db654766be7e423e89bc0902de992476a08458c1474f663ffdbe1d402a3", "to": "0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b", "ok": true}
    found: block 26,348,063, to 0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b, succeeded
- [ok] trade-unsigned: the unsigned entry calls the trade routine 0x0fea
    {"bytecode": "0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b", "has": "61067284848484610fea56"}
    found: present in 22,107 bytes
- [ok] trade-signed: the signed entry calls the same trade routine 0x0fea
    {"bytecode": "0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b", "has": "61040783856020015186604001518760800151610fea56"}
    found: present in 22,107 bytes
- [ok] no-erc1271: no ERC-1271 selector is in the runtime code
    {"bytecode": "0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b", "has": "1626ba7e", "absent": true}
    found: absent in 22,107 bytes
- [ok] no-transfer-owner: the dispatcher has no transferOwnership selector
    {"selector": "0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b", "fn": "transferOwnership(address)", "absent": true}
    found: 0xf2fde38b absent
- [ok] no-upgrade: the dispatcher has no upgradeTo selector
    {"selector": "0xf8f59a439e4ae5c81dbcccfb8d795beade453a6b", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
