# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Betting contract refuses new bets once its secret signer moves to real code

Contract: unnamed 0x1487b7645553085b3cef8a8ae81b93011989f3c0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $7, whose funds not established
Activity: 0 transactions in 90 days
Upgradeable: no
Code: bytecode (https://etherscan.io/address/0x1487b7645553085b3cef8a8ae81b93011989f3c0#code)

Why this severity: Bets stop only if the signer key's account takes real code; the owner can install a new key first.

What happens: Bets here need an ECDSA signature from a stored secret signer key, which the owner can replace. It holds less than its pending bets and jackpot, so ordinary bets fail until it is funded, which anyone can do. New bets then stop if the signer moves to real code; an EIP-7702 delegation still works.

What the team can do: Replace the secret signer with setSecretSigner before moving that key's account to real code.

Evidence:
- [Bytecode](https://etherscan.io/address/0x1487b7645553085b3cef8a8ae81b93011989f3c0#code): placeBet recovers the signer and reverts with "ECDSA signature is not valid." unless it is the stored key.
- [secretSigner](https://etherscan.io/address/0x1487b7645553085b3cef8a8ae81b93011989f3c0#readContract) is an account without code; setSecretSigner lets the owner, also without code, replace it.

# Sentences of What happens

- what-1: Bets here need an ECDSA signature from a stored secret signer key, which the owner can replace.  (checks: placebet-sel, recover-cmp, revert-msg, signer, setter-guard, setter-store)
- what-2: It holds less than its pending bets and jackpot, so ordinary bets fail until it is funded, which anyone can do. New bets then stop if the signer moves to real code; an EIP-7702 delegation still works.  (checks: locked, jackpot, balance, afford, afford-msg, fallback-dispatch, fallback-stop, recover-cmp, no-1271)

# Other parts and their checks

- evidence-1: checks placebet-sel, recover-cmp, revert-msg
- evidence-2: checks signer, signer-eoa, setter-sel, setter-guard, setter-store, owner, owner-eoa
- justification: checks recover-cmp, setter-guard, setter-store
- action: checks setter-sel, setter-guard, setter-store, owner, owner-eoa, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] placebet-sel: the code has placeBet
    {"selector": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "fn": "placeBet(uint256,uint256,uint256,uint256,bytes32,bytes32)"}
    found: 0x5e83b463 present
- [ok] recover-cmp: after the ecrecover call, the recovered address is compared with storage slot 2 and the code continues only on a match
    {"bytecode": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "has": "6020604051035173ffffffffffffffffffffffffffffffffffffffff16600260009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1614151561115a57"}
    found: present in 11,208 bytes
- [ok] revert-msg: the mismatch branch reverts with 'ECDSA signature is not valid.'
    {"bytecode": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "has": "4543445341207369676e6174757265206973206e6f742076616c69642e"}
    found: present in 11,208 bytes
- [ok] signer: the stored secret signer at the block
    {"call": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "fn": "secretSigner()(address)", "is": "0x3435a306f5a2722e823dae47a354f03c78a3ae7d"}
    found: 0x3435a306f5a2722e823dae47a354f03c78a3ae7d
- [ok] signer-slot: slot 2, which the recovery is compared with, holds the secret signer
    {"storage": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "slot": 2, "is": "0x3435a306f5a2722e823dae47a354f03c78a3ae7d"}
    found: 0x0000000000000000000000003435a306f5a2722e823dae47a354f03c78a3ae7d
- [ok] signer-eoa: the secret signer has no code at the block
    {"code": "0x3435a306f5a2722e823dae47a354f03c78a3ae7d", "is": "empty"}
    found: empty, 0 bytes
- [ok] setter-sel: the code has setSecretSigner
    {"selector": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "fn": "setSecretSigner(address)"}
    found: 0xd702087f present
- [ok] setter-guard: setSecretSigner's body starts by requiring the caller to be the address in slot 0 (the owner)
    {"bytecode": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "has": "5b6000809054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16141515611f9b57"}
    found: present in 11,208 bytes
- [ok] setter-store: after the owner check, setSecretSigner writes its argument into slot 2
    {"bytecode": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "has": "5b80600260006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055505056"}
    found: present in 11,208 bytes
- [ok] owner: the owner at the block
    {"call": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "fn": "owner()(address)", "is": "0x580f8c4cb7ebff3f49a12edb5e70248d5f1258a1"}
    found: 0x580f8c4cb7ebff3f49a12edb5e70248d5f1258a1
- [ok] owner-eoa: the owner is an account without code
    {"code": "0x580f8c4cb7ebff3f49a12edb5e70248d5f1258a1", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner key has sent transactions, so it is live
    {"nonce": "0x580f8c4cb7ebff3f49a12edb5e70248d5f1258a1", "is": 1189}
    found: 1189
- [ok] no-1271: the code has no ERC-1271 call for a signer with code
    {"selector": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] locked: pending bets locked at the block
    {"call": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "fn": "lockedInBets_()(uint256)", "is": "58200000000000000"}
    found: 58200000000000000
- [ok] balance: the contract's ETH balance at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x1487b7645553085b3cef8a8ae81b93011989f3c0"], "is": "3752795108671385"}
    found: 3752795108671385
- [ok] jackpot: ETH locked for the jackpot at the block
    {"call": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "fn": "lockedInJackpot_()(uint256)", "is": "12000000000000000"}
    found: 12000000000000000
- [ok] afford: placeBet continues only if lockedInBets_ plus lockedInJackpot_ (slots 5 and 6, after adding the new bet) is at most the contract's balance
    {"bytecode": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "has": "3073ffffffffffffffffffffffffffffffffffffffff163160055460065401111515156113cb57"}
    found: present in 11,208 bytes
- [ok] afford-msg: otherwise it reverts with 'Cannot afford to lose this bet.'
    {"bytecode": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "has": "43616e6e6f74206166666f726420746f206c6f73652074686973206265742e"}
    found: present in 11,208 bytes
- [ok] fallback-dispatch: a call with less than 4 bytes of calldata jumps to 0x133
    {"bytecode": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "has": "608060405260043610610133576000"}
    found: present in 11,208 bytes
- [ok] fallback-stop: at 0x133 the code stops without checking the value, so plain ETH transfers are accepted
    {"bytecode": "0x1487b7645553085b3cef8a8ae81b93011989f3c0", "has": "5b005b34801561014157"}
    found: present in 11,208 bytes
