//Try to actively structure things in a way where each individual mob contains the minimum possible amount of data while
//still being functional

mob	//mob
	//The base from which ALL mobs in-game inherit, only define things ALL mobs will use here.
	density = 1

	var

		initialized = 0

	combatant	//mob/combatant
				//Everything pertaining to combat should be defined here as it will also be used by NPC combatants.

		icon = 'mob.dmi'

		Move()
			if(cant_move) return
			..()
			if(target) dir = get_dir(src, target)

		var
			initialized = 1
			cant_move = 0
			target
			species = SPECIES_HUMAN
			genotype = 0
			life_points = 60
			max_life_points = 60
			species_life_modifier = 0
			ki_points = 50
			max_ki_points = 50
			max_capacity = 20
			technique_points = 15
			agility = 1
			tenacity = 1
			force = 1
			magic = 1
			insight = 1
			scholarship = 1
			personality = 1
			agility_mod = 1
			tenacity_mod = 1
			force_mod = 1
			magic_mod = 1
			insight_mod = 1
			scholarship_mod = 1
			personality_mod = 1
			attribute_cap = 8
			impulsive_saving_throw
			corporeal_saving_throw
			cognitive_saving_throw
			morale_saving_throw
			awareness_value = 0
			soak_value = 0
			defense_value = 0
			haste_value = 0
			speed_value = 0
			initiative_value = 0
			might_value = 0
			skill_ranks = 0
			tier_of_power = 1
			base_tier_of_power = 1
			attribute_points = 10
			size_category = SIZE_MEDIUM
			level = 1
			hair_style = HAIR_BALD
			hair_color = "#000000"
			hair_appearance
			eye_color = "#000000"
			eye_appearance
			aura_visibility = 0
			aura_color = "#FFFFFF"
			aura_appearance
			is_super_saiyan = 0
			skin_color = SKIN_PALE
			sex = SEX_M
			datum/species/species_datum = /datum/species/human
			has_tail = 0

			list/traits = list()
			list/talents = list()

		Click()
			var/mob/combatant/player/P = usr

			if(src == P)
				P.target = null

				if(P.target_reticle)
					del P.target_reticle
					P.target_reticle = null

				P << "Target cleared."
				return

			P.target = src

			if(P.target_reticle)
				del P.target_reticle

			P.target_reticle = image('HUD.dmi', src, "reticle")
			P.target_reticle.pixel_y = 6
			P.client.images += P.target_reticle
			P.target_reticle.layer = HUD_LAYER - 2

			P << "Targeted [P.target]"

		player	//mob/combatant/player
				//Player inherits everything from combatant, meaning we only define player-exclusive things here.
				//All players are combatants, but not all combatants are players.
			var

				image/target_reticle

			verb
				Push(mob/M in oview(1))
					step(M, get_dir(src, M))

			Stat()
				// This automatically creates a tab named "Inventory" inside your Info control
				statpanel("Inventory")

				for(var/obj/item/I in contents)
					stat(I)

				statpanel("Stats")
				if(species)
					stat("Species:", "[species_datum.name]")
				if(species)
					stat("Skill Ranks:", "[skill_ranks]")
				stat("Life Points", "[life_points] / [max_life_points]")
				stat("Ki Points", "[ki_points] / [max_ki_points]")
				stat("Max Capacity", "[max_capacity]")
				stat("Technique Points", technique_points)
				stat("Agility", agility)
				stat("Tenacity", tenacity)
				stat("Force", force)
				stat("Magic", magic)
				stat("Insight", insight)
				stat("Scholarship", scholarship)
				stat("Personality", personality)
				stat("Tier of Power", tier_of_power)
				stat("Level", level)

			var
				placeholder = 0

		NPC		//mob/combatant/NPC
				//This may prove to be unnecessary, but it exists in case combatants who are NPCs end up requiring
				//anything they don't already get from mob/combatant but a player would be unnecessary data for a
				//player character to track.

	NPC //mob/NPC
		//Non-combatant NPCs don't need logic to protect them from combat because they don't inherit the logic required
		//for combat interactions to begin with because mob/NPC inherits from mob but not mob/combatant.

		icon = 'NPCs.dmi'
		race_selection_npc

			name = "{NPC}Species Change Guy"
			icon_state = "Goz"

			Click(location, control, params)
				..()
				var/mob/combatant/player/P = usr

				if(P.species)
					P << "You already have a species!"
					return

				if(!usr || usr == src)
					return

				// Check if user is within 1 tile
				var/dx = abs(usr.x - x)
				var/dy = abs(usr.y - y)
				var/distance = max(dx, dy)

				if(distance > 1)
					usr << "You need to be within 1 tile to interact with this NPC!"
					return

				var/selected_race = input(usr, "Select your race:", "Race Selection") as null|anything in list(
				"Human",
				"Saiyan",
				"Namekian",
				"Android"
				)

				switch(selected_race)
					if("Human")
						var/datum/species/human/S = new /datum/species/human //create a new instance of the species datum
						S.on_gain(P)  // call the on_gain proc for said species datum passing P as argument
						P.species_datum = S // save the new modified species datum to the mob
						P.species = SPECIES_HUMAN //set species variable
					if("Saiyan")
						P.species = SPECIES_SAIYAN
					if("Namekian")
						P.species = SPECIES_NAMEKIAN
					if("Android")
						P.species = SPECIES_ANDROID

				if(selected_race)
					P << "You have selected [P.species_datum.name]."
					P.species_datum.add_stats(P) //call the add_stats proc for the species datum stored in the player

		gene_selection_npc

			name = "{NPC} Gene Selection Guy"
			icon_state = "Pikkon"