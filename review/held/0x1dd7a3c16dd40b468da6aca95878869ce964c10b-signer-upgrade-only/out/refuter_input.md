# The author proposes: not-affected

This vault runs a fixed forwarder's default code, whose signature check tries ECDSA and, when the recovered address is not the signer, asks the signer through ERC-1271. A signer whose account takes real code is therefore still asked, and nothing stops working under EIP-8151.

# The author's checks, as run

- [ok] clone: the clone delegates to the forwarder
    {"bytecode": "0x1dd7a3c16dd40b468da6aca95878869ce964c10b", "has": "da61ba99b626570b2ef08ead6971e6aa"}
    found: present in 173 bytes
- [ok] fwd: the forwarder's default code
    {"bytecode": "0x00000000da61ba99b626570b2ef08ead6971e6aa", "has": "8af8949624e9b5efe71d3c37d4c06234"}
    found: present in 199 bytes
- [ok] slot: the vault runs the default code
    {"storage": "0x1dd7a3c16dd40b468da6aca95878869ce964c10b", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] ecr: ECDSA recovery compared with the signer
    {"bytecode": "0x000000008af8949624e9b5efe71d3c37d4c06234", "has": "600160805f825afa805187183d1517"}
    found: present in 4,053 bytes
- [ok] erc1271: on mismatch the signer is asked through ERC-1271
    {"bytecode": "0x000000008af8949624e9b5efe71d3c37d4c06234", "has": "631626ba7e60e01b80825285600483015260248201604081528460448401528486606485013760208160648701858b5afa"}
    found: present in 4,053 bytes
