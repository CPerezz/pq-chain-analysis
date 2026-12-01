# The author proposes: not-affected

The 3,000-gas recovery runs only on the two signed purchase functions, and every purchase reverts unless the time is before the sale end stored in slot 5 (2019-09-13). The code writes only slots 0, 1, 10 and 11, so nothing can move the end time, and the path is closed for good.

# The author's checks, as run

- [ok] gas: the recovery is a STATICCALL to address 1 with a fixed 3,000 gas
    {"bytecode": "0xbe07ffc1f34479f38c6cc1fc04dbc665a23b25cf", "has": "6001610bb8fa"}
    found: present in 4,191 bytes
- [ok] gate: the purchase gate compares the time with the end slot (base + 1)
    {"bytecode": "0xbe07ffc1f34479f38c6cc1fc04dbc665a23b25cf", "has": "866001015442"}
    found: present in 4,191 bytes
- [ok] start: the sale start is 2019-09-11 04:30 UTC
    {"storage": "0xbe07ffc1f34479f38c6cc1fc04dbc665a23b25cf", "slot": "0x4", "is": "0x000000000000000000000000000000000000000000000000000000005d787848"}
    found: 0x000000000000000000000000000000000000000000000000000000005d787848
- [ok] end: the sale end is 2019-09-13
    {"storage": "0xbe07ffc1f34479f38c6cc1fc04dbc665a23b25cf", "slot": "0x5", "is": "0x000000000000000000000000000000000000000000000000000000005d7b1440"}
    found: 0x000000000000000000000000000000000000000000000000000000005d7b1440
- [ok] flag: the sale flag is set; only the time gate closes the path
    {"storage": "0xbe07ffc1f34479f38c6cc1fc04dbc665a23b25cf", "slot": "0xb", "is": "0x0000000000000000000000000000000000000000000000000000000000000001"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
