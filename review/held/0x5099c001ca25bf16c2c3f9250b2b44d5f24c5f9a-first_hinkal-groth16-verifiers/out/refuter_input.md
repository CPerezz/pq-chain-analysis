# The author proposes: question



Questions:
- Which Hinkal contract calls this verifier? Each pool's VerifierFacade calls verifyProof(a,b,c,uint256[],verifierId) on a wrapper registered in verifierMap, and the wrapper holds its Groth16 verifier as an immutable. At the block, the ten internal-transfer entries (externalActionId 0; dimensions (1,2,1), (1,2,2), (2,2,1), (2,2,2), (3,2,1)) of pools 0x25e5e82f and 0x7cb60446 point to wrappers whose code does not hold 0x5099c001ca25bf16c2c3f9250b2b44d5f24c5f9a (checks m1-m10, w1-w10). Still open: the external-action entries (externalActionMap(0..128) is empty on both pools, so their ids are not small integers) and pool 0x2ea81946 (no entry for those ids; externalActionMap is not public there). Please read VerifierRegistered(uint256,address) and VerifierRemoved(uint256) logs of 0x25e5e82f5702a27c3466fe68f14abdbbadfca826, 0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4 and 0x2ea81946ff675d5eb88192144ffc1418fa442e28 up to block 26,438,999: is any entry live at the block whose wrapper holds 0x5099c001ca25bf16c2c3f9250b2b44d5f24c5f9a? If none, this row is not-affected (nothing reaches it; the pools have their own cards). If one, the card is that pool's, and its owner (checks own1-own3) can replace the entry with registerVerifiers. For the rating: the owner of 0x25e5e82f and 0x2ea81946 is a plain account (oc1), and 0x7cb60446's owner is a 6-hour timelock (oc2, delay); who holds the timelock's proposer role needs its RoleGranted logs.
- Calls in the 90 days to the block: 0 transactions to 0x5099c001ca25bf16c2c3f9250b2b44d5f24c5f9a (dossier use). A registered but idle circuit can still be reached by a forged proof, so this lead does not settle the row alone.

# The author's checks, as run

- [ok] sel: the code exposes a Groth16 verifyProof with 20 public inputs
    {"selector": "0x5099c001ca25bf16c2c3f9250b2b44d5f24c5f9a", "fn": "verifyProof(uint256[2],uint256[2][2],uint256[2],uint256[20])"}
    found: 0xe56ac42f present
- [ok] pair: the code calls the BN254 pairing precompile
    {"bytecode": "0x5099c001ca25bf16c2c3f9250b2b44d5f24c5f9a", "has": "60086107d05a03fa"}
    found: present in 3,164 bytes
- [ok] map: the pool calls the verifier registered in verifierMap with a dynamic input array and the id
    {"source": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "file": "contracts/VerifierFacade.sol", "line": 57, "has": "return verifier.verifyProof(a, b, c, input, verifierId);"}
    found: contracts/VerifierFacade.sol lines 57-57: return verifier.verifyProof(a, b, c, input, verifierId);
- [ok] reg: registerVerifiers (owner only) sets the verifier for each id
    {"source": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "file": "contracts/VerifierFacade.sol", "lines": [13, 20], "has": "verifierMap[verifierIds[i]] = IVerifier(verifierAddresses[i]);"}
    found: contracts/VerifierFacade.sol lines 13-20: function registerVerifiers( uint256[] calldata verifierIds, address[] calldata verifierAddresses ) external onlyOwner { 
- [ok] own1: owner of pool 0x25e5e82f at the block
    {"call": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "fn": "owner()(address)", "is": "0xbdc77a0c69f13207acb70a6981cad60b4c1d1942"}
    found: 0xbdc77a0c69f13207acb70a6981cad60b4c1d1942
- [ok] own2: owner of pool 0x7cb60446 at the block
    {"call": "0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4", "fn": "owner()(address)", "is": "0xf04310839973454155d9886a4023451f8d3db7d0"}
    found: 0xf04310839973454155d9886a4023451f8d3db7d0
- [ok] own3: owner of pool 0x2ea81946 at the block
    {"call": "0x2ea81946ff675d5eb88192144ffc1418fa442e28", "fn": "owner()(address)", "is": "0xbdc77a0c69f13207acb70a6981cad60b4c1d1942"}
    found: 0xbdc77a0c69f13207acb70a6981cad60b4c1d1942
- [ok] m1: the pool's verifier for dimensions (1,2,1) with no external action is the wrapper 0x163fe0b047ef9b4553e2aff620ae3020883dfec5
    {"call": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "fn": "verifierMap(uint256)(address)", "args": ["113235432366137097576784838278304646675585008717431126952753097855548891397424"], "is": "0x163fe0b047ef9b4553e2aff620ae3020883dfec5"}
    found: 0x163fe0b047ef9b4553e2aff620ae3020883dfec5
- [ok] w1: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x163fe0b047ef9b4553e2aff620ae3020883dfec5", "has": "5099c001ca25bf16c2c3f9250b2b44d5f24c5f9a", "absent": true}
    found: absent in 1,325 bytes
- [ok] m2: the pool's verifier for dimensions (1,2,2) with no external action is the wrapper 0x3fa29a7fdf8760b76a0339af08d4c093f9db0914
    {"call": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "fn": "verifierMap(uint256)(address)", "args": ["114816034010678649100224539173311403568002550090029791227527036010242588775295"], "is": "0x3fa29a7fdf8760b76a0339af08d4c093f9db0914"}
    found: 0x3fa29a7fdf8760b76a0339af08d4c093f9db0914
- [ok] w2: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x3fa29a7fdf8760b76a0339af08d4c093f9db0914", "has": "5099c001ca25bf16c2c3f9250b2b44d5f24c5f9a", "absent": true}
    found: absent in 1,325 bytes
- [ok] m3: the pool's verifier for dimensions (2,2,1) with no external action is the wrapper 0x4d890d7fee7afb55f7c1708f648a3c28489f528b
    {"call": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "fn": "verifierMap(uint256)(address)", "args": ["65002729983274535931726492283489875068040093845417924120871733146030075867228"], "is": "0x4d890d7fee7afb55f7c1708f648a3c28489f528b"}
    found: 0x4d890d7fee7afb55f7c1708f648a3c28489f528b
- [ok] w3: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x4d890d7fee7afb55f7c1708f648a3c28489f528b", "has": "5099c001ca25bf16c2c3f9250b2b44d5f24c5f9a", "absent": true}
    found: absent in 1,325 bytes
- [ok] m4: the pool's verifier for dimensions (2,2,2) with no external action is the wrapper 0x761adc492967aad108c2e55bc5692266c439070a
    {"call": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "fn": "verifierMap(uint256)(address)", "args": ["107363094267104149426148855052960205698708604449056120969091738484631712768217"], "is": "0x761adc492967aad108c2e55bc5692266c439070a"}
    found: 0x761adc492967aad108c2e55bc5692266c439070a
- [ok] w4: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x761adc492967aad108c2e55bc5692266c439070a", "has": "5099c001ca25bf16c2c3f9250b2b44d5f24c5f9a", "absent": true}
    found: absent in 1,325 bytes
- [ok] m5: the pool's verifier for dimensions (3,2,1) with no external action is the wrapper 0x50ca9296178aafb4a82ff4c08f0afb9917f965d4
    {"call": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "fn": "verifierMap(uint256)(address)", "args": ["80925432995885397715009230442445343425862897262643006810575918230907041543654"], "is": "0x50ca9296178aafb4a82ff4c08f0afb9917f965d4"}
    found: 0x50ca9296178aafb4a82ff4c08f0afb9917f965d4
- [ok] w5: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x50ca9296178aafb4a82ff4c08f0afb9917f965d4", "has": "5099c001ca25bf16c2c3f9250b2b44d5f24c5f9a", "absent": true}
    found: absent in 1,325 bytes
- [ok] m6: the pool's verifier for dimensions (1,2,1) with no external action is the wrapper 0x8c16d510bd236479bc4a61819599338bebe26c36
    {"call": "0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4", "fn": "verifierMap(uint256)(address)", "args": ["113235432366137097576784838278304646675585008717431126952753097855548891397424"], "is": "0x8c16d510bd236479bc4a61819599338bebe26c36"}
    found: 0x8c16d510bd236479bc4a61819599338bebe26c36
- [ok] w6: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x8c16d510bd236479bc4a61819599338bebe26c36", "has": "5099c001ca25bf16c2c3f9250b2b44d5f24c5f9a", "absent": true}
    found: absent in 1,411 bytes
- [ok] m7: the pool's verifier for dimensions (1,2,2) with no external action is the wrapper 0xd7d9ebedb36c80265b83fc69a83134c90352a091
    {"call": "0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4", "fn": "verifierMap(uint256)(address)", "args": ["114816034010678649100224539173311403568002550090029791227527036010242588775295"], "is": "0xd7d9ebedb36c80265b83fc69a83134c90352a091"}
    found: 0xd7d9ebedb36c80265b83fc69a83134c90352a091
- [ok] w7: that wrapper's code does not hold this verifier's address
    {"bytecode": "0xd7d9ebedb36c80265b83fc69a83134c90352a091", "has": "5099c001ca25bf16c2c3f9250b2b44d5f24c5f9a", "absent": true}
    found: absent in 1,411 bytes
- [ok] m8: the pool's verifier for dimensions (2,2,1) with no external action is the wrapper 0x3ad4aa1cf04a6f36f98ffccc2ce63b2736b01c69
    {"call": "0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4", "fn": "verifierMap(uint256)(address)", "args": ["65002729983274535931726492283489875068040093845417924120871733146030075867228"], "is": "0x3ad4aa1cf04a6f36f98ffccc2ce63b2736b01c69"}
    found: 0x3ad4aa1cf04a6f36f98ffccc2ce63b2736b01c69
- [ok] w8: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x3ad4aa1cf04a6f36f98ffccc2ce63b2736b01c69", "has": "5099c001ca25bf16c2c3f9250b2b44d5f24c5f9a", "absent": true}
    found: absent in 1,411 bytes
- [ok] m9: the pool's verifier for dimensions (2,2,2) with no external action is the wrapper 0x27b498b9d7c97cd26501551cb20b1535b0dfe0a8
    {"call": "0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4", "fn": "verifierMap(uint256)(address)", "args": ["107363094267104149426148855052960205698708604449056120969091738484631712768217"], "is": "0x27b498b9d7c97cd26501551cb20b1535b0dfe0a8"}
    found: 0x27b498b9d7c97cd26501551cb20b1535b0dfe0a8
- [ok] w9: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x27b498b9d7c97cd26501551cb20b1535b0dfe0a8", "has": "5099c001ca25bf16c2c3f9250b2b44d5f24c5f9a", "absent": true}
    found: absent in 1,411 bytes
- [ok] m10: the pool's verifier for dimensions (3,2,1) with no external action is the wrapper 0x7b5df2116a6835ae5f151e5528d86c5426f854d5
    {"call": "0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4", "fn": "verifierMap(uint256)(address)", "args": ["80925432995885397715009230442445343425862897262643006810575918230907041543654"], "is": "0x7b5df2116a6835ae5f151e5528d86c5426f854d5"}
    found: 0x7b5df2116a6835ae5f151e5528d86c5426f854d5
- [ok] w10: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x7b5df2116a6835ae5f151e5528d86c5426f854d5", "has": "5099c001ca25bf16c2c3f9250b2b44d5f24c5f9a", "absent": true}
    found: absent in 1,411 bytes
- [ok] oc1: the owner of pools 0x25e5e82f and 0x2ea81946 is a plain account (no code)
    {"code": "0xbdc77a0c69f13207acb70a6981cad60b4c1d1942", "is": "empty"}
    found: empty, 0 bytes
- [ok] oc2: the owner of pool 0x7cb60446 is a contract
    {"code": "0xf04310839973454155d9886a4023451f8d3db7d0", "is": "contract"}
    found: contract, 8,260 bytes
- [ok] delay: that owner answers getMinDelay with 21,600 seconds (a timelock with a 6-hour delay)
    {"call": "0xf04310839973454155d9886a4023451f8d3db7d0", "fn": "getMinDelay()(uint256)", "is": "21600"}
    found: 21600
