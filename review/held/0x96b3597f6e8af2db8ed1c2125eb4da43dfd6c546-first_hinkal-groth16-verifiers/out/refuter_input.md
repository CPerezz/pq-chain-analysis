# The author proposes: question



Questions:
- Which Hinkal contract calls this verifier, if any? Each pool's VerifierFacade calls verifyProof(a,b,c,uint256[],verifierId) on a wrapper registered in verifierMap (map, reg); the wrapper holds its Groth16 verifier as an immutable. At the block, none of the 17 wrappers registered in the entries read so far holds 0x96b3597f6e8af2db8ed1c2125eb4da43dfd6c546 in its code: the internal-transfer entries (1,2,1), (1,2,2), (2,2,1), (2,2,2), (3,2,1) and (4,2,1) of pools 0x25e5e82f and 0x7cb60446 (m1-m12, w1-w10, n1-n2), their OneInch entries (x1, m13-m18, n3-n5), and both entries of pool 0x2ea81946 found in storage slot 5 (s1, s2, n6, n7). Other external-action ids are hashes of names and stay unknown. Please read VerifierRegistered(uint256,address) and VerifierRemoved events of pools 0x25e5e82f5702a27c3466fe68f14abdbbadfca826, 0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4 and 0x2ea81946ff675d5eb88192144ffc1418fa442e28 up to block 26,438,999, and list every wrapper still registered whose code holds this address. If one is reached in a pool owned by the plain account 0xbdc77a0c69f13207acb70a6981cad60b4c1d1942 (oc1), the rating is LOW (one owner can re-register the id); for pool 0x7cb60446 the owner is a timelock with a 6-hour delay (oc2, delay), whose proposers need reading.
- Calls in the 90 days to the block: 0 transactions to this verifier (dossier use). An idle but registered circuit can still be reached by a forged proof, so this lead does not settle the row alone.

# The author's checks, as run

- [ok] sel: the code exposes a Groth16 verifyProof with 29 public inputs
    {"selector": "0x96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "fn": "verifyProof(uint256[2],uint256[2][2],uint256[2],uint256[29])"}
    found: 0x54b8a146 present
- [ok] pair: the code calls the BN254 pairing precompile
    {"bytecode": "0x96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "has": "60086107d05a03fa"}
    found: present in 4,016 bytes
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
    {"bytecode": "0x163fe0b047ef9b4553e2aff620ae3020883dfec5", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,325 bytes
- [ok] m2: the pool's verifier for dimensions (1,2,2) with no external action is the wrapper 0x3fa29a7fdf8760b76a0339af08d4c093f9db0914
    {"call": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "fn": "verifierMap(uint256)(address)", "args": ["114816034010678649100224539173311403568002550090029791227527036010242588775295"], "is": "0x3fa29a7fdf8760b76a0339af08d4c093f9db0914"}
    found: 0x3fa29a7fdf8760b76a0339af08d4c093f9db0914
- [ok] w2: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x3fa29a7fdf8760b76a0339af08d4c093f9db0914", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,325 bytes
- [ok] m3: the pool's verifier for dimensions (2,2,1) with no external action is the wrapper 0x4d890d7fee7afb55f7c1708f648a3c28489f528b
    {"call": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "fn": "verifierMap(uint256)(address)", "args": ["65002729983274535931726492283489875068040093845417924120871733146030075867228"], "is": "0x4d890d7fee7afb55f7c1708f648a3c28489f528b"}
    found: 0x4d890d7fee7afb55f7c1708f648a3c28489f528b
- [ok] w3: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x4d890d7fee7afb55f7c1708f648a3c28489f528b", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,325 bytes
- [ok] m4: the pool's verifier for dimensions (2,2,2) with no external action is the wrapper 0x761adc492967aad108c2e55bc5692266c439070a
    {"call": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "fn": "verifierMap(uint256)(address)", "args": ["107363094267104149426148855052960205698708604449056120969091738484631712768217"], "is": "0x761adc492967aad108c2e55bc5692266c439070a"}
    found: 0x761adc492967aad108c2e55bc5692266c439070a
- [ok] w4: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x761adc492967aad108c2e55bc5692266c439070a", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,325 bytes
- [ok] m5: the pool's verifier for dimensions (3,2,1) with no external action is the wrapper 0x50ca9296178aafb4a82ff4c08f0afb9917f965d4
    {"call": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "fn": "verifierMap(uint256)(address)", "args": ["80925432995885397715009230442445343425862897262643006810575918230907041543654"], "is": "0x50ca9296178aafb4a82ff4c08f0afb9917f965d4"}
    found: 0x50ca9296178aafb4a82ff4c08f0afb9917f965d4
- [ok] w5: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x50ca9296178aafb4a82ff4c08f0afb9917f965d4", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,325 bytes
- [ok] m6: the pool's verifier for dimensions (1,2,1) with no external action is the wrapper 0x8c16d510bd236479bc4a61819599338bebe26c36
    {"call": "0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4", "fn": "verifierMap(uint256)(address)", "args": ["113235432366137097576784838278304646675585008717431126952753097855548891397424"], "is": "0x8c16d510bd236479bc4a61819599338bebe26c36"}
    found: 0x8c16d510bd236479bc4a61819599338bebe26c36
- [ok] w6: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x8c16d510bd236479bc4a61819599338bebe26c36", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,411 bytes
- [ok] m7: the pool's verifier for dimensions (1,2,2) with no external action is the wrapper 0xd7d9ebedb36c80265b83fc69a83134c90352a091
    {"call": "0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4", "fn": "verifierMap(uint256)(address)", "args": ["114816034010678649100224539173311403568002550090029791227527036010242588775295"], "is": "0xd7d9ebedb36c80265b83fc69a83134c90352a091"}
    found: 0xd7d9ebedb36c80265b83fc69a83134c90352a091
- [ok] w7: that wrapper's code does not hold this verifier's address
    {"bytecode": "0xd7d9ebedb36c80265b83fc69a83134c90352a091", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,411 bytes
- [ok] m8: the pool's verifier for dimensions (2,2,1) with no external action is the wrapper 0x3ad4aa1cf04a6f36f98ffccc2ce63b2736b01c69
    {"call": "0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4", "fn": "verifierMap(uint256)(address)", "args": ["65002729983274535931726492283489875068040093845417924120871733146030075867228"], "is": "0x3ad4aa1cf04a6f36f98ffccc2ce63b2736b01c69"}
    found: 0x3ad4aa1cf04a6f36f98ffccc2ce63b2736b01c69
- [ok] w8: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x3ad4aa1cf04a6f36f98ffccc2ce63b2736b01c69", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,411 bytes
- [ok] m9: the pool's verifier for dimensions (2,2,2) with no external action is the wrapper 0x27b498b9d7c97cd26501551cb20b1535b0dfe0a8
    {"call": "0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4", "fn": "verifierMap(uint256)(address)", "args": ["107363094267104149426148855052960205698708604449056120969091738484631712768217"], "is": "0x27b498b9d7c97cd26501551cb20b1535b0dfe0a8"}
    found: 0x27b498b9d7c97cd26501551cb20b1535b0dfe0a8
- [ok] w9: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x27b498b9d7c97cd26501551cb20b1535b0dfe0a8", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,411 bytes
- [ok] m10: the pool's verifier for dimensions (3,2,1) with no external action is the wrapper 0x7b5df2116a6835ae5f151e5528d86c5426f854d5
    {"call": "0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4", "fn": "verifierMap(uint256)(address)", "args": ["80925432995885397715009230442445343425862897262643006810575918230907041543654"], "is": "0x7b5df2116a6835ae5f151e5528d86c5426f854d5"}
    found: 0x7b5df2116a6835ae5f151e5528d86c5426f854d5
- [ok] w10: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x7b5df2116a6835ae5f151e5528d86c5426f854d5", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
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
- [ok] x1: pool 0x25e5e82f registers an external action under id keccak256('OneInch'): action ids are hashes of names, not small integers
    {"call": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "fn": "externalActionMap(uint256)(address)", "args": ["19309377417267154640850388027915867731328449801816191993710688653992453312627"], "is": "0x90267e75f1f323f4ba6f1064c7aca3c59e8b3f21"}
    found: 0x90267e75f1f323f4ba6f1064c7aca3c59e8b3f21
- [ok] m11: pool 0x25e5e82f verifier for dimensions (4, 2, 1) with external action none
    {"call": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "fn": "verifierMap(uint256)(address)", "args": ["30868773906664794459581232694463528190790395040570972120678898263387030497621"], "is": "0xac725485767aaeb1ad3c13f5a5e32fee042dc838"}
    found: 0xac725485767aaeb1ad3c13f5a5e32fee042dc838
- [ok] m12: pool 0x7cb60446 verifier for dimensions (4, 2, 1) with external action none
    {"call": "0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4", "fn": "verifierMap(uint256)(address)", "args": ["30868773906664794459581232694463528190790395040570972120678898263387030497621"], "is": "0x5a9411e5f21e6c970773ff708f931ee2cd12be43"}
    found: 0x5a9411e5f21e6c970773ff708f931ee2cd12be43
- [ok] m13: pool 0x25e5e82f verifier for dimensions (1, 2, 1) with external action OneInch
    {"call": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "fn": "verifierMap(uint256)(address)", "args": ["67045111242969209821783501959848846528993926692022889702020552031182897663667"], "is": "0x163fe0b047ef9b4553e2aff620ae3020883dfec5"}
    found: 0x163fe0b047ef9b4553e2aff620ae3020883dfec5
- [ok] m14: pool 0x25e5e82f verifier for dimensions (2, 2, 1) with external action OneInch
    {"call": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "fn": "verifierMap(uint256)(address)", "args": ["42206156687335185323517661295297666273183286366551235035678727730554446624404"], "is": "0x4d890d7fee7afb55f7c1708f648a3c28489f528b"}
    found: 0x4d890d7fee7afb55f7c1708f648a3c28489f528b
- [ok] m15: pool 0x25e5e82f verifier for dimensions (3, 2, 1) with external action OneInch
    {"call": "0x25e5e82f5702a27c3466fe68f14abdbbadfca826", "fn": "verifierMap(uint256)(address)", "args": ["39380875819361104139440914379603896174415862454059585039186511450618696673474"], "is": "0x50ca9296178aafb4a82ff4c08f0afb9917f965d4"}
    found: 0x50ca9296178aafb4a82ff4c08f0afb9917f965d4
- [ok] m16: pool 0x7cb60446 verifier for dimensions (1, 2, 1) with external action OneInch
    {"call": "0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4", "fn": "verifierMap(uint256)(address)", "args": ["67045111242969209821783501959848846528993926692022889702020552031182897663667"], "is": "0x3b98ca90b01fd48e6cd072ba25189bd065bdab21"}
    found: 0x3b98ca90b01fd48e6cd072ba25189bd065bdab21
- [ok] m17: pool 0x7cb60446 verifier for dimensions (2, 2, 1) with external action OneInch
    {"call": "0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4", "fn": "verifierMap(uint256)(address)", "args": ["42206156687335185323517661295297666273183286366551235035678727730554446624404"], "is": "0xec138727d8779e61054dd5dfe158b77b6ef28702"}
    found: 0xec138727d8779e61054dd5dfe158b77b6ef28702
- [ok] m18: pool 0x7cb60446 verifier for dimensions (3, 2, 1) with external action OneInch
    {"call": "0x7cb60446d7635c68edf1c568cac74a1f98c1cfa4", "fn": "verifierMap(uint256)(address)", "args": ["39380875819361104139440914379603896174415862454059585039186511450618696673474"], "is": "0xf7a8bb4a259b5974dc0a72f251c41d9e98d333ee"}
    found: 0xf7a8bb4a259b5974dc0a72f251c41d9e98d333ee
- [ok] r1: pool 0x2ea81946 has no public verifierMap getter (the mapping is internal), so a revert there says nothing about its entries
    {"call": "0x2ea81946ff675d5eb88192144ffc1418fa442e28", "fn": "verifierMap(uint256)(address)", "args": ["113235432366137097576784838278304646675585008717431126952753097855548891397424"], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] s1: pool 0x2ea81946 verifierMap (slot 5) for dimensions (1, 2, 1) with external action none
    {"storage": "0x2ea81946ff675d5eb88192144ffc1418fa442e28", "slot": "0xceb86123c1e630c68dc24da72aaa895da02230584f81ad4f7609b70cc7168ba6", "is": "0xe0f73f575d8194ae3083a95c487c59316d373da1"}
    found: 0x000000000000000000000000e0f73f575d8194ae3083a95c487c59316d373da1
- [ok] s2: pool 0x2ea81946 verifierMap (slot 5) for dimensions (2, 2, 1) with external action OneInch
    {"storage": "0x2ea81946ff675d5eb88192144ffc1418fa442e28", "slot": "0x66a76b41f93b4decbb6ad703b5366aec603de83e1a2f85587c669b1ce7cad42a", "is": "0xfd19cd09e91eb1d8b62fc0e4473cd359f4edd503"}
    found: 0x000000000000000000000000fd19cd09e91eb1d8b62fc0e4473cd359f4edd503
- [ok] n1: that wrapper's code does not hold this verifier's address
    {"bytecode": "0xac725485767aaeb1ad3c13f5a5e32fee042dc838", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,325 bytes
- [ok] n2: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x5a9411e5f21e6c970773ff708f931ee2cd12be43", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,411 bytes
- [ok] n3: that wrapper's code does not hold this verifier's address
    {"bytecode": "0x3b98ca90b01fd48e6cd072ba25189bd065bdab21", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,325 bytes
- [ok] n4: that wrapper's code does not hold this verifier's address
    {"bytecode": "0xec138727d8779e61054dd5dfe158b77b6ef28702", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,325 bytes
- [ok] n5: that wrapper's code does not hold this verifier's address
    {"bytecode": "0xf7a8bb4a259b5974dc0a72f251c41d9e98d333ee", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,325 bytes
- [ok] n6: that wrapper's code does not hold this verifier's address
    {"bytecode": "0xe0f73f575d8194ae3083a95c487c59316d373da1", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,358 bytes
- [ok] n7: that wrapper's code does not hold this verifier's address
    {"bytecode": "0xfd19cd09e91eb1d8b62fc0e4473cd359f4edd503", "has": "96b3597f6e8af2db8ed1c2125eb4da43dfd6c546", "absent": true}
    found: absent in 1,358 bytes
