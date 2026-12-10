[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Trading contract's signer key is fixed in its code; real code there voids it

Contract: unnamed 0x78028a9e4554f7373c31660427ab5fcb9fc0ef85
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0, the operator's own (this address)
Activity: not established
Upgradeable: not established
Code: bytecode (https://etherscan.io/address/0x78028a9e4554f7373c31660427ab5fcb9fc0ef85#code)

Why this severity: Its signatures stop counting if the signer's account takes real code, and no function can replace that key.

What happens: This trading contract answers other contracts' signature checks. It accepts only signatures that recover one address fixed in its code. If that account takes real code, its signatures stop counting; it still acts here directly, and its EIP-7702 delegation keeps working. It holds no ETH.

What the team can do: Act through the signer's direct call, or deploy a contract that asks it through ERC-1271, before its account takes real code.

Evidence:
- The [code](https://etherscan.io/address/0x78028a9e4554f7373c31660427ab5fcb9fc0ef85#code) recovers the signer of each signature it is asked about and compares it with one fixed address.
- The signer [account](https://etherscan.io/address/0xad7149152a65e6ec97add7b1b1f917dcafcf9b21) holds an EIP-7702 delegation, not real code, so it still signs today.
