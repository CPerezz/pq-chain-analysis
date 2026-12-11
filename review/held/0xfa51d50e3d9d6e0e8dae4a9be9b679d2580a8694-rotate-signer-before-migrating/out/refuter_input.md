# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Debits purchases fail if the signing key's account takes real code

Contract: ChampionPool 0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 248 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694#code)

Why this severity: Nothing breaks unless the signing account takes real code, and the owner can replace the key with setSigner first.

What happens: ChampionPool hands out a Debits NFT for each purchase whose signature recovers to the key signer() returns. Any other key is refused with BadSignature. If that key's account takes real code, every purchase fails until the owner calls setSigner.

What the team can do: Replace the signing key with setSigner before that key's account takes real code.

Evidence:
- The [contract](https://etherscan.io/address/0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694#code) reverts with BadSignature unless the address it recovers from a purchase equals the key signer() returns.
- setSigner stores that key and reverts for every caller but the [owner](https://etherscan.io/address/0x02b165144c45f30452ccbbda356de42316b89626), which has sent 2,035 transactions.
- A [purchase](https://etherscan.io/tx/0xccbca18b2d6d7fce452e66a8d0961ff9da5e6645e6259efcea40f54b94fe3de9) at block 26,126,759 went through, so the signed path is in use.

# Sentences of What happens

- what-1: ChampionPool hands out a Debits NFT for each purchase whose signature recovers to the key signer() returns.  (checks: signer, slot4, compare, transfer, nft, real-buy)
- what-2: Any other key is refused with BadSignature.  (checks: compare, badsig, wrong-key, swap-key)
- what-3: If that key's account takes real code, every purchase fails until the owner calls setSigner.  (checks: signer-code, setter, setter-write, owner-only, owner)

# Other parts and their checks

- evidence-1: checks compare, badsig, wrong-key, swap-key, signer, slot4
- evidence-2: checks setter-write, owner-only, owner, owner-nonce
- evidence-3: checks tx, real-buy
- justification: checks compare, badsig, setter-write, owner-only, owner
- action: checks setter-write, owner-only, owner, owner-code, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode
- facts the author states beside the tool's: {"name": "ChampionPool"}

# The author's checks, as run

- [ok] signer: signer() returns the one key a purchase must recover to
    {"call": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "fn": "signer()(address)", "is": "0x5346ce58ea67c1bca4599c276442bd437ea64f52"}
    found: 0x5346ce58ea67c1bca4599c276442bd437ea64f52
- [ok] slot4: storage slot 4 holds the same address that signer() returns
    {"storage": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "slot": 4, "is": "0x0000000000000000000000005346ce58ea67c1bca4599c276442bd437ea64f52"}
    found: 0x0000000000000000000000005346ce58ea67c1bca4599c276442bd437ea64f52
- [ok] compare: the purchase path compares the recovered address with slot 4 and jumps to the BadSignature revert when they differ
    {"bytecode": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "has": "6004546001600160a01b03908116911603610d5257"}
    found: present in 5,142 bytes
- [ok] badsig: the revert it jumps to carries the error 0x5cd5d233, BadSignature
    {"bytecode": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "has": "5b635cd5d23360e01b5f5260045ffd"}
    found: present in 5,142 bytes
- [ok] wrong-key: a 65-byte signature from another key is refused with BadSignature at the block
    {"call": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "data": "0x1f0dbf4111111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffffff00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000", "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "reverts_with": "0x5cd5d233"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x5cd5d233'})
- [ok] real-buy: the signature of a real purchase passes every check one block before it was mined
    {"call": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "data": "0x1f0dbf41b7692f76a0896cdb5534fd3bac9710c5c1246cbd203424158c1e346be97084150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ac3b74e00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041b8d7b8129f4ac369e63bef2436a04b1a230e35f1a8d2f8b52f90a9a76efb7a2e2ba7d403288a613a9fcfeba05939671539cdef89d3ab6d49608d1106eaa809f91b00000000000000000000000000000000000000000000000000000000000000", "from": "0x0b24dc8537340dcf4ff89f522f32ceb6395ef396", "at": 26126758, "is": "0x"}
    found: 0x
- [ok] swap-key: with another address in slot 4 the same real signature is refused, so the key read is the stored one
    {"call": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "data": "0x1f0dbf41b7692f76a0896cdb5534fd3bac9710c5c1246cbd203424158c1e346be97084150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006ac3b74e00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041b8d7b8129f4ac369e63bef2436a04b1a230e35f1a8d2f8b52f90a9a76efb7a2e2ba7d403288a613a9fcfeba05939671539cdef89d3ab6d49608d1106eaa809f91b00000000000000000000000000000000000000000000000000000000000000", "from": "0x0b24dc8537340dcf4ff89f522f32ceb6395ef396", "at": 26126758, "override": {"0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000004": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"}}}, "reverts_with": "0x5cd5d233"}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x5cd5d233', 'code': 3})
- [ok] setter: setSigner(address) is in the runtime code
    {"selector": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "fn": "setSigner(address)"}
    found: 0x6c19e783 present
- [ok] setter-write: setSigner emits SignerSet and writes the new address into storage slot 4
    {"bytecode": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "has": "6020817f9eaa897564d022fb8c5efaf0acdb5d9d27b440b2aad44400b6e1c702e65b9ed3926bffffffffffffffffffffffff60a01b6004541617600455"}
    found: present in 5,142 bytes
- [ok] owner-only: setSigner reverts with OwnableUnauthorizedAccount for every caller but the owner
    {"call": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "fn": "setSigner(address)", "args": ["0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"], "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "reverts_with": "0x118cdaa7"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x118cdaa70000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'})
- [ok] owner: the owner account that can call setSigner
    {"call": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "fn": "owner()(address)", "is": "0x02b165144c45f30452ccbbda356de42316b89626"}
    found: 0x02b165144c45f30452ccbbda356de42316b89626
- [ok] owner-code: the owner is an EOA with an EIP-7702 delegation, not real code
    {"code": "0x02b165144c45f30452ccbbda356de42316b89626", "is": "delegation", "target": "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"}
    found: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
- [ok] owner-nonce: the owner account has sent 2,035 transactions, so its key is live
    {"nonce": "0x02b165144c45f30452ccbbda356de42316b89626", "is": 2035}
    found: 2035
- [ok] signer-code: the signing key's account holds no code at the block
    {"code": "0x5346ce58ea67c1bca4599c276442bd437ea64f52", "is": "empty"}
    found: empty, 0 bytes
- [ok] domain: the contract's own EIP-712 domain names it ChampionPool, version 1, on chain 1
    {"call": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "fn": "eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])", "is": ["0x0f", "ChampionPool", "1", 1, "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "0x0000000000000000000000000000000000000000000000000000000000000000", []]}
    found: 0x0f, ChampionPool, 1, 1, 0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694, 0x0000000000000000000000000000000000000000000000000000000000000000, ()
- [ok] no-1271: no ERC-1271: a signer contract's own signature check is never asked for
    {"selector": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] left: 12 entries are left in the pool at the block
    {"call": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "fn": "left()(uint256)", "is": 12}
    found: 12
- [ok] paused: the sale is not paused at the block
    {"call": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] gas: the recovery forwards all gas to the precompile, so no gas amount is fixed in the code
    {"bytecode": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "has": "60015afa"}
    found: present in 5,142 bytes
- [ok] tx: a purchase of this contract went through at block 26,126,759
    {"tx": "0xccbca18b2d6d7fce452e66a8d0961ff9da5e6645e6259efcea40f54b94fe3de9", "to": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "ok": true}
    found: block 26,126,759, to 0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694, succeeded
- [ok] nft: the collection this contract hands out is Debits
    {"call": "0x0a12ec2889dd4f523ce433a760e07f08ea9c64b2", "fn": "name()(string)", "is": "Debits"}
    found: Debits
- [ok] transfer: the purchase calls transferFrom on the Debits contract, from itself to the caller
    {"bytecode": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "has": "7f0000000000000000000000000a12ec2889dd4f523ce433a760e07f08ea9c64b26001600160a01b0316803b15610d3a576040516323b872dd60e01b815230600482015233602482015260448101859052905f908290606490829084905af1"}
    found: present in 5,142 bytes
- [ok] withdraw: withdraw, which moves the pool's tokens out, reverts for every caller but the owner
    {"call": "0xfa51d50e3d9d6e0e8dae4a9be9b679d2580a8694", "fn": "withdraw(address)", "args": ["0x7e5f4552091a69125d5dfcb7b8c2659029395bdf"], "from": "0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "reverts_with": "0x118cdaa7"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x118cdaa70000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'})
