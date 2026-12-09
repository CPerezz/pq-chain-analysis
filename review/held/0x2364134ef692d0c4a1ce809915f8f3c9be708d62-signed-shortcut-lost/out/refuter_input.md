# The author proposes: not-affected

The pool's only signature check is the forwarded call's, against the stored pool key 0xaa0afc85, the only address its recoveries ever returned; deposits skip it here (flag set). That is no user's own shortcut but the fixed pool key already filed by this address's fixed-signer card (row rotate-signer-before-migrating, 'Pool's forwarded calls need one signer key that nothing can replace'): same issue, not a second card.

# The author's checks, as run

- [ok] fwd-entry: the pool delegate-calls library function 0x148b9557 (forwarded call)
    {"bytecode": "0x2364134ef692d0c4a1ce809915f8f3c9be708d62", "has": "736cedbe5dd194a81a3aafe7bc46e2b348a58254d663148b9557"}
    found: present in 3,995 bytes
- [ok] fwd-sig: the forwarded call hashes 'forwardTransaction' and checks it against the key in slot 19
    {"bytecode": "0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6", "has": "601387015461091a90600160a060020a03166040517f666f72776172645472616e73616374696f6e"}
    found: present in 15,236 bytes
- [ok] issigned: the check compares the recovered address with the given key
    {"bytecode": "0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6", "has": "612909612903856137c6565b84613809565b600160a060020a0395861695169490941494"}
    found: present in 15,236 bytes
- [ok] rec: the recovery is a CALL to address 1 with all remaining gas
    {"bytecode": "0x6cedbe5dd194a81a3aafe7bc46e2b348a58254d6", "has": "5b6001868285856040516000815260200160405260405193845260ff9092166020808501919091526040808501929092526060840192909252608090920191516020810390808403906000865af1"}
    found: present in 15,236 bytes
- [ok] signer: the stored pool key is 0xaa0afc85
    {"storage": "0x2364134ef692d0c4a1ce809915f8f3c9be708d62", "slot": "0x13", "is": "0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777"}
    found: 0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777
- [ok] flag: the deposit signature skip flag is set
    {"storage": "0x2364134ef692d0c4a1ce809915f8f3c9be708d62", "slot": "0x15", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
