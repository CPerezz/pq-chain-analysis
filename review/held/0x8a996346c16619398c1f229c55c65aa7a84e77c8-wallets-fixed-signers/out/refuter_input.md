# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Two-of-three spend wallet locks once two of its fixed owners take real code

Contract: unnamed 0x8a996346c16619398c1f229c55c65aa7a84e77c8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $22,584, whose funds not established (this address)
Activity: 0 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0xc1eb652889732907420adb39143d5af7cf3f79f58df2c09380735a273babaa39.sol)

Why this severity: Nothing replaces an owner; funds must move out before a second of its three owners takes real code.

What happens: This wallet pays an ETH or token transfer once two different owners of its three fixed owners sign it with ECDSA. An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so two owners taking real code lock it.

What the team can do: Move this wallet's funds to a wallet with replaceable signers before two of its three owners' accounts take real code.

Evidence:
- [A real spend](https://etherscan.io/tx/0x9ad622d70b68aec9c2e0c1757491beab5851c0480ec296070e5c520e9fedba3b) on this wallet recovered two of its stored owners.
- [The wallet](https://etherscan.io/address/0x8a996346c16619398c1f229c55c65aa7a84e77c8) holds 12.5 ETH; [its deployment](https://etherscan.io/tx/0xa15fa0ec0ec2746b8db767ab70fc1e83ac14b49743a04bf6e105ce343b995d25) set three owners, none holding code.

# Sentences of What happens

- what-1: This wallet pays an ETH or token transfer once two different owners of its three fixed owners sign it with ECDSA.  (checks: owner1, owner2, owner3, deploy, spend, spenderc20)
- what-2: An owner whose account takes real code stops counting (an EIP-7702 delegation still counts), so two owners taking real code lock it.  (checks: owner1, owner2, owner3)

# Other parts and their checks

- evidence-1: checks tx1, owner1, owner2
- evidence-2: checks bal, deploy, c1, c2, c3
- justification: checks spendnonce, owner1, owner2, owner3, deploy
- action: checks owner1, owner2, owner3, spendnonce
- pattern PQ-17, severity INFORMATIONAL, impact funds-locked, evidence level bytecode

# The author's checks, as run

- [ok] dispatch: the dispatcher lists six functions; none writes a new owner
    {"bytecode": "0x8a996346c16619398c1f229c55c65aa7a84e77c8", "has": "608060405260043610610078576000357c0100000000000000000000000000000000000000000000000000000000900463ffffffff1680630924990c146100c857806354fd4d5014610187578063843b1a09146101b25780638a64e428146101dd578063b6ef7f6514610250578063d4c4cf60146102ef575b"}
    found: present in 5,309 bytes
- [ok] spend: the dispatcher has a selector 0xb6ef7f65, the ETH spend, which takes two (v, r, s) signatures per the decompiled read
    {"bytecode": "0x8a996346c16619398c1f229c55c65aa7a84e77c8", "has": "63b6ef7f65"}
    found: present in 5,309 bytes
- [ok] spenderc20: the dispatcher has a selector 0x0924990c, the token spend, which also takes two signatures per the decompiled read
    {"bytecode": "0x8a996346c16619398c1f229c55c65aa7a84e77c8", "has": "630924990c"}
    found: present in 5,309 bytes
- [ok] spendnonce: the wallet has processed 5621 signed spends
    {"call": "0x8a996346c16619398c1f229c55c65aa7a84e77c8", "fn": "spendNonce()(uint256)", "is": "5621"}
    found: 5621
- [ok] owner1: 0x7f3533378208dc33c6075a44c668ae7165ecc502 (the signer seen 5621 times in real spends) is a stored owner
    {"storage": "0x8a996346c16619398c1f229c55c65aa7a84e77c8", "slot": "0x254d8abaabfe82bea89bb81ee4abcda55b1a276538b52eeadfd28d22ae5a3336", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] owner2: 0xf4150c9cc1d4aebfaff5faa504a25fd922ed2fa9 (the other signer seen 5621 times) is a stored owner
    {"storage": "0x8a996346c16619398c1f229c55c65aa7a84e77c8", "slot": "0x112f938bc6338a03b6e1085e82233728b04362af11156208cad9901543f00a10", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] c1: signer 1 holds no code
    {"code": "0x7f3533378208dc33c6075a44c668ae7165ecc502", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: signer 2 holds no code
    {"code": "0xf4150c9cc1d4aebfaff5faa504a25fd922ed2fa9", "is": "empty"}
    found: empty, 0 bytes
- [ok] bal: the wallet holds 12.51 ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x8a996346c16619398c1f229c55c65aa7a84e77c8"], "is": "12514803568611462731"}
    found: 12514803568611462731
- [ok] tx1: a real spend on this wallet succeeded
    {"tx": "0x9ad622d70b68aec9c2e0c1757491beab5851c0480ec296070e5c520e9fedba3b", "to": "0x8a996346c16619398c1f229c55c65aa7a84e77c8", "ok": true}
    found: block 8,477,303, to 0x8a996346c16619398c1f229c55c65aa7a84e77c8, succeeded
- [ok] no1271a: the code never asks a signer through ERC-1271
    {"selector": "0x8a996346c16619398c1f229c55c65aa7a84e77c8", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no1271b: nor through the legacy ERC-1271 selector
    {"selector": "0x8a996346c16619398c1f229c55c65aa7a84e77c8", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] owner3: 0x79b214709bdae02f2c344870a8a409b2d331dfcc, the third owner the constructor took, is flagged as an owner
    {"storage": "0x8a996346c16619398c1f229c55c65aa7a84e77c8", "slot": "0xe196998bf2a628014d1c2b6ca0475012523fa1f01a5e5371a8404ec4824f7ff2", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] c3: the third owner holds no code
    {"code": "0x79b214709bdae02f2c344870a8a409b2d331dfcc", "is": "empty"}
    found: empty, 0 bytes
- [ok] deploy: the deployment, whose constructor arguments are the three owners, succeeded
    {"tx": "0xa15fa0ec0ec2746b8db767ab70fc1e83ac14b49743a04bf6e105ce343b995d25", "ok": true}
    found: block 8,431,215, to None, succeeded
