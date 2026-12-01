# The author proposes: question



Questions:
- The signer set (mapping slot 7, read in the ERC-1271 isValidSignature path) is not fixed: the runtime writes slot-7 entries to 1 and to 0 in array loops (byte offsets about 6067, 6245, 12705), so the row is not fixed-signer. Which caller check gates those writers (the slot-6 'setCommonAdmin' admin map?), who holds that role at the block, and is the contract still in use (no call in 90 days, last recovery at block 18,012,516)? With a live admin it is a rotate-signer-before-migrating notice; the reader's logs can name the admins and signers.

# The author's checks, as run

- [ok] sig-read: a recovered signer is looked up in the mapping at slot 7
    {"bytecode": "0xaf0b0000f0210d0f421f0009c72406703b50506b", "has": "6007602052604090205460ff16611169"}
    found: present in 18,823 bytes
- [ok] sig-set: a loop writes 1 into slot-7 entries
    {"bytecode": "0xaf0b0000f0210d0f421f0009c72406703b50506b", "has": "576001600760008784815181106131b6"}
    found: present in 18,823 bytes
- [ok] sig-clear: a loop writes 0 into slot-7 entries
    {"bytecode": "0xaf0b0000f0210d0f421f0009c72406703b50506b", "has": "60006007600087848151811061187a"}
    found: present in 18,823 bytes
