-- Reward system created by luanluciano93 for TFS 0.4, function adapted by Mateus Roberto for TFS 1.3+ using RevScripts.

REWARDCHEST = {
    rewardBagId = 2595,
    formula = {hit = 3, block = 1, support = 9},
    storageExhaust = 60000,
    town_id = 1,
    bosses = {
        ["iglan boss rei"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
         
            storage = 65479,
        },
     
        ["iglan boss rainha"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
         
            storage = 65480,
        },
     
        ["goshnars megalomania"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
         
            storage = 65481,
        },
        ["neutral deepling warrior"] = --- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
         
            storage = 65482,
        },
        ["soul sphere"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65483,
        },
		["goshnars hatred"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65484,
        },
		["aspect of power"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65485,
        },
		["braindeath"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65486,
        },
		["hellflayer"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65487,
        },
		["the baron from below"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65488,
        },
		["goshnars cruelty"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65489,
        },
		["goshnars greed"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65490,
        },
		["iglan boss principe"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65491,
        },
		["a greedy eye"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65492,
        },
		["lord azaram"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65493,
        },
		["goshnar's hatred"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65494,
        },
		["goshnar's malice"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65495,
        },
		["goshnar's spite"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65496,
        },
		["the dread maiden"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65497,
        },
		["goshnar's greed"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65498,
        },
		["furious scorpion"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65499,
        },
	    ["count vlarkorth"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65500,
        },
		["the unwelcome"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65501,
        },
		["the pale worm"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65502,
        },
		["the fear feaster"] = -- the boss's entire name in lower case.
        {
            common = {
                {2160, 100, 100}, -- dinheiro
                {2158, 1, 100}, -- blue gem
                {2156, 1, 100}, -- red gem
                {2155, 1, 100}, -- green gem
                {2154, 1, 100}, -- yellow gem
                {2153, 1, 100}, -- violet gem
            },

            semiRare = {
                {9020, 15, 100}, -- event coins
                {7440, 1, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 1, 100}, -- dodge
				{2346, 1, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 1, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 20, 100}, -- gold ingot
            },

            rare = {
			    {9020, 50, 100}, -- event coins
                {7440, 2, 100}, -- exp potion
                {2160, 100, 100}, -- dinheiro
                {56728, 3, 100}, -- dodge
				{2346, 2, 100}, -- stamina
				{9693, 1, 100}, -- addon doll
                {56727, 3, 100}, -- critical
                {2346, 1, 100}, -- stamina
                {9693, 1, 100}, -- addon doll
                {9971, 50, 100}, -- gold ingot

            },

            veryRare = {
                {55626, 1, 100}, -- robe of the ice queen
				{28388, 1, 100}, -- stamina infinita
                {55627, 1, 100}, -- ruthless axe
                {55628, 1, 100}, -- oceanborn leviathan armor
                {55643, 1, 100}, -- thunder hammer
                {55652, 1, 100}, -- golden boots
                {7455, 1, 100}, -- mythril axe
            },
         
            always = {
                {2148, 90, 100}, -- gold coin
				{9020, 15, 100}, -- event coins
                {6500, 9, 100}, -- demonic essence
				{9020, 3, 100}, -- event coins
                {2177, 1, 100}, -- life crystal
                {2214, 1, 100}, -- ring of healing
            },
            storage = 65503,
        },
    }
}