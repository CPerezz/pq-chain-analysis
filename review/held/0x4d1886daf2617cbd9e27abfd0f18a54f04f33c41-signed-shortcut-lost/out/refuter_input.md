# The author proposes: not-affected

The only signed step is the owner's submission of a bidder's signed bid, and it runs only while the auction is in status 1 and the block is below the auction's end block. The end block is 4,587,234 (2017) and the status is 2. The end block and status 1 are written only by the start step, together, so the bid path is closed for good. Deposits and withdrawals are the bidder's own calls and recover nothing.

# The author's checks, as run

- [ok] endblock: the auction's end block is 4,587,234
    {"call": "0x4d1886daf2617cbd9e27abfd0f18a54f04f33c41", "fn": "auctionEndBlock()(uint256)", "is": 4587234}
    found: 4587234
- [ok] status: the auction status at the block is 2
    {"call": "0x4d1886daf2617cbd9e27abfd0f18a54f04f33c41", "data": "0xf9431110", "is": "0x0000000000000000000000000000000000000000000000000000000000000002"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000002
- [ok] gateblock: the signed-bid function (0x33c50420) stops unless the block number is below slot 5, the end block
    {"bytecode": "0x4d1886daf2617cbd9e27abfd0f18a54f04f33c41", "has": "60055443106105a257fe"}
    found: present in 5,038 bytes
- [ok] gatestatus: the signed-bid function stops unless the status byte in slot 15 equals 1
    {"bytecode": "0x4d1886daf2617cbd9e27abfd0f18a54f04f33c41", "has": "60015b600f5460a060020a900460ff16600381111561058357fe5b1461058a57fe5b"}
    found: present in 5,038 bytes
- [ok] gateowner: the signed-bid function is callable only by the owner in slot 0
    {"bytecode": "0x4d1886daf2617cbd9e27abfd0f18a54f04f33c41", "has": "60005433600160a060020a039081169116146105ba57"}
    found: present in 5,038 bytes
- [ok] startwrite: the start step sets the start block and the end block (slot 5) from the current block
    {"bytecode": "0x4d1886daf2617cbd9e27abfd0f18a54f04f33c41", "has": "600a5443016004819055600b5401600555"}
    found: present in 5,038 bytes
- [ok] status1: the same start step sets the status to 1
    {"bytecode": "0x4d1886daf2617cbd9e27abfd0f18a54f04f33c41", "has": "600f80546001919074ff0000000000000000000000000000000000000000191660a060020a835b02179055"}
    found: present in 5,038 bytes
