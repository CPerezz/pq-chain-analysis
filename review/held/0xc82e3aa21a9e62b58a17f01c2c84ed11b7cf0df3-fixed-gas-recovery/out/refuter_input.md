# The author proposes: not-affected

This address never calls the recovery precompile itself. Its own functions make external calls only after checking that the target holds code, and the precompile at 0x01 holds none. They also send ETH. The 3,000-gas recovery in its bytecode sits in the init code of a child contract, 0x146c bytes copied from offset 0x16c6, which it deploys with CREATE. Its nonce of 3 shows it deployed two children: 0xf9ad4b7e377bb0586734a9762ef10ba2caac8917 and 0xbe07ffc1f34479f38c6cc1fc04dbc665a23b25cf. Both run that code with the fixed 3,000 gas; each is judged at its own address. Its functions are gated by isAuthorized(caller, this, calldata) on its stored authority 0xbab2ffe40c73e2983030e5e23fb32cc0f3091659. That function is a permission-table lookup with no recovery. The authority's own 3,000-gas recovery sits on another function, which this address never calls; the authority is judged at its own address.

# The author's checks, as run

- [ok] initcode-copy: the code copies 0x146c bytes starting at offset 0x16c6 of its own bytecode (a child's init code) into memory
    {"bytecode": "0xc82e3aa21a9e62b58a17f01c2c84ed11b7cf0df3", "has": "61146c80620016c6833901"}
    found: present in 11,115 bytes
- [ok] create: the copied init code is deployed with CREATE
    {"bytecode": "0xc82e3aa21a9e62b58a17f01c2c84ed11b7cf0df3", "has": "5b604051809103906000f0"}
    found: present in 11,115 bytes
- [ok] fixed-in-data: the 3,000-gas STATICCALL to 0x01 is in the bytecode (at 0x278d, inside the copied child code that runs from 0x16c6 to 0x2b32)
    {"bytecode": "0xc82e3aa21a9e62b58a17f01c2c84ed11b7cf0df3", "has": "6020816080836001610bb8fa"}
    found: present in 11,115 bytes
- [ok] nonce: the address has created two contracts (contract nonces start at 1)
    {"nonce": "0xc82e3aa21a9e62b58a17f01c2c84ed11b7cf0df3", "is": 3}
    found: 3
- [ok] child1: the contract created at nonce 1 holds code, the child runtime embedded in this address (offsets 0x1ad3 to 0x2b32)
    {"code": "0xf9ad4b7e377bb0586734a9762ef10ba2caac8917", "is": "contract", "bytes": 4191}
    found: contract, 4,191 bytes
- [ok] child1-fixed: the first child recovers with a fixed 3,000 gas
    {"bytecode": "0xf9ad4b7e377bb0586734a9762ef10ba2caac8917", "has": "6020816080836001610bb8fa"}
    found: present in 4,191 bytes
- [ok] child2: the contract created at nonce 2 runs the same code
    {"code": "0xbe07ffc1f34479f38c6cc1fc04dbc665a23b25cf", "is": "contract", "bytes": 4191}
    found: contract, 4,191 bytes
- [ok] child2-fixed: the second child recovers with a fixed 3,000 gas
    {"bytecode": "0xbe07ffc1f34479f38c6cc1fc04dbc665a23b25cf", "has": "6020816080836001610bb8fa"}
    found: present in 4,191 bytes
- [ok] authority-slot: slot 0 holds the authority 0xbab2ff… (with a flag byte above it)
    {"storage": "0xc82e3aa21a9e62b58a17f01c2c84ed11b7cf0df3", "slot": 0, "is": "0x01bab2ffe40c73e2983030e5e23fb32cc0f3091659"}
    found: 0x000000000000000000000001bab2ffe40c73e2983030e5e23fb32cc0f3091659
- [ok] isauth-call: the gate loads slot 0 and calls isAuthorized(address,address,bytes) on it
    {"bytecode": "0xc82e3aa21a9e62b58a17f01c2c84ed11b7cf0df3", "has": "600080546040517f0a85bb25"}
    found: present in 11,115 bytes
- [ok] authority-acl: isAuthorized ends in permission-table reads (a flag in storage), with no jump into the recovery routine
    {"bytecode": "0xbab2ffe40c73e2983030e5e23fb32cc0f3091659", "has": "8054610100900460ff16"}
    found: present in 3,056 bytes
- [ok] authority-fixed: the authority has its own 3,000-gas recovery, reached from another function
    {"bytecode": "0xbab2ffe40c73e2983030e5e23fb32cc0f3091659", "has": "6001610bb8fa"}
    found: present in 3,056 bytes
