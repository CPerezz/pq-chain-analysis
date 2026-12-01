# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
A partner losing real-code signing costs stakers their bonus rate, not itself

Contract: unnamed 0x7561deaf4ecf96dc9f0d50b4136046979acdad3e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0, users' funds (this address)
Activity: 225 transactions in 90 days
Upgradeable: no
Code: decompiled (code/0x2befa07f25a03a6aa7e5928a13a5df78428471bb8370130157070593d49503df.sol)

Why this severity: A partner's stored weight raises the staker's rate only while it still signs with ECDSA; the owner can replace it.

What happens: Staking AVINOC needs no signature and gets a base rate; a valid partner signature adds that partner's stored weight to the rate. A partner with real code can no longer raise that rate for new stakes; stakers lose the bonus. The owner can register a new partner key first.

What the team can do: Register a replacement partner key via the owner-only function (0xe0fdb1c0) before that partner's account takes real code.

Evidence:
- [Bytecode](https://etherscan.io/address/0x7561deaf4ecf96dc9f0d50b4136046979acdad3e#code): each signing partner's stored weight is summed, multiplied into the staking rate and divided by 1e18.
- [Bytecode](https://etherscan.io/address/0x7561deaf4ecf96dc9f0d50b4136046979acdad3e#code): the owner alone writes new partner entries into the same map the rate formula reads.

# Sentences of What happens

- what-1: Staking AVINOC needs no signature and gets a base rate; a valid partner signature adds that partner's stored weight to the rate.  (checks: emptyskip, directstake, ecdsa, lookup, active, partner-sum, rate)
- what-2: A partner with real code can no longer raise that rate for new stakes; stakers lose the bonus. The owner can register a new partner key first.  (checks: ecdsa, register)

# Other parts and their checks

- evidence-1: checks partner-sum, rate, term-config
- evidence-2: checks dispatch, ownercheck, register, owner, owner-eoa
- justification: checks partner-sum, rate, ecdsa, lookup, active, register
- action: checks dispatch, ownercheck, register, owner, owner-eoa
- whose (users): checks rate, stakeopen
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level bytecode

# The author's checks, as run

- [ok] emptyskip: an empty partner-signature array (length zero) jumps past the recovery to pc 0x1397
    {"bytecode": "0x7561deaf4ecf96dc9f0d50b4136046979acdad3e", "has": "5b81516000901561139757"}
    found: present in 14,979 bytes
- [ok] directstake: pc 0x1397 calls transferFrom to take the stake, reachable with no signature
    {"bytecode": "0x7561deaf4ecf96dc9f0d50b4136046979acdad3e", "has": "5b6007546040516323b872dd60e01b8152"}
    found: present in 14,979 bytes
- [ok] ecdsa: a non-empty array is recovered with OpenZeppelin ECDSA
    {"bytecode": "0x7561deaf4ecf96dc9f0d50b4136046979acdad3e", "has": "45434453413a20696e76616c6964207369676e6174757265"}
    found: present in 14,979 bytes
- [ok] lookup: the recovered address is the key into the partner map at slot 15
    {"bytecode": "0x7561deaf4ecf96dc9f0d50b4136046979acdad3e", "has": "6001600160a01b038082166000818152600f602052"}
    found: present in 14,979 bytes
- [ok] active: the partner entry's active byte must be set
    {"bytecode": "0x7561deaf4ecf96dc9f0d50b4136046979acdad3e", "has": "5b805460ff166112a057"}
    found: present in 14,979 bytes
- [ok] partner-sum: each partner entry's weight field is added to a running sum
    {"bytecode": "0x7561deaf4ecf96dc9f0d50b4136046979acdad3e", "has": "600181015461137c9087613724565b955050"}
    found: present in 14,979 bytes
- [ok] rate: rate = the term's base field plus the sum times the term's bonus field, divided by 1e18
    {"bytecode": "0x7561deaf4ecf96dc9f0d50b4136046979acdad3e", "has": "87600201548961220291906137d3565b61220c9190613808565b876001015461221b9190613724"}
    found: present in 14,979 bytes
- [ok] term-config: the term settings are keyed by the number of years in the slot-0x10 map
    {"bytecode": "0x7561deaf4ecf96dc9f0d50b4136046979acdad3e", "has": "60ff83166000818152601060205260408120"}
    found: present in 14,979 bytes
- [ok] dispatch: selector 0xe0fdb1c0's body jumps to the owner check at 0x1bb4
    {"bytecode": "0x7561deaf4ecf96dc9f0d50b4136046979acdad3e", "has": "61029f6107b43660046135fe565b611bb456"}
    found: present in 14,979 bytes
- [ok] ownercheck: at 0x1bb4 the caller must equal the owner in slot 0
    {"bytecode": "0x7561deaf4ecf96dc9f0d50b4136046979acdad3e", "has": "5b6000546001600160a01b03163314611bde57"}
    found: present in 14,979 bytes
- [ok] register: the owner-only function writes a partner entry and its active flag into the map at slot 15
    {"bytecode": "0x7561deaf4ecf96dc9f0d50b4136046979acdad3e", "has": "6000928352600f8652969091208551815460ff1916901515178155"}
    found: present in 14,979 bytes
- [ok] owner: the owner
    {"call": "0x7561deaf4ecf96dc9f0d50b4136046979acdad3e", "fn": "owner()(address)", "is": "0x627282925bc2bafc5e58d07adefd02306f3e7ca0"}
    found: 0x627282925bc2bafc5e58d07adefd02306f3e7ca0
- [ok] owner-eoa: the owner is a plain account that can call
    {"code": "0x627282925bc2bafc5e58d07adefd02306f3e7ca0", "is": "empty"}
    found: empty, 0 bytes
- [ok] stakeflag: stake requires the low byte of slot 7 to be set
    {"bytecode": "0x7561deaf4ecf96dc9f0d50b4136046979acdad3e", "has": "60075460009060ff161515600114610f"}
    found: present in 14,979 bytes
- [ok] stakeopen: the staking flag is set and the token is 0xf1ca9cb7...; symbol AVINOC, 18 decimals
    {"storage": "0x7561deaf4ecf96dc9f0d50b4136046979acdad3e", "slot": "0x7", "is": "0x0000000000000000000000f1ca9cb74685755965c7458528a36934df52a3ef01"}
    found: 0x0000000000000000000000f1ca9cb74685755965c7458528a36934df52a3ef01
- [ok] partner-seen: the partner recovered in the window is registered active at the block
    {"storage": "0x7561deaf4ecf96dc9f0d50b4136046979acdad3e", "slot": "0x227706fbafde6ecaa926042dcd44a1e89cd5fb9c57cb0cdb92e4902342efea81", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
