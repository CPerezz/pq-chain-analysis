# The author proposes: not-affected

No signed shortcut here: the pool's only recovery is in the admin call, which always needs both an admin caller and the stored co-signer's signature, with no branch for the co-signer calling directly. That co-signer key is a fixed-key notice, filed under the pool's fixed-signer row; deposits check a whitelist flag, not a signature.

# The author's checks, as run

- [ok] wcall: the pool hands the admin call to the library's function 0x148b9557, run on the pool's own storage
    {"bytecode": "0x8768551d4dfc099577c6871e424b0d771c7b2328", "has": "73201c56d3c78ea3c4ffb9143870e4896ece6eeaa263148b9557"}
    found: present in 4,168 bytes
- [ok] gate: 0x148b9557 requires an admin caller, a set signer, an unused nonce, a live deadline and the signer's signature
    {"bytecode": "0x201c56d3c78ea3c4ffb9143870e4896ece6eeaa2", "has": "5b600160a060020a033316600090815260078201602052604090206002015460ff1615156107b557600080fd5b50565b6107c187610789565b6014870154600160a060020a0316158015906107ee5750600083815260158801602052604090205460ff16155b80156107fa5750814311155b80156108b7575060148701546108b790600160a060020a031630"}
    found: present in 15,870 bytes
- [ok] issigner: the signature check recovers the signer of the prefixed hash and compares it with the stored signer
    {"bytecode": "0x201c56d3c78ea3c4ffb9143870e4896ece6eeaa2", "has": "5b600080612b27612b21856139ad565b846139f0565b600160a060020a0395861695169490941494935050505056"}
    found: present in 15,870 bytes
- [ok] sigslot: the stored signer is 0xaa0afc85bc509270345bb579e6b3f4dffe4d8777
    {"storage": "0x8768551d4dfc099577c6871e424b0d771c7b2328", "slot": "0x14", "is": "0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777"}
    found: 0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777
- [ok] wdep: the pool's deposit runs library 0xcc135813, which has no call to the recovery helper
    {"bytecode": "0x8768551d4dfc099577c6871e424b0d771c7b2328", "has": "73201c56d3c78ea3c4ffb9143870e4896ece6eeaa263cc135813"}
    found: present in 4,168 bytes
