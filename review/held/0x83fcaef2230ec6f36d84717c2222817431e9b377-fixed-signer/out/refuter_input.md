# The author proposes: not-affected

The contract checks the fixed oracle signer's signatures the way OpenZeppelin's SignatureChecker does: when ECDSA recovery does not return the signer, and the signer has code, it asks the signer through ERC-1271. An oracle signer whose account takes real code with ERC-1271 therefore keeps signing here.

# The author's checks, as run

- [ok] len: a 65-byte signature goes to recovery; otherwise, if the signer has code, to the ERC-1271 call, else revert
    {"bytecode": "0x83fcaef2230ec6f36d84717c2222817431e9b377", "has": "6041821461322b575b735598aa9146215bc13eb26f2c692ad1461fd329823b613189575b635cd5d23360e01b5f5260045ffd"}
    found: present in 14,814 bytes
- [ok] ecrec: the recovered address is compared with the constant signer
    {"bytecode": "0x83fcaef2230ec6f36d84717c2222817431e9b377", "has": "015afa1561145d575f80516001600160a01b0316735598aa9146215bc13eb26f2c692ad1461fd32982149080613268565b"}
    found: present in 14,814 bytes
- [ok] fallback: a failed match jumps back to the code-size check and the ERC-1271 call
    {"bytecode": "0x83fcaef2230ec6f36d84717c2222817431e9b377", "has": "5b50501561315f5750505056"}
    found: present in 14,814 bytes
- [ok] call1271: the call uses selector 0x0b135d3f << 1 = 0x1626ba7e, isValidSignature(bytes32,bytes)
    {"bytecode": "0x83fcaef2230ec6f36d84717c2222817431e9b377", "has": "630b135d3f60e11b885260"}
    found: present in 14,814 bytes
- [ok] scode: the oracle signer has no code at the block
    {"code": "0x5598aa9146215bc13eb26f2c692ad1461fd32982", "is": "empty"}
    found: empty, 0 bytes
