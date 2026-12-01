# The author proposes: not-affected

This address runs a CREATE2 adapter deployer and registry, not a presale: there is no deposit or claim function. The deployer is gated by an owner the owner itself can replace; a one-time setup gated by a separate fixed address is already closed and has no reopening path.

# The author's checks, as run

- [ok] dispatch: the eleven functions are a registry, a deployer, two views and an owner setter; none is a deposit or a claim
    {"bytecode": "0x8f31f2d7dad5221b12143e2bfa2f32faecd97bc1", "has": "632662d2d91461054457508063291981821461050a5780632d9c0788146104c657806332cc05121461041b57806333c16bf31461022d57806368c18beb146101f05780638da5cb5b146101c957806390e22b2214610195578063de456c3b14610151578063eb6d3a11146101295763f2fde38b14610095"}
    found: present in 3,162 bytes
- [ok] owner: transferOwnership requires the caller is the current owner, then overwrites the owner storage slot
    {"bytecode": "0x8f31f2d7dad5221b12143e2bfa2f32faecd97bc1", "has": "5f546001600160a01b0381169133839003610117576001600160a01b03169182156101085782907f8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e05f80a36001600160a01b031916175f55"}
    found: present in 3,162 bytes
- [ok] ownerlive: the current owner is a live address, not fixed in the code
    {"call": "0x8f31f2d7dad5221b12143e2bfa2f32faecd97bc1", "data": "0x8da5cb5b", "is": "0x00000000000000000000000029763572c45c4bb54752079bb4563d8e1d1a64f1"}
    found: 0x00000000000000000000000029763572c45c4bb54752079bb4563d8e1d1a64f1
- [ok] bootstrap: the fixed-address setup function reverts for its own gatekeeper: the one-time flag is already set and closed
    {"call": "0x8f31f2d7dad5221b12143e2bfa2f32faecd97bc1", "data": "0x33c16bf3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "from": "0x030bfe5013cf4c7bcda4045eef0e085fd9ca23e7", "reverts_with": "0xe32aa608"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xe32aa608'})
