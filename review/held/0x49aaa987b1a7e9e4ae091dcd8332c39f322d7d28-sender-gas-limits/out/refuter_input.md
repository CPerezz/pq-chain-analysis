# The card, as a reader sees it

[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
Tight-limit orders reaching TransitStation run out of gas under EIP-8151

Contract: TransitStation 0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $0
Activity: 3,690 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28#code)

Why this severity: A real order passes today and reverts under EIP-8151 with its sender's limit; whoever sets the limit can raise it.

What happens: TransitStation checks a backend-signed quote with ECDSA on every order and gives that recovery all remaining gas. One real order, sent through the LI.FI diamond with a 645,202 gas limit, passes today and reverts under EIP-8151, which raises the recovery's price.

What the team can do: Have the apps and senders that submit orders reaching this station re-estimate their gas limits under EIP-8151.

Evidence:
- [_verifyAndCollect](https://etherscan.io/address/0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28#code) recovers the quote signature with ECDSA and requires the stored quoteSigner.
- [This order](https://etherscan.io/tx/0xc34c14ecdf1fd6759b5955175a1129fb81fb3b177d0dd0ac78531f0bcb3937b5) passes today and reverts under EIP-8151 with its 645,202 gas limit.

# Sentences of What happens

- what-1: TransitStation checks a backend-signed quote with ECDSA on every order and gives that recovery all remaining gas.  (checks: recover-line, compare-line, gas-all)
- what-2: One real order, sent through the LI.FI diamond with a 645,202 gas limit, passes today and reverts under EIP-8151, which raises the recovery's price.  (checks: tight-tx, tight-log, tight-today, tight-8151, signer-eoa)

# Other parts and their checks

- evidence-1: checks recover-line, compare-line
- evidence-2: checks tight-tx, tight-log, tight-today, tight-8151
- justification: checks tight-today, tight-8151, gas-all
- action: checks tight-tx, tight-8151, gas-all
- pattern PQ-18, severity LOW, impact liveness, evidence level executed

# The author's checks, as run

- [ok] recover-line: submit recovers the quote signature with OpenZeppelin ECDSA
    {"source": "0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28", "file": "src/transit/TransitStation.sol", "line": 595, "has": "address signer = ECDSA.recover(digest, signature);"}
    found: src/transit/TransitStation.sol lines 595-595: address signer = ECDSA.recover(digest, signature);
- [ok] compare-line: the recovered address must equal the stored quoteSigner
    {"source": "0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28", "file": "src/transit/TransitStation.sol", "line": 596, "has": "if (signer != quoteSigner) revert InvalidSigner(signer);"}
    found: src/transit/TransitStation.sol lines 596-596: if (signer != quoteSigner) revert InvalidSigner(signer);
- [ok] gas-all: the call to the recovery precompile passes GAS: no fixed gas amount
    {"bytecode": "0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28", "has": "6020604051602081039080840390855afa"}
    found: present in 17,463 bytes
- [ok] signer: the stored quote signer is the address the traces recover
    {"call": "0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28", "fn": "quoteSigner()(address)", "is": "0xe4a40e9e04eb7f33368d998fd423073b778ce420"}
    found: 0xe4a40e9e04eb7f33368d998fd423073b778ce420
- [ok] signer-eoa: the quote signer has no code, so EIP-8151 only raises the recovery's price
    {"code": "0xe4a40e9e04eb7f33368d998fd423073b778ce420", "is": "empty"}
    found: empty, 0 bytes
- [ok] tight-tx: the tight order is sent by 0x2607...ca53 to its own account, which sets its gas limit
    {"tx": "0xc34c14ecdf1fd6759b5955175a1129fb81fb3b177d0dd0ac78531f0bcb3937b5", "to": "0x260790b15bbae85c85987cbb0a533e3c2ce9ca53", "ok": true}
    found: block 26,395,158, to 0x260790b15bbae85c85987cbb0a533e3c2ce9ca53, succeeded
- [ok] tight-log: in that block the station logged one OrderSubmitted whose caller is the LI.FI diamond
    {"logs": "0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28", "topic": "0xdb8d7e461c9f91207b1268823064173589c267d3024f14a2492383dc58cf2cbe", "from": 26395158, "to": 26395158, "count": 1, "has": "1231deb6f5749ef6ce6943a275a1d3e7486f4eae"}
    found: 1 logs in blocks 26,395,158 to 26,395,158, the last in block 26,395,158
- [ok] tight-today: the tight order succeeds as sent today
    {"replay": "0xc34c14ecdf1fd6759b5955175a1129fb81fb3b177d0dd0ac78531f0bcb3937b5", "run": "today", "ok": true}
    found: today: succeeded
- [ok] tight-8151: the tight order reverts under EIP-8151 with its 645,202 gas limit
    {"replay": "0xc34c14ecdf1fd6759b5955175a1129fb81fb3b177d0dd0ac78531f0bcb3937b5", "run": "eip8151", "ok": false}
    found: eip8151: failed
- [ok] facet: the diamond routes selector 0x5080ffe2 to facet 0x94a3...a66f
    {"call": "0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae", "fn": "facetAddress(bytes4)(address)", "args": ["0x5080ffe2"], "is": "0x94a3edca65424775651e6fbce63c89c8cb69a66f"}
    found: 0x94a3edca65424775651e6fbce63c89c8cb69a66f
- [ok] facet-no-ec: the facet has no call of the ecrecover shape
    {"bytecode": "0x94a3edca65424775651e6fbce63c89c8cb69a66f", "has": "6020604051602081039080840390855afa", "absent": true}
    found: absent in 8,886 bytes
- [ok] direct-tx: a transaction sent straight to the station
    {"tx": "0x983a61635aa5fbf8128b38277c563b6998d4182679d18bfe745b904ac1bbe4fc", "to": "0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28", "ok": true}
    found: block 26,352,158, to 0x49aaa987b1a7e9e4ae091dcd8332c39f322d7d28, succeeded
- [ok] direct-replay: that transaction still passes under EIP-8151 with its own gas limit
    {"replay": "0x983a61635aa5fbf8128b38277c563b6998d4182679d18bfe745b904ac1bbe4fc", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
