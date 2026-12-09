# The author proposes: not-affected

No transaction of this address's own fails at its sender's gas limit. The only failing transaction, 0x845f3e09, and every sampled recovering transaction are sent to 0x4890dcaa8c59e102390ed6196acaf9968f6bd20a with selector 0x015e3066, which is in neither this proxy's code nor its implementation's. Its senders set the gas limit for that contract. This code passes all remaining gas to its one recovery and fixes no gas amount. Whether more gas fixes that transaction, or whether a fixed gas amount in 0x4890dcaa or the game it creates runs out, belongs to 0x4890dcaa's own sender-gas-limits row.

# The author's checks, as run

- [ok] failtx: the only failing transaction is sent to 0x4890dcaa, not to this address
    {"tx": "0x845f3e09050920b092d408836abc87496159c73476906e8a74aa8ff3fa005488", "to": "0x4890dcaa8c59e102390ed6196acaf9968f6bd20a", "ok": true}
    found: block 26,393,745, to 0x4890dcaa8c59e102390ed6196acaf9968f6bd20a, succeeded
- [ok] s-any: the window's sample recovering transaction is also sent to 0x4890dcaa
    {"tx": "0xa070eec764a94c0142c2dcb915bc86196bc8cd545893e84de77f4dc84b8247f2", "to": "0x4890dcaa8c59e102390ed6196acaf9968f6bd20a", "ok": true}
    found: block 26,343,096, to 0x4890dcaa8c59e102390ed6196acaf9968f6bd20a, succeeded
- [ok] s-sig1: the first signer's sample recovery runs under a transaction to 0x4890dcaa
    {"tx": "0x442fe04407de0fe07388cf4e98718320b2c49ddf09114af863b5911284900407", "to": "0x4890dcaa8c59e102390ed6196acaf9968f6bd20a", "ok": true}
    found: block 26,344,152, to 0x4890dcaa8c59e102390ed6196acaf9968f6bd20a, succeeded
- [ok] s-sig2: the second signer's sample recovery runs under a transaction to 0x4890dcaa
    {"tx": "0x6b58c25066d2148442bf9f0699ceb8c635b054b3423d13ebbee92a70d6278cd4", "to": "0x4890dcaa8c59e102390ed6196acaf9968f6bd20a", "ok": true}
    found: block 26,344,044, to 0x4890dcaa8c59e102390ed6196acaf9968f6bd20a, succeeded
- [ok] nosel-impl: the selector 0x015e3066 of the recovering transactions is not dispatched by this address's implementation
    {"bytecode": "0x6a40efe72c9d51188604b4d83724fd3baf7d3589", "has": "63015e3066", "absent": true}
    found: absent in 17,412 bytes
- [ok] nosel-proxy: nor by this proxy's own code
    {"bytecode": "0xd7259ac28bfbc26555a5cbafac117af20fe0233b", "has": "63015e3066", "absent": true}
    found: absent in 2,059 bytes
- [ok] impl: this proxy runs the code at 0x6a40efe7
    {"storage": "0xd7259ac28bfbc26555a5cbafac117af20fe0233b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000006a40efe72c9d51188604b4d83724fd3baf7d3589"}
    found: 0x0000000000000000000000006a40efe72c9d51188604b4d83724fd3baf7d3589
- [ok] allgas: the one recovery is a STATICCALL to address 1 given all remaining gas: no fixed amount
    {"bytecode": "0x6a40efe72c9d51188604b4d83724fd3baf7d3589", "has": "60019060a0016020604051602081039080840390855afa"}
    found: present in 17,412 bytes
- [ok] otherimpl: the called contract is a proxy to other code than this address
    {"storage": "0x4890dcaa8c59e102390ed6196acaf9968f6bd20a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000c303bf2e117403563eea0dd4d3e6a1b603eb53f"}
    found: 0x0000000000000000000000000c303bf2e117403563eea0dd4d3e6a1b603eb53f
- [ok] e8151: the transaction to 0x4890dcaa reverts under EIP-8151 as sent
    {"replay": "0x845f3e09050920b092d408836abc87496159c73476906e8a74aa8ff3fa005488", "run": "eip8151", "ok": false}
    found: eip8151: failed
