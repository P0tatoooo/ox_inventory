return {
    -- Casiers LSPD / BCSO (policelocker, sherifflocker) : MyCity_Police
    -- (RegisterStash avec leur position, cibles ox_target).
    {
		coords = vector3(-539.04, -191.80, 42.83),
		target = {
			loc = vec3(451.25, -994.28, 30.69),
			length = 1.2,
			width = 5.6,
			heading = 0,
			minZ = 29.49,
			maxZ = 32.09,
			label = 'Open personal locker'
		},
		name = 'gouvlocker',
		label = 'Casier Gouverneur',
		owner = true,
		slots = 70,
		weight = 100000,
		groups = 'government'
	},

    {
		coords = vector3(-573.69, -218.10, 37.68),
		target = {
			loc = vec3(451.25, -994.28, 30.69),
			length = 1.2,
			width = 5.6,
			heading = 0,
			minZ = 29.49,
			maxZ = 32.09,
			label = 'Open personal locker'
		},
		name = 'gouvlocker2',
		label = 'Casier Procureur',
		owner = true,
		slots = 70,
		weight = 100000,
		groups = 'government'
	},

    {
		coords = vector3(-520.40, -187.16, 37.91),
		target = {
			loc = vec3(451.25, -994.28, 30.69),
			length = 1.2,
			width = 5.6,
			heading = 0,
			minZ = 29.49,
			maxZ = 32.09,
			label = 'Open personal locker'
		},
		name = 'gouvsecuritymanagerlocker',
		label = 'Casier Sécurité Gouvernement',
		owner = true,
		slots = 70,
		weight = 100000,
		groups = 'government'
	},

	--[[{
		coords = vec3(301.3, -600.23, 43.28),
		name = 'emslocker',
		label = 'Personal Locker',
		owner = false,
		slots = 70,
		weight = 80000,
		groups = {['ballas'] = 2}
	},]]
}
