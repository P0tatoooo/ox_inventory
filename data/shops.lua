-- Bulletproof vests: label and picture from MyCity_CoreV2's catalogue
-- (Data/bulletproofvests.json, edited from MyCity_AdminMenu > Gilets pare-balles),
-- for the shop grid. The vest bought gets them again from CoreV2's createItem hook.
-- At server start CoreV2 is not up yet: its file is read directly, and a photo is
-- used when its file is there (CoreV2 serves what was there when it started).
local vestCatalogue

local function Vest(vestType)
    if IsDuplicityVersion() and GetResourceState('MyCity_CoreV2') == 'started' then
        local ok, metadata = pcall(function()
            return exports.MyCity_CoreV2:BulletproofVestMetadata(vestType)
        end)
        if ok and type(metadata) == 'table' then return metadata end
    end

    if not vestCatalogue then
        vestCatalogue = {}
        local ok, list = pcall(json.decode, LoadResourceFile('MyCity_CoreV2', 'Data/bulletproofvests.json') or '')
        for _, vest in ipairs(ok and type(list) == 'table' and list or {}) do
            vestCatalogue[vest.id] = vest
        end
    end

    local metadata = { bulletproofvesttype = vestType }
    local vest = vestCatalogue[vestType]
    if not vest then return metadata end

    metadata.label = vest.label
    local root = vest.photo and IsDuplicityVersion() and GetResourcePath('MyCity_CoreV2')
    local file = root and io.open(('%s/Html/img/bulletproof/%d.webp'):format(root, vestType), 'rb')
    if file then
        file:close()
        metadata.imageurl = ('https://cfx-nui-MyCity_CoreV2/Html/img/bulletproof/%d.webp?v=%d'):format(vestType, vest.photo)
    else
        metadata.image = vest.image
    end
    return metadata
end

return {
    DigitalDen = {
		name = 'Digital Den',
		--[[blip = {
			id = 93, colour = 69, scale = 0.8
		},]] inventory = {
			{ name = 'phone', price = 100 },
			{ name = 'radio', price = 500 },
			{ name = 'camera', price = 500 },
			{ name = 'photopaper', price = 3 }
		}, locations = {
			vector3(-87.9641, 31.80348, 71.9517)

		}, targets = {
			--{ loc = vector3(-90.90401, 25.78275, 71.95428), length = 0.5, width = 0.5, heading = 96.0, minZ = 71.5, maxZ = 72.5, distance = 1.5 },
		}
	},

	-- `General` (Supérette) retirée : les supérettes et leur boutique sont
	-- maintenant tenues par MyCity_CoreV2 (table `mycity_stores`), qui enregistre
	-- la boutique `Superette` avec la position de chaque vendeur.

	--[[Ammunation = {
		name = 'Ammunation',
		inventory = {
            { name = 'WEAPON_FLASHLIGHT', price = 3000 },
			{ name = 'WEAPON_BAT', price = 3000 },
            { name = 'WEAPON_POOLCUE', price = 3000 },
            { name = 'WEAPON_CROWBAR', price = 3500 },
            { name = 'WEAPON_WRENCH', price = 3500 },
            { name = 'WEAPON_KNUCKLE', price = 4000 },
            { name = 'WEAPON_KATANA', price = 4000 },
            { name = 'WEAPON_HUNTINGRIFLE', price = 5000 },
            { name = 'WEAPON_FLARE', price = 5000 },
		}, locations = {
			vec3(812.953857, -2155.239502, 29.616821),
            vec3(1697.947266, 3757.397705, 34.688599),
            vec3(-326.268127, 6081.323242, 31.453491),
            vec3(246.936264, -51.362637, 69.938477),
            vec3(18.553848, -1108.180176, 29.785400),
            vec3(2564.835205, 298.813202, 108.726685),
            vec3(-1112.610962, 2697.283447, 18.546509),
            vec3(841.186829, -1028.967041, 28.184570),
		}, targets = {
		}
	},]]

    MCEventShop = {
		name = 'MC Event',
		groups = {mcevent = 0},
		--[[blip = {
			id = 110, colour = 84, scale = 0.8
		},]] inventory = {
            { name = 'cone', price = 0, grade = 1},
			{ name = 'barrier', price = 0, grade = 1},
			{ name = 'gazebotent', price = 0, grade = 1},
			{ name = 'worklight', price = 0, grade = 1},
			{ name = 'djstand', price = 0, grade = 1},
			{ name = 'bigspeakers', price = 0, grade = 1},
			{ name = 'ropebarrier', price = 0, grade = 1},
			{ name = 'redcarpet', price = 0, grade = 1},
			{ name = 'poster', price = 0, grade = 1},
			{ name = 'posterremover', price = 0, grade = 1},
			{ name = 'rccar', price = 0, grade = 1},
		}, locations = {
			vec3(-74.887909, -822.527466, 84.564087),
		}, targets = {
			--{ loc = vec3(453.21, -980.03, 30.68), length = 0.5, width = 3.0, heading = 270.0, minZ = 30.5, maxZ = 32.0, distance = 6 }
		}
	},

	-- Placée par MyCity_Police (cibles ox_target, Config.Stations) : il la
	-- redéclare avec ses positions, ox garde donc son contrôle de distance.
	PoliceArmoury = {
		name = 'Armurerie LSPD',
		groups = {
			['police'] = 0,
		},
		--[[blip = {
			id = 110, colour = 84, scale = 0.8
		},]] inventory = {
            {name = 'handcuffs', price = 0, grade = 0},
            {name = 'radio', price = 0, grade = 0},
            {name = 'policebelt', price = 0, grade = 0},
            {name = 'binoculars', price = 0, grade = 0},
            {name = 'metalwand', price = 0, grade = 0},
            {name = 'sprayremover', price = 0, grade = 0},
            {name = 'posterremover', price = 0, grade = 0},
            {name = 'empty_evidence_bag', price = 0, grade = 0},
            
            {name = 'spikestrip', price = 0, grade = 1},
            {name = 'ballistic_shield', price = 0, grade = 1},
            { name = 'cone', price = 0, grade = 1},
			{ name = 'gazebotent', price = 0, grade = 1},
			{ name = 'worklight', price = 0, grade = 1},
			{ name = 'policebarrier', price = 0, grade = 1},
			{ name = 'heavypolicebarrier', price = 0, grade = 1},
			{ name = 'heavypolicebarrier2', price = 0, grade = 1},

            --{name = 'suppressor', price = 0, grade = 2},
            --{name = 'grip', price = 0, grade = 2},
            --{name = 'flashlight', price = 0, grade = 2},
            --{name = 'scope', price = 0, grade = 2},

            --{name = 'llammo', price = 0, grade = 3},
            --{name = 'shotgunammo', price = 0, grade = 3},
            --{name = 'combatpistolclip', price = 0, grade = 2, metadata = {ammoname = 'pistolammo', maxammo = 12, ammocount = 12}},
            --{name = 'heavypistolclip', price = 0, grade = 2, metadata = {ammoname = 'pistolammo', maxammo = 18, ammocount = 18}},
            --{name = 'smgclip', price = 0, grade = 2, metadata = {ammoname = 'smgammo', maxammo = 30, ammocount = 30}},
            --{name = 'extendedsmgclip', price = 0, grade = 2, metadata = {ammoname = 'smgammo', maxammo = 60, ammocount = 60}},
            --{name = 'arclip', price = 0, grade = 2, metadata = {ammoname = 'arammo', maxammo = 30, ammocount = 30}},
            --{name = 'extendedarclip', price = 0, grade = 2, metadata = {ammoname = 'arammo', maxammo = 60, ammocount = 60}},

            {name = 'WEAPON_RADARGUN', price = 0, grade = 1},
			{name = 'WEAPON_PEPPERSPRAY', price = 0, grade = 1},
            {name = 'WEAPON_ANTIDOTE', price = 0, grade = 1},
            --{name = 'WEAPON_FLASHLIGHT', price = 0, grade = 0},
            --{name = 'WEAPON_COLBATON', price = 0, grade = 0},
            --{name = 'WEAPON_STUNGUN', price = 0, grade = 1},
            --{name = 'WEAPON_COMBATPISTOL', price = 0, grade = 2, metadata = { registered = true, serial = 'POL' }},--, license = 'weapon'},
            --{name = 'WEAPON_BEANBAG', price = 0, grade = 3, metadata = { registered = true, serial = 'POL' }},--, license = 'weapon'},
            --{name = 'WEAPON_PUMPSHOTGUN', price = 0, grade = 4, metadata = { registered = true, serial = 'POL' }},--, license = 'weapon'},

            {name = 'bulletproof', grade = 1, metadata = Vest(2), price = 0},
            {name = 'bulletproof', grade = 1, metadata = Vest(3), price = 0},
			{name = 'bulletproof', grade = 1, metadata = Vest(51), price = 0},
            {name = 'bulletproof', grade = 1, metadata = Vest(4), price = 0},
            {name = 'bulletproof', grade = 1, metadata = Vest(8), price = 0},
            {name = 'bulletproof', grade = 1, metadata = Vest(5), price = 0},
            {name = 'bulletproof', grade = 1, metadata = Vest(6), price = 0},
			{name = 'bulletproof', grade = 1, metadata = Vest(50), price = 0},

            --{name = 'WEAPON_HEAVYPISTOL', price = 0, grade = 3, metadata = { registered = true, serial = 'POL' }},--, license = 'weapon'},
            --{name = 'WEAPON_SMG', price = 0, grade = 3, metadata = { registered = true, serial = 'POL' }},--, license = 'weapon'},
            --{name = 'WEAPON_CARBINERIFLE', price = 0, grade = 3, metadata = { registered = true, serial = 'POL' }},--, license = 'weapon'},
            --{name = 'WEAPON_SMOKEGRENADE', price = 0, grade = 3},--, license = 'weapon'},
            {name = 'WEAPON_SMOK2GRENADE', price = 0, grade = 3},--, license = 'weapon'},
            {name = 'WEAPON_FLASHBANG', price = 0, grade = 3},--, license = 'weapon'},
            {name = 'ziptie', price = 0, grade = 3},

			{name = 'parachute', price = 0, grade = 3},
			{name = 'storagescanner', price = 0, grade = 12},

            --{ name = 'airsoftball', price = 0, grade = 7},
            --{name = 'WEAPON_AIRSOFTGLOCK20', price = 0, grade = 7},
            --{name = 'WEAPON_AIRSOFTAK47', price = 0, grade = 7},
            --{name = 'WEAPON_AIRSOFTG36C', price = 0, grade = 7},
            --{name = 'WEAPON_AIRSOFTMP5', price = 0, grade = 7},
            --{name = 'WEAPON_AIRSOFTUZIMICRO', price = 0, grade = 7},
		}
	},

	-- Placée par MyCity_Police (cibles ox_target, Config.Stations) : il la
	-- redéclare avec ses positions, ox garde donc son contrôle de distance.
	SheriffArmoury = {
		name = 'Armurerie BCSO',
		groups = {
			['sheriff'] = 0
		},
		--[[blip = {
			id = 110, colour = 84, scale = 0.8
		},]] inventory = {
            {name = 'handcuffs', price = 0, grade = 0},
            {name = 'radio', price = 0, grade = 0},
            {name = 'policebelt', price = 0, grade = 0},
            {name = 'binoculars', price = 0, grade = 0},
            {name = 'metalwand', price = 0, grade = 0},
            {name = 'sprayremover', price = 0, grade = 0},
            {name = 'posterremover', price = 0, grade = 0},
            {name = 'empty_evidence_bag', price = 0, grade = 0},

            {name = 'spikestrip', price = 0, grade = 1},
            {name = 'ballistic_shield', price = 0, grade = 1},
            { name = 'cone', price = 0, grade = 1},
			{ name = 'gazebotent', price = 0, grade = 1},
			{ name = 'worklight', price = 0, grade = 1},
			{ name = 'policebarrier', price = 0, grade = 1},
			{ name = 'heavypolicebarrier', price = 0, grade = 1},
			{ name = 'heavypolicebarrier2', price = 0, grade = 1},

            {name = 'WEAPON_RADARGUN', price = 0, grade = 1},
			{name = 'WEAPON_PEPPERSPRAY', price = 0, grade = 1},
            {name = 'WEAPON_ANTIDOTE', price = 0, grade = 1},

            {name = 'bulletproof', grade = 1, metadata = Vest(52), price = 0},
			{name = 'bulletproof', grade = 1, metadata = Vest(53), price = 0},
			{name = 'bulletproof', grade = 1, metadata = Vest(54), price = 0},

            --{name = 'WEAPON_SMOKEGRENADE', price = 0, grade = 3},--, license = 'weapon'},
            {name = 'WEAPON_SMOK2GRENADE', price = 0, grade = 3},--, license = 'weapon'},
            {name = 'WEAPON_FLASHBANG', price = 0, grade = 3},--, license = 'weapon'},
            {name = 'ziptie', price = 0, grade = 3},
			{name = 'parachute', price = 0, grade = 3},
			{name = 'storagescanner', price = 0, grade = 8},
		}
	},

	Casino = {
		name = 'Casino',
		groups = {
			['casino'] = 0
		},
		--[[blip = {
			id = 403, colour = 69, scale = 0.8
		},]] inventory = {
			{ name = 'casinochips', price = 0 },
		}, locations = {
			vec3(410.435699, 75.366714, 93.172104),
		}, targets = {

		}
	},

	BoatDealerPrinter = {
		name = 'Photocopieuse',
		groups = {
			['boatdealer'] = 0
		},
		--[[blip = {
			id = 403, colour = 69, scale = 0.8
		},]] inventory = {
			{ name = 'boat_license', price = 0 },
		}, locations = {
			vec3(-806.940674, -1369.542847, 5.167725),
		}, targets = {

		}
	},

    -- Placée par MyCity_Police (cibles ox_target, Config.Printer) : il la
    -- redéclare avec ses positions, ox garde donc son contrôle de distance.
    LSPDPrinter = {
		name = 'Photocopieuse',
		groups = {
			['police'] = 0,
			['sheriff'] = 0,
		},
		--[[blip = {
			id = 403, colour = 69, scale = 0.8
		},]] inventory = {
			{ name = 'id_card', price = 0 },
            { name = 'driver_license', price = 0 },
            { name = 'cc_license', price = 0 },
			{ name = 'cc_license_pro', price = 0 },
			{ name = 'fishing_license', price = 0 },
		}
	},

	Medicine = {
		name = 'EMS',
		groups = {
			['ambulance'] = 0
		},
		--[[blip = {
			id = 403, colour = 69, scale = 0.8
		},]] inventory = {
			{ name = 'firstaidkit', price = 0 },
			{ name = 'bandage', price = 0 },
			{ name = 'painkiller', price = 0 },
			{ name = 'antiinflammatory', price = 0 },
			{ name = 'antibiotic', price = 0 },
            { name = 'antidizziness', price = 0 },
			{ name = 'crutches', price = 0 },
			{ name = 'wheelchair', price = 0 },
			{ name = 'cone', price = 0 },
			{ name = 'barrier', price = 0 },
			{ name = 'gazebotent', price = 0 },
			{ name = 'worklight', price = 0 },
		}, locations = {
			--[[vector3(311.7069, -564.1088, 43.28403),
            vector3(-259.36, 6326.99, 32.43),
            vector3(1826.39, 3683.48, 34.27)]]
		}, targets = {

		}
	},

    GovernmentTickets = {
		name = 'Gouvernement',
		groups = {
			['government'] = 0
		},
		--[[blip = {
			id = 403, colour = 69, scale = 0.8
		},]] inventory = {
			--{ name = 'taxiticket', price = 0 },
			{ name = 'restaurationticket', price = 0 },
			{ name = 'healticket', price = 0 },
			{ name = 'reparationticket', price = 0 },
		}, locations = {
			vec3(-550.720886, -204.145050, 38.210205),
            vec3(-542.057129, -199.239563, 38.210205),
		}, targets = {

		}
	},

	--[[ TempDarkShop1 = { -- Sell Weapon Parts
		name = 'Revendeur',
		groups = {
            --['duggan'] = 0,
			['braithemb'] = 0,
            ['mogila'] = 0,
            ['losvalentinos'] = 0,
			['one9ers'] = 0,
            ['crusaders'] = 0,
            ['mayans'] = 0,
            ['soa'] = 0,
            ['duggan'] = 0
		},
		inventory = {
            { name = 'spring', price = 50, currency = 'black_money' },
            { name = 'attach_body', price = 4000, currency = 'black_money' },
			{ name = 'smg_barrel', price = 2000, currency = 'black_money' },
			{ name = 'attach_guard', price = 2000, currency = 'black_money' },
			{ name = 'attach_grip', price = 500, currency = 'black_money' },
			{ name = 'pistol_body', price = 1200, currency = 'black_money' },
			{ name = 'pistol_barrel', price = 1000, currency = 'black_money' },
            { name = 'shotgun_body', price = 4000, currency = 'black_money' },
			{ name = 'shotgun_barrel', price = 2000, currency = 'black_money' },
			{ name = 'shotgun_guard', price = 2000, currency = 'black_money' },
			{ name = 'shotgun_grip', price = 500, currency = 'black_money' },
		}, locations = {
            --vec3(917.538452, 3654.936279, 32.481323), --AKU/ADP
            --vec3(351.11, -2760.62, 5.16), -- AK/UZI
            --vec3(443.525269, 3562.430664, 33.222656), -- MP5/TEC-9
            --vec3(2391.296631, 3067.410889, 48.673950), -- Fusil à Pompe Double Coup/Fusil à Pompe Canon Scié
			--vec3(-1861.740601, -316.905487, 49.128906),-- Pistolets SNS
            --vec3(-1203.758301, -445.806580, 33.559692), -- Pistolets
            --vec3(450.817596, 3533.090088, 33.374390), -- Pistolets Cal .50
            --vec3(818.386841, -1395.995605, 26.297485), -- Fusil à Pompe/Fusil à Pompe Bullpup 
			--vec3(917.538452, 3654.936279, 32.481323), -- Fusil Bullpup/Skorpion
			/*
			vec3(2745.95, 1415.23, 19.82),
			vec3(1887.51, 3913.88, 32.02),
			vec3(-395.42, 6375.87, 12.86),
			*/
		}, targets = {

		}
	}, ]]

	--[[ Fisherman = {
		name = 'Pêcheur',
		inventory = {
			-- Cannes : elles cassent a l'usage, c'est un consommable. Le niveau
			-- requis est verifie a l'UTILISATION (MyCity_Fishing) et pas ici, un
			-- magasin ox_inventory ne sachant pas filtrer sur un niveau de metier.
			{ name = 'fishing_rod', price = 35, license = 'fishing' },           -- niveau 1, 50 lancers
			{ name = 'fishing_rod_2', price = 80, license = 'fishing' },         -- niveau 16, 100 lancers
			{ name = 'fishing_rod_3', price = 185, license = 'fishing' },        -- niveau 32, 150 lancers
			{ name = 'fishing_rod_4', price = 270, license = 'fishing' },        -- niveau 50, 200 lancers
			{ name = 'fishing_rod_5', price = 365, license = 'fishing' },        -- niveau 72, 250 lancers
			{ name = 'fishing_rod_6', price = 490, license = 'fishing' },        -- niveau 90, 300 lancers

			-- Appats : consommes a chaque prise, achetes en gros. Le niveau
			-- requis est verifie a l'UTILISATION (MyCity_Fishing), pas ici :
			-- un magasin ox_inventory ne sait pas filtrer sur un niveau de
			-- metier. En acheter trop tot ne sert donc a rien, mais ne casse rien.
			{ name = 'bait_worm', price = 1, license = 'fishing' },              -- niveau 1
			{ name = 'bait_seaweed', price = 1, license = 'fishing' },           -- niveau 8
			{ name = 'bait_crickets', price = 1, license = 'fishing' },          -- niveau 26
			{ name = 'bait_grasshopper', price = 2, license = 'fishing' },       -- niveau 44
			{ name = 'bait_minnows', price = 2, license = 'fishing' },           -- niveau 64
			{ name = 'bait_squid', price = 2, license = 'fishing' },             -- niveau 82

			-- Filets : revenu PASSIF, donc volontairement chers pour ce qu'ils
			-- rapportent. Un filet se rembourse en trois releves, soit six heures
			-- a l'eau, et rend au total trois a quatre fois sa mise avant de
			-- ceder. Le niveau requis est verifie a la POSE (MyCity_Fishing).
			{ name = 'fishnet_small', price = 250, license = 'fishing' },        -- niveau 5, 15 poissons, 8 releves
			{ name = 'fishnet_medium', price = 600, license = 'fishing' },       -- niveau 22, 20 poissons, 10 releves
			{ name = 'fishnet_large', price = 1000, license = 'fishing' },       -- niveau 40, 30 poissons, 12 releves
		}, locations = {
			-- Posé sur le marchand de MyCity_Fishing (Config.Merchant) : c'est
			-- cette ressource-là qui spawne le PNJ, ox_inventory n'ajoute que le
			-- point d'interaction.
			--
			-- `locations` et NON `targets` : ce serveur tourne avec
			-- `setr inventory:target false` (base.cfg), et dans ce mode
			-- modules/shops/client.lua ne lit que la branche `locations` --
			-- `targets` y est purement ignoré, le magasin devient injoignable.
			vector3(1310.756714, 4304.890625, 37.736233)
		}
	}, ]]

	Illegal_BlackMarket = {
		name = 'Black Market',
		inventory = {
            { name = 'spray', price = 2000, currency = 'black_money' },
            { name = 'hood', price = 2500, currency = 'black_money' },
            { name = 'binoculars', price = 5000, currency = 'black_money' },
			{ name = 'lockpick', price = 5000, currency = 'black_money' },
			{ name = 'drill', price = 9000, currency = 'black_money' },
			{ name = 'parachute', price = 10000, currency = 'black_money' },
            { name = 'WEAPON_KNIFE', price = 12000, currency = 'black_money' },
            { name = 'WEAPON_SWITCHBLADE', price = 12000, currency = 'black_money' },
            { name = 'WEAPON_MACHETE', price = 15000, currency = 'black_money' },
            { name = 'WEAPON_HATCHET', price = 15000, currency = 'black_money' },
		}, locations = {
			--vector3(202.9437, -148.6392, 61.29925)
		}, targets = {

		}
	},

	--[[Illegal_Fisherman = {
		name = 'Pêcheur',
		inventory = {
			{ name = 'reinforced_fishing_rod', price = 5000, currency = 'black_money' }
		}, locations = {
			vector3(-1157.376, -562.1689, 35.77909)
		}, targets = {

		}
	},]]

	VendingMachineDrinks = {
		name = 'Vending Machine',
		inventory = {
			{ name = 'water', price = 50 }
		},
		model = {
			`prop_vend_soda_02`, `prop_vend_fridge01`, `prop_vend_water_01`, `prop_vend_soda_01`
		}
	},

    Prison_Cafetaria = {
		name = 'Cantine Prison',
		inventory = {
            { name = 'donut', price = 10, currency = 'prisonticket' },
            { name = 'water', price = 10, currency = 'prisonticket' },
		}, locations = {
			vec3(1780.971436, 2559.032959, 45.657837)
		}, targets = {
		}
	},
}
