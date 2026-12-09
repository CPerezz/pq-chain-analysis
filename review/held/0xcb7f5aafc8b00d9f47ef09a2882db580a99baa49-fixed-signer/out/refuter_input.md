# The author proposes: not-affected

This address runs facet code that is not in use on its own. The code calls ownerOf on its own address, which it does not implement (the call reverts), so it is built to run behind a diamond. The Saudis diamond 0xe21ebcd28d37a67757b9bc7b290f4c4928a430b1, whose stake caller the code hard-codes, routes neither the signed claim 0xa0f091f9 nor unbind 0x0fc9abbc to any facet at the block, and sends stake 0x7b0472f0 to another facet. A claim made directly here writes only this address's own storage. No other diamond or proxy running this code is known.

# The author's checks, as run

- [ok] claim-sel: the code has the signed claim 0xa0f091f9
    {"bytecode": "0xcb7f5aafc8b00d9f47ef09a2882db580a99baa49", "has": "63a0f091f91461030a57"}
    found: present in 16,393 bytes
- [ok] self-ownerof: unbind builds an ownerOf call
    {"bytecode": "0xcb7f5aafc8b00d9f47ef09a2882db580a99baa49", "has": "7f6352211e00000000000000000000000000000000000000000000000000000000"}
    found: present in 16,393 bytes
- [ok] no-ownerof: the dispatcher has no entry comparing the call's selector with ownerOf, so this code does not implement it
    {"bytecode": "0xcb7f5aafc8b00d9f47ef09a2882db580a99baa49", "has": "636352211e14", "absent": true}
    found: absent in 16,393 bytes
- [ok] ownerof-reverts: ownerOf on this address reverts, so the code's ownerOf call on its own address cannot succeed here
    {"call": "0xcb7f5aafc8b00d9f47ef09a2882db580a99baa49", "fn": "ownerOf(uint256)(address)", "args": [1], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] saudis: the code hard-codes the Saudis diamond as the only caller of stake
    {"bytecode": "0xcb7f5aafc8b00d9f47ef09a2882db580a99baa49", "has": "73e21ebcd28d37a67757b9bc7b290f4c4928a430b1"}
    found: present in 16,393 bytes
- [ok] saudis-name: that address is The Saudis token
    {"call": "0xe21ebcd28d37a67757b9bc7b290f4c4928a430b1", "fn": "name()(string)", "is": "The Saudis"}
    found: The Saudis
- [ok] route-claim: the diamond routes the signed claim to no facet
    {"call": "0xe21ebcd28d37a67757b9bc7b290f4c4928a430b1", "fn": "facetAddress(bytes4)(address)", "args": ["0xa0f091f9"], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] route-unbind: the diamond routes unbind to no facet
    {"call": "0xe21ebcd28d37a67757b9bc7b290f4c4928a430b1", "fn": "facetAddress(bytes4)(address)", "args": ["0x0fc9abbc"], "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] route-stake: the diamond sends stake to another facet, not to this address
    {"call": "0xe21ebcd28d37a67757b9bc7b290f4c4928a430b1", "fn": "facetAddress(bytes4)(address)", "args": ["0x7b0472f0"], "is": "0x2a1b48150bfc0b35099229dcfb01c7dc01fd71c8"}
    found: 0x2a1b48150bfc0b35099229dcfb01c7dc01fd71c8
