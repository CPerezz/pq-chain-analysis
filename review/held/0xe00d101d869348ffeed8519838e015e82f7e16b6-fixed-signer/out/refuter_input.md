# The author proposes: not-affected

isValidSignature uses ECDSA only while the fixed signer's account has no code; once it has code, the contract forwards the hash and signature to the signer's own isValidSignature (ERC-1271). Under EIP-8151 a real transaction still succeeds.

# The author's checks, as run

- [ok] sel: isValidSignature(bytes32,bytes) is in the dispatcher
    {"bytecode": "0xe00d101d869348ffeed8519838e015e82f7e16b6", "has": "631626ba7e"}
    found: present in 3,639 bytes
- [ok] extcodesize: the code reads the fixed signer's code size before choosing ECDSA or a call to the signer
    {"bytecode": "0xe00d101d869348ffeed8519838e015e82f7e16b6", "has": "71901a9a8fa0a82ceb72acfe1548f1d247fab37c93859190853b15"}
    found: present in 3,639 bytes
- [ok] signer: the fixed signer has no code at the block
    {"code": "0x71901a9a8fa0a82ceb72acfe1548f1d247fab37c", "is": "empty"}
    found: empty, 0 bytes
- [ok] replay: a real transaction that checks a signature here succeeds under EIP-8151
    {"replay": "0x8b5172fefd139103b904f1acf4f9127fc8d59f3b127a854c3985ce0898cfac29", "run": "eip8151", "ok": true}
    found: eip8151: succeeded
