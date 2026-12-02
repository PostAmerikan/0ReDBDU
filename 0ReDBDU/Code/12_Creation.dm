mob

	uninitialized

		var

			mob/combatant/player/new_character
			obj/hud/character_preview/new_character_preview
			obj/hud/species_name/SNAME
			obj/hud/species_description/SDESC
			sub_species_choice = 1

		proc

			calculate_modifiers(var/mob/uninitialized/U)

				var/mob/combatant/player/P = U.new_character

				P.tenacity_mod = P.tenacity + P.species_datum.tenacity
				P.force_mod = P.force + P.species_datum.force
				P.magic_mod = P.magic + P.species_datum.magic
				P.insight_mod = P.insight + P.species_datum.insight
				P.personality_mod = P.personality + P.species_datum.personality
				P.soak_value = P.tenacity_mod
				P.agility_mod = P.agility + P.species_datum.agility
				P.initiative_value = round(P.agility / 2)
				P.speed_value = round(P.agility_mod / 2) + 2
				P.defense_value = P.agility_mod
				P.haste_value = round(P.agility_mod / 2)
				P.impulsive_saving_throw = P.agility_mod
				P.corporeal_saving_throw = P.tenacity_mod
				P.cognitive_saving_throw = P.insight_mod
				P.morale_saving_throw = P.personality_mod

				switch(P.size_category)
					if(SIZE_SMALL)
						P.soak_value = P.tenacity_mod - 1
						P.defense_value = P.agility_mod + 1
					if(SIZE_MEDIUM)
						P.soak_value = P.tenacity_mod
						P.defense_value = P.agility_mod
					if(SIZE_LARGE)
						P.soak_value = P.tenacity_mod + 1
						P.defense_value = P.agility_mod - 1

				if(P.force_mod >= P.magic_mod)
					P.might_value = P.force_mod
				if(P.magic_mod > P.force_mod)
					P.might_value = P.magic_mod

				P.awareness_value = P.insight_mod
				P.max_life_points = 60 + ((((P.tenacity + P.species_datum.tenacity) * 2) + P.species_datum.species_life_modifier) * P.level)

			update_attributes(var/mob/uninitialized/U)

				var/mob/combatant/player/P = U.new_character

				for(var/obj/hud/attribute/A in U.client.screen)
					U.client.screen -= A
					del A

				U.calculate_modifiers(U)

				var/obj/hud/attribute/A1 = new
				A1.update("AGI", P.agility  + P.species_datum.agility)
				A1.screen_loc = "CENTER + 8,CENTER + 5"
				A1.name = "Agility"
				A1.desc = "Agility; it encompasses your speed, dexterity, and overall quickness. Agility is used for dodging attacks, movement during combat, and how quickly you can stride into battle."
				U.client.screen += A1

				var/obj/hud/attribute/A2 = new
				A2.update("TEN", P.tenacity + P.species_datum.tenacity)
				A2.screen_loc = "CENTER + 8,CENTER + 4"
				A2.name = "Tenacity"
				A2.desc = "Tenacity represents a combination of toughness, stamina, and overall resilience to damage. Tenacity is used to calculate your Life Points and Soak Value."
				U.client.screen += A2

				var/obj/hud/attribute/A3 = new
				A3.update("FOR", P.force + P.species_datum.force)
				A3.screen_loc = "CENTER + 8,CENTER + 3"
				A3.name = "Force"
				A3.desc = "Force is your overall power and control over the energy found within your body. It depicts your destructive force, your physical might, and the great intensity of your inner strength."
				U.client.screen += A3

				var/obj/hud/attribute/A4 = new
				A4.update("MAG", P.magic + P.species_datum.magic)
				A4.screen_loc = "CENTER + 8,CENTER + 2"
				A4.name = "Magic"
				A4.desc = "Magic is the attribute of the arcane. Magic spells that bolster allies, curse enemies, or control the elements are under Magic’s influence. "
				U.client.screen += A4

				var/obj/hud/attribute/A5 = new
				A5.update("INS", P.insight + P.species_datum.insight)
				A5.screen_loc = "CENTER + 8,CENTER + 1"
				A5.name = "Insight"
				A5.desc = "Insight is tied to a Character’s perception and wisdom. Intuition, gut feelings, seeing through hazy clouds, and sensing enemies are all under Insight’s domain. Insight is used for attacking and sensing."
				U.client.screen += A5

				var/obj/hud/attribute/A6 = new
				A6.update("SCH", P.scholarship + P.species_datum.scholarship)
				A6.screen_loc = "CENTER + 8,CENTER"
				A6.name = "Scholarship"
				A6.desc = "Scholarship governs the Character’s ability to reason, deduce facts, critically think, and how much knowledge they’ve accumulated. Scholarship increases the effectiveness of all other skills and grants additional Technique Points."
				U.client.screen += A6

				var/obj/hud/attribute/A7 = new
				A7.update("PER", P.personality + P.species_datum.personality)
				A7.screen_loc = "CENTER + 8,CENTER - 1"
				A7.name = "Personality"
				A7.desc = "Personality is your force of character; your sense of self, pride, and charisma. Personality allows Characters to cajole, manipulate, persuade or intimidate others with words alone. Personality increases your interaction skills and Stress Test Checks."
				U.client.screen += A7

				var/obj/hud/attribute/A8 = new
				A8.update("PTS", P.attribute_points)
				A8.screen_loc = "CENTER + 8,CENTER + 7"
				A8.name = "Attribute Points"
				A8.desc = "Spend on your Attribute Scores as you see fit."
				U.client.screen += A8

				var/obj/hud/attribute/A9 = new
				A9.update("soak", P.soak_value)
				A9.screen_loc = "CENTER + 6,CENTER + 7"
				A9.name = "Soak Value"
				A9.desc = "This is your innate ability to reduce damage taken passively. Your Soak Value is equal to your Tenacity Modifier, and reduces damage taken by its full value or only half its value (see — Damage Category). Your Soak has a minimum value of 1(bT). Some traits and abilities can alter your Soak Value."
				U.client.screen += A9

				var/obj/hud/attribute/A10 = new
				A10.update("HP", P.max_life_points)
				A10.screen_loc = "CENTER + 5,CENTER + 7"
				A10.name = "Life Points"
				A10.desc = "At Character Creation, and every time you gain a Power Level, you add twice your Tenacity Score to your Life Points. This effect is retroactive, meaning if your Tenacity Score is increased by 2, your Life Points would be increased by 4 for every Power Level you have."
				U.client.screen += A10

				var/obj/hud/attribute/A11 = new
				A11.update("hast", P.haste_value)
				A11.screen_loc = "CENTER + 4,CENTER + 7"
				A11.name = "Haste"
				A11.desc = "Haste is the attack speed you gain from your mobility and flexibility. Add 1/2 of your Agility Modifier to Strike Rolls when making any type of attack."
				U.client.screen += A11

				var/obj/hud/attribute/A12 = new
				A12.update("DEF", P.defense_value)
				A12.screen_loc = "CENTER + 3,CENTER + 7"
				A12.name = "Defense Value"
				A12.desc = "This is your ability to Dodge attacks. Your Defense Value is equal to your Agility Modifier. Add your Defense Value to all Dodge Rolls. Keep in mind that your Defense Value is temporarily reduced as you’re attacked"
				U.client.screen += A12

				var/obj/hud/attribute/A13 = new
				A13.update("MGT", P.might_value)
				A13.screen_loc = "CENTER + 2,CENTER + 7"
				A13.name = "Might Value"
				A13.desc = "Might represents the full limits of your physical or magical power. It is a unique Aptitude that is equal to the highest between your Force and Magic Modifiers."
				U.client.screen += A13

				var/obj/hud/attribute/A14 = new
				A14.update("AWR", P.awareness_value)
				A14.screen_loc = "CENTER + 1,CENTER + 7"
				A14.name = "Awareness Value"
				A14.desc = "Awareness is your sense of the flow of combat as well as where everything is in relation to you. Add your Insight Modifier to Strike Rolls when making any type of attack."
				U.client.screen += A14

				var/obj/hud/attribute/A15 = new
				A15.update("SPD", P.speed_value)
				A15.screen_loc = "CENTER,CENTER + 7"
				A15.name = "Speed Value"
				A15.desc = "Your speed determines how fast you move in combat. Speed is separated into two categories: Normal Speed and Boosted Speed. Your Normal Speed represents your casual pace and is calculated by 2+(1/2 of your Agility Modifier). Your Boosted Speed represents your speed when you push forward your full effort and is calculated by adding 2 to your full Agility Modifier."
				U.client.screen += A15

				var/obj/hud/attribute/A16 = new
				A16.update("INIT", P.initiative_value)
				A16.screen_loc = "CENTER - 1,CENTER + 7"
				A16.name = "Initiative Value"
				A16.desc = "At the start of any and every Combat Encounter, you will roll Initiative by making an Initiative Check. Add 1/2 of your Agility Score to your Initiative Check (for more information, see – Initiative)."
				U.client.screen += A16

				var/obj/hud/attribute/A17 = new
				A17.update("IMP", P.impulsive_saving_throw)
				A17.screen_loc = "CENTER - 1,CENTER + 5"
				A17.name = "Saving Throw"
				A17.desc = "The Impulsive Saving Throw uses your Agility Score."
				U.client.screen += A17

				var/obj/hud/attribute/A18 = new
				A18.update("COR", P.corporeal_saving_throw)
				A18.screen_loc = "CENTER,CENTER + 5"
				A18.name = "Saving Throw"
				A18.desc = "The Corporeal Saving Throw uses your Tenacity Score."
				U.client.screen += A18

				var/obj/hud/attribute/A19 = new
				A19.update("COG", P.cognitive_saving_throw)
				A19.screen_loc = "CENTER + 1,CENTER + 5"
				A19.name = "Saving Throw"
				A19.desc = "The Cognitive Saving Throw uses your Insight Score."
				U.client.screen += A19

				var/obj/hud/attribute/A20 = new
				A20.update("MOR", P.morale_saving_throw)
				A20.screen_loc = "CENTER + 2,CENTER + 5"
				A20.name = "Saving Throw"
				A20.desc = "The Morale Saving Throw uses your Personality Score."
				U.client.screen += A20


				//P.tenacity_mod = P.tenacity
				//P.soak_value = P.tenacity_mod
				/*soak_value = 0
				defense_value = 0
				haste_value = 0
				speed_value = 0
				initiative_value = 0
				might_value = 0
				impulsive_saving_throw
				corporeal_saving_throw
				cognitive_saving_throw
				morale_saving_throw
				skill_ranks = 0*/

			update_preview()

				if(!new_character || !new_character_preview)
					return

				new_character_preview.icon = new_character.icon
				new_character_preview.icon_state = new_character.icon_state
				new_character_preview.overlays = new_character.overlays
				new_character_preview.filters = new_character.filters

				for(var/mutable_appearance/A in new_character_preview.overlays)
					A.layer += 20

			update_skin()

				var/mob/uninitialized/U = usr
				var/mob/combatant/player/P = U.new_character

				if(P.skin_color >= 1 && P.skin_color <= 3 && P.sex == 1)

					switch(P.skin_color)

						if(1)
							P.icon = 'human_male_white.dmi'

						if(2)
							P.icon = 'human_male_tan.dmi'

						if(3)
							P.icon = 'human_male_black.dmi'

				if(P.skin_color >= 1 && P.skin_color <= 3 && P.sex == 2)

					switch(P.skin_color)

						if(1)
							P.icon = 'human_female_white.dmi'

						if(2)
							P.icon = 'human_female_tan.dmi'

						if(3)
							P.icon = 'human_female_black.dmi'

				if(P.species == SPECIES_NAMEKIAN)

					switch(P.skin_color)

						if(1)
							P.icon = 'namekian_light.dmi'

						if(2)
							P.icon = 'namekian.dmi'

						if(3)
							P.icon = 'namekian_dark.dmi'
obj

	title_screen

		icon = 'title.png'
		layer = 1

	creation_screen

		icon = 'creation.png'
		layer = 1

	new_button

		name = "NEW"
		icon = 'NEW_BUTTON.png'
		layer = 2

		Click()

			var/mob/uninitialized/U = usr
			U.new_character = new /mob/combatant/player
			var/mob/combatant/player/P = U.new_character
			P.species_datum = new /datum/species/human

			U.loc = locate(10, 10, 2)
			U.new_character.loc = null

			U.new_character_preview = new /obj/hud/character_preview
			U.new_character_preview.icon = U.new_character.icon
			U.new_character_preview.icon_state = U.new_character.icon_state
			U.new_character_preview.screen_loc = "CENTER - 7,CENTER + 5"
			U.new_character_preview.DoubleSize()

			var/obj/hud/BG/preview_BG = new
			preview_BG.screen_loc = "CENTER - 7,CENTER + 5"
			preview_BG.layer = 2
			preview_BG.DoubleSize()

			var/obj/hud/hair_style_changer_up/HUP = new
			HUP.screen_loc = "CENTER - 5,CENTER + 5"
			HUP.DoubleSize()
			var/obj/hud/hair_style_changer_down/HDOWN = new
			HDOWN.screen_loc = "CENTER - 9,CENTER + 5"
			HDOWN.DoubleSize()

			var/obj/hud/skin_color_changer_up/SUP = new
			SUP.screen_loc = "CENTER - 5,CENTER + 5"
			SUP.DoubleSize()

			var/obj/hud/skin_color_changer_down/SDOWN = new
			SDOWN.screen_loc = "CENTER - 9,CENTER + 5"
			SDOWN.DoubleSize()

			var/obj/hud/sex_changer_up/SUP2 = new
			SUP2.screen_loc = "CENTER - 5,CENTER + 5"
			SUP2.DoubleSize()

			var/obj/hud/sex_changer_down/SDOWN2 = new
			SDOWN2.screen_loc = "CENTER - 9,CENTER + 5"
			SDOWN2.DoubleSize()

			var/obj/hud/species_changer_up/SUP3 = new
			SUP3.screen_loc = "CENTER - 5,CENTER + 3"

			var/obj/hud/species_changer_down/SDOWN3 = new
			SDOWN3.screen_loc = "CENTER - 8,CENTER + 3"

			var/obj/hud/body_size_changer_up/BSCU = new
			BSCU.screen_loc = "CENTER - 5,CENTER + 2"
			var/obj/hud/body_size_changer_down/BSCD = new
			BSCD.screen_loc = "CENTER - 8,CENTER + 2"

			var/obj/hud/body_size_display/BSD = new
			BSD.screen_loc = "CENTER - 7,CENTER + 2"

			var/obj/hud/agility_changer_up/ACup = new
			ACup.screen_loc = "CENTER + 9,CENTER + 5"
			var/obj/hud/agility_changer_down/ACdown = new
			ACdown.screen_loc = "CENTER + 7,CENTER + 5"

			var/obj/hud/tenacity_changer_up/TCup = new
			TCup.screen_loc = "CENTER + 9,CENTER + 4"
			var/obj/hud/tenacity_changer_down/TCdown = new
			TCdown.screen_loc = "CENTER + 7,CENTER + 4"

			var/obj/hud/force_changer_up/FCup = new
			FCup.screen_loc = "CENTER + 9,CENTER + 3"
			var/obj/hud/force_changer_down/FCdown = new
			FCdown.screen_loc = "CENTER + 7,CENTER + 3"

			var/obj/hud/magic_changer_up/MCup = new
			MCup.screen_loc = "CENTER + 9,CENTER + 2"
			var/obj/hud/magic_changer_down/MCdown = new
			MCdown.screen_loc = "CENTER + 7,CENTER + 2"

			var/obj/hud/insight_changer_up/ICup = new
			ICup.screen_loc = "CENTER + 9,CENTER + 1"
			var/obj/hud/insight_changer_down/ICdown = new
			ICdown.screen_loc = "CENTER + 7,CENTER + 1"

			var/obj/hud/scholarship_changer_up/SCup = new
			SCup.screen_loc = "CENTER + 9,CENTER"
			var/obj/hud/scholarship_changer_down/SCdown = new
			SCdown.screen_loc = "CENTER + 7,CENTER"

			var/obj/hud/personality_changer_up/PCup = new
			PCup.screen_loc = "CENTER + 9,CENTER - 1"
			var/obj/hud/personality_changer_down/PCdown = new
			PCdown.screen_loc = "CENTER + 7,CENTER - 1"


			U.update_attributes(U)

			var/i = 1

			for(var/obj/T in P.species_datum.primary_trait)
				var/obj/hud/trait/H = new
				H.update(T)
				H.screen_loc = "CENTER - [4 + i],CENTER - 4"
				U.client.screen += H
				i++

			for(var/obj/T in P.species_datum.secondary_trait)
				var/obj/hud/trait/H = new
				H.update(T)
				H.screen_loc = "CENTER - [4 + i],CENTER - 4"
				U.client.screen += H
				i++

			U.SNAME = new /obj/hud/species_name
			U.SNAME.screen_loc = "CENTER - 7,CENTER + 3"

			U.SDESC = new /obj/hud/species_description
			U.SDESC.screen_loc = "CENTER - 7,CENTER + 4"

			U.SNAME.update(U)

			U.SDESC.update(U)

			BSD.update(U)


			U.client.screen += U.new_character_preview
			U.client.screen += preview_BG
			U.client.screen += HDOWN
			U.client.screen += HUP
			U.client.screen += SDOWN
			U.client.screen += SUP
			U.client.screen += SDOWN2
			U.client.screen += SUP2
			U.client.screen += SDOWN3
			U.client.screen += SUP3
			U.client.screen += U.SNAME
			U.client.screen += U.SDESC
			U.client.screen += ACup
			U.client.screen += ACdown
			U.client.screen += TCup
			U.client.screen += TCdown
			U.client.screen += FCup
			U.client.screen += FCdown
			U.client.screen += MCup
			U.client.screen += MCdown
			U.client.screen += ICup
			U.client.screen += ICdown
			U.client.screen += SCup
			U.client.screen += SCdown
			U.client.screen += PCup
			U.client.screen += PCdown
			U.client.screen += BSCD
			U.client.screen += BSCU
			U.client.screen += BSD


			U << "Character created."

	del_button

		icon = 'DEL_BUTTON.png'
		layer = 2

	load_button

		icon = 'LOAD_BUTTON.png'
		layer = 2

obj/hud

	appearance_flags = PIXEL_SCALE

	proc/DoubleSize()
		var/obj/hud/H = src
		var/matrix/M = matrix()
		M.Scale(2,2)
		H.transform = M
		H.pixel_x = initial(H.pixel_x)


	trait_popup

		icon = 'traitdesc.png'

		layer = 4

		maptext_width = 224
		maptext_height = 192

		var/obj/trait

		proc/update(obj/T)
			trait = T
			maptext = "[T.name]<br><br>[T.desc]"

	attribute_popup

		icon = 'traitdesc.png'

		layer = 4

		maptext_width = 224
		maptext_height = 192

		var/obj/attribute

		proc/update(obj/A)
			attribute = A
			maptext = "[A.name]<br><br>[A.desc]"



	attribute

		var/attribute_name
		var/attribute_value

		layer = 2

		icon = 'HUD.dmi'
		icon_state = "HUDBG"

		proc/update(name, value)

			attribute_name = name
			attribute_value = value

			maptext = "[attribute_name]: [attribute_value]"

		MouseEntered()
			var/obj/hud/attribute_popup/P = new
			P.update(src)
			P.screen_loc = "CENTER,CENTER - 3"
			usr.client.screen += P

		MouseExited()
			for(var/obj/hud/attribute_popup/P in usr.client.screen)
				del P

	trait

		icon = 'HUD.dmi'
		icon_state = "HUDBG"

		var/obj/trait

		proc/update(obj/T)
			trait = T
			name = T.name

		MouseEntered()
			var/obj/hud/trait_popup/P = new
			P.update(trait)
			P.screen_loc = "CENTER - 2,CENTER + 3"
			usr.client.screen += P

		MouseExited()
			for(var/obj/hud/trait_popup/P in usr.client.screen)
				if(P.trait == trait)
					usr.client.screen -= P
					del P

	species_description

		layer = 3

		maptext_width = 224
		maptext_height = 192
		maptext_y = -208
		maptext_x = -48

		proc/update(mob/uninitialized/U)

			var/mob/combatant/player/P = U.new_character

			maptext = P.species_datum.desc

	initialize_mob_button

		layer = 3
		maptext_width = 64
		maptext_y = 8
		maptext_x = 2
		maptext = "Initialize"
		icon = 'SpeciesNames.dmi'
		icon_state = "human"

		Click()
			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character
			var/client/C = U.client

			P.loc = locate(10, 10, 4)

			C.screen.Cut()

			C.mob = P

			del U

	confirm_species_button

		layer = 3
		maptext_width = 64
		maptext_y = 8
		maptext_x = 2
		maptext = "Confirm"
		icon = 'SpeciesNames.dmi'
		icon_state = "human"

		Click()
			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			for(var/obj/trait/TRAIT in P.species_datum.secondary_trait)
				if(TRAIT.option)
					var/option = input(usr, "Select an option", "[TRAIT.name]") as anything in TRAIT.option
					P.species_datum.secondary_trait -= TRAIT
					P.species_datum.secondary_trait += option

			for(var/obj/trait/TRAIT2 in P.species_datum.primary_trait)
				if(TRAIT2.option)
					var/option = input(usr, "Select an option", "[TRAIT2.name]") as anything in TRAIT2.option
					P.species_datum.primary_trait -= TRAIT2
					P.species_datum.primary_trait += option

			while(P.species_datum.racial_factors.len)

				var/list/valid_traits = list()

				for(var/obj/trait/T in P.species_datum.secondary_trait)
					if(T.species)
						valid_traits += T

				if(!valid_traits.len)
					break

				var/obj/trait/selected_factor = input(usr, "Do you wish to select a racial factor?", "Racial Factor") as null | anything in P.species_datum.racial_factors

				if(!selected_factor)
					break

				P.species_datum.racial_factors -= selected_factor

				if(selected_factor.option)
					var/option = input(usr, "Select an option", "Racial Factor") as anything in selected_factor.option
					selected_factor = option

				var/obj/trait/selected_trait = input(usr, "Select a secondary racial trait to remove.", "Racial Factor") as anything in valid_traits

				P.species_datum.secondary_trait -= selected_trait
				P.species_datum.secondary_trait += selected_factor

				for(var/obj/hud/trait/H in U.client.screen)
					U.client.screen -= H
					del H


				var/i = 1

				for(var/obj/PT in P.species_datum.primary_trait)
					var/obj/hud/trait/H = new
					H.update(PT)
					H.screen_loc = "CENTER - [4 + i],CENTER - 4"
					U.client.screen += H
					i++

				for(var/obj/ST in P.species_datum.secondary_trait)
					var/obj/hud/trait/H = new
					H.update(ST)
					H.screen_loc = "CENTER - [4 + i],CENTER - 4"
					U.client.screen += H
					i++

	sub_species_name

		layer = 3
		maptext_width = 64
		maptext_y = 8
		maptext_x = 2
		icon = 'SpeciesNames.dmi'
		icon_state = "human"

		proc/update(mob/uninitialized/U)
			var/mob/combatant/player/P = U.new_character
			maptext = P.species_datum.subname

	species_name

		layer = 3
		maptext_width = 64
		maptext_y = 8
		maptext_x = 2
		icon = 'SpeciesNames.dmi'
		icon_state = "human"

		proc/update(mob/uninitialized/U)
			var/mob/combatant/player/P = U.new_character
			maptext = P.species_datum.name

	body_size_display

		layer = 3
		maptext_width = 64
		maptext_y = 8
		maptext_x = 2
		icon = 'SpeciesNames.dmi'
		icon_state = "human"

		proc/update(mob/uninitialized/U)
			var/mob/combatant/player/P = U.new_character
			switch(P.size_category)

				if(SIZE_MEDIUM)
					maptext = "Medium"
					//U.new_character_preview.transform = matrix(1, 0, 0, 1, 0, 0)
					////U.new_character_preview.transform.Scale(1.0)
					P.filters += filter(type="icon-scale", x=1, y=1, flags=1)

				if(SIZE_LARGE)
					maptext = "Large"
					//U.new_character_preview.transform = matrix(1.1, 0, 0, 1.1, 0, 0)
					//U.new_character_preview.transform.Scale(1.1)
					P.filters += filter(type="icon-scale", x=1.1, y=1.1, flags=1)

				if(SIZE_SMALL)
					maptext = "Small"
					//U.new_character_preview.transform = matrix(0.9, 0, 0, 0.9, 0, 0)
					//U.new_character_preview.transform.Scale(0.9)
					P.filters += filter(type="icon-scale", x=0.9, y=0.9, flags=1)
			U.update_preview()

	character_preview
		layer = 3

	body_size_changer_up

		icon = 'character_creation.dmi'
		icon_state = "species_changer_up"

		Click()
			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			P.size_category++
			if(P.size_category > 3)
				P.size_category = 1

			for(var/obj/hud/body_size_display/BSD in U.client.screen)
				BSD.update(U)

			U.update_attributes(U)

	body_size_changer_down

		icon = 'character_creation.dmi'
		icon_state = "species_changer_down"

		Click()
			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			P.size_category--
			if(P.size_category < 1)
				P.size_category = 3

			U.update_attributes(U)

			for(var/obj/hud/body_size_display/BSD in U.client.screen)
				BSD.update(U)

	personality_changer_up

		icon = 'character_creation.dmi'
		icon_state = "species_changer_up"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(P.attribute_points < 1)

				U << "You have no attribute points."
				return

			if(P.personality + P.species_datum.personality >= P.attribute_cap)

				U << "Attributes cannot go above [P.attribute_cap]."
				return

			P.personality++
			P.attribute_points--

			U.update_attributes(U)


	personality_changer_down

		icon = 'character_creation.dmi'
		icon_state = "species_changer_down"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(P.personality > 1)

				P.personality--
				P.attribute_points++

			else

				U << "Base attributes cannot go below 1."
				return

			U.update_attributes(U)

	scholarship_changer_up

		icon = 'character_creation.dmi'
		icon_state = "species_changer_up"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(P.attribute_points < 1)

				U << "You have no attribute points."
				return

			if(P.scholarship + P.species_datum.scholarship >= P.attribute_cap)

				U << "Attributes cannot go above [P.attribute_cap]."
				return

			P.scholarship++
			P.attribute_points--

			U.update_attributes(U)


	scholarship_changer_down

		icon = 'character_creation.dmi'
		icon_state = "species_changer_down"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(P.scholarship > 1)

				P.scholarship--
				P.attribute_points++

			else

				U << "Base attributes cannot go below 1."
				return

			U.update_attributes(U)

	insight_changer_up

		icon = 'character_creation.dmi'
		icon_state = "species_changer_up"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(P.attribute_points < 1)

				U << "You have no attribute points."
				return

			if(P.insight + P.species_datum.insight >= P.attribute_cap)

				U << "Attributes cannot go above [P.attribute_cap]."
				return

			P.insight++
			P.attribute_points--

			U.update_attributes(U)


	insight_changer_down

		icon = 'character_creation.dmi'
		icon_state = "species_changer_down"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(P.insight > 1)

				P.insight--
				P.attribute_points++

			else

				U << "Base attributes cannot go below 1."
				return

			U.update_attributes(U)

	magic_changer_up

		icon = 'character_creation.dmi'
		icon_state = "species_changer_up"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(P.attribute_points < 1)

				U << "You have no attribute points."
				return

			if(P.magic + P.species_datum.magic >= P.attribute_cap)

				U << "Attributes cannot go above [P.attribute_cap]."
				return

			P.magic++
			P.attribute_points--

			U.update_attributes(U)


	magic_changer_down

		icon = 'character_creation.dmi'
		icon_state = "species_changer_down"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(P.magic > 1)

				P.magic--
				P.attribute_points++

			else

				U << "Base attributes cannot go below 1."
				return

			U.update_attributes(U)

	force_changer_up

		icon = 'character_creation.dmi'
		icon_state = "species_changer_up"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(P.attribute_points < 1)

				U << "You have no attribute points."
				return

			if(P.force + P.species_datum.force >= P.attribute_cap)

				U << "Attributes cannot go above [P.attribute_cap]."
				return

			P.force++
			P.attribute_points--

			U.update_attributes(U)


	force_changer_down

		icon = 'character_creation.dmi'
		icon_state = "species_changer_down"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(P.force > 1)

				P.force--
				P.attribute_points++

			else

				U << "Base attributes cannot go below 1."
				return

			U.update_attributes(U)

	tenacity_changer_up

		icon = 'character_creation.dmi'
		icon_state = "species_changer_up"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(P.attribute_points < 1)

				U << "You have no attribute points."
				return

			if(P.tenacity + P.species_datum.tenacity >= P.attribute_cap)

				U << "Attributes cannot go above [P.attribute_cap]."
				return

			P.tenacity++
			P.attribute_points--

			U.update_attributes(U)


	tenacity_changer_down

		icon = 'character_creation.dmi'
		icon_state = "species_changer_down"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(P.tenacity > 1)

				P.tenacity--
				P.attribute_points++

			else

				U << "Base attributes cannot go below 1."
				return

			U.update_attributes(U)

	agility_changer_up

		icon = 'character_creation.dmi'
		icon_state = "species_changer_up"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(P.attribute_points < 1)

				U << "You have no attribute points."
				return

			if(P.agility + P.species_datum.agility >= P.attribute_cap)

				U << "Attributes cannot go above [P.attribute_cap]."
				return

			P.agility++
			P.attribute_points--

			U.update_attributes(U)


	agility_changer_down

		icon = 'character_creation.dmi'
		icon_state = "species_changer_down"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(P.agility > 1)

				P.agility--
				P.attribute_points++

			else

				U << "Base attributes cannot go below 1."
				return

			for(var/obj/hud/attribute/A in U.client.screen)
				U.client.screen -= A
				del A

			U.update_attributes(U)

	sub_species_changer_up

		icon = 'character_creation.dmi'
		icon_state = "species_changer_up"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(!P.species_datum.sub_species.len)
				return

			U.sub_species_choice++

			if(U.sub_species_choice > P.species_datum.sub_species.len)
				U.sub_species_choice = 1

			//world << "Choice: [U.sub_species_choice]"
			//world << "List length: [P.species_datum.sub_species.len]"
			//world << "Selected path: [P.species_datum.sub_species[U.sub_species_choice]]"

			var/sub_species_path = P.species_datum.sub_species.[U.sub_species_choice]

			P.species_datum = new sub_species_path

			//world << "[P.species_datum.type]"
			//world << "Primary: [P.species_datum.primary_trait.len]"
			//world << "Secondary: [P.species_datum.secondary_trait.len]"

			for(var/obj/hud/trait/H in U.client.screen)
				U.client.screen -= H
				del H

			var/i = 1

			for(var/obj/T in P.species_datum.primary_trait)
				var/obj/hud/trait/H = new
				H.update(T)
				H.screen_loc = "CENTER - [4 + i],CENTER - 4"
				U.client.screen += H
				i++

			for(var/obj/T in P.species_datum.secondary_trait)
				var/obj/hud/trait/H = new
				H.update(T)
				H.screen_loc = "CENTER - [4 + i],CENTER - 4"
				U.client.screen += H
				i++

			for(var/obj/hud/sub_species_name/S in U.client.screen)
				S.update(U)


		//	U.update_sub_species()


	sub_species_changer_down

		icon = 'character_creation.dmi'
		icon_state = "species_changer_down"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			if(!P.species_datum.sub_species.len)
				return

			U.sub_species_choice--

			if(U.sub_species_choice < 1)
				U.sub_species_choice = P.species_datum.sub_species.len

			//world << "Choice: [U.sub_species_choice]"
			//world << "List length: [P.species_datum.sub_species.len]"
			//world << "Selected path: [P.species_datum.sub_species[U.sub_species_choice]]"

			var/sub_species_path = P.species_datum.sub_species.[U.sub_species_choice]

			P.species_datum = new sub_species_path

			//world << "[P.species_datum.type]"
			//world << "Primary: [P.species_datum.primary_trait.len]"
			//world << "Secondary: [P.species_datum.secondary_trait.len]"

			for(var/obj/hud/trait/H in U.client.screen)
				U.client.screen -= H
				del H

			var/i = 1

			for(var/obj/T in P.species_datum.primary_trait)
				var/obj/hud/trait/H = new
				H.update(T)
				H.screen_loc = "CENTER - [4 + i],CENTER - 4"
				U.client.screen += H
				i++

			for(var/obj/T in P.species_datum.secondary_trait)
				var/obj/hud/trait/H = new
				H.update(T)
				H.screen_loc = "CENTER - [4 + i],CENTER - 4"
				U.client.screen += H
				i++

			for(var/obj/hud/sub_species_name/S in U.client.screen)
				S.update(U)

		//	U.update_sub_species()

	species_changer_up

		icon = 'character_creation.dmi'
		icon_state = "species_changer_up"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			P.species++
			if(P.species > 4)
				P.species = 1

			if(P.species == SPECIES_HUMAN)

				P.species_datum = new /datum/species/human

			if(P.species == SPECIES_SAIYAN)

				P.has_tail = 1
				P.overlays += /obj/overlay/hair_saiyan_tail
				P.species_datum = new/datum/species/saiyan

			if(P.species == SPECIES_ANDROID)

				P.species_datum = new /datum/species/android

			if(P.species == SPECIES_NAMEKIAN)

				P.species_datum = new /datum/species/namekian

			if(P.species != SPECIES_SAIYAN)
				P.has_tail = 0
				P.overlays -= /obj/overlay/hair_saiyan_tail

			if(P.species_datum.sub_species.len)
				var/obj/hud/sub_species_changer_up/SUB_UP = new
				SUB_UP.screen_loc = "CENTER - 2,CENTER + 3"
				U.client.screen += SUB_UP

				var/obj/hud/sub_species_changer_down/SUB_DOWN = new
				SUB_DOWN.screen_loc = "CENTER - 5,CENTER + 3"
				U.client.screen += SUB_DOWN

				var/obj/hud/sub_species_name/SUB_NAME = new
				SUB_NAME.screen_loc = "CENTER - 4,CENTER + 3"

				U.client.screen += SUB_NAME

				U.sub_species_choice = 1

				var/sub_species_path = P.species_datum.sub_species.[U.sub_species_choice]

				P.species_datum = new sub_species_path

				SUB_NAME.update(U)

			if(!P.species_datum.sub_species.len)

				for(var/obj/hud/sub_species_changer_up/SUB_UP in U.client.screen)
					del SUB_UP
				for(var/obj/hud/sub_species_changer_down/SUB_DOWN in U.client.screen)
					del SUB_DOWN
				for(var/obj/hud/sub_species_name/SUB_NAME in U.client.screen)
					del SUB_NAME

			for(var/obj/hud/trait/H in U.client.screen)
				U.client.screen -= H
				del H

			for(var/obj/hud/attribute/A in U.client.screen)
				U.client.screen -= A
				del A

			P.attribute_points = 10
			P.agility = 1
			P.tenacity = 1
			P.force = 1
			P.magic = 1
			P.insight = 1
			P.scholarship = 1
			P.personality = 1

			U.update_attributes(U)

			var/i = 1

			for(var/obj/T in P.species_datum.primary_trait)
				var/obj/hud/trait/H = new
				H.update(T)
				H.screen_loc = "CENTER - [4 + i],CENTER - 4"
				U.client.screen += H
				i++

			for(var/obj/T in P.species_datum.secondary_trait)
				var/obj/hud/trait/H = new
				H.update(T)
				H.screen_loc = "CENTER - [4 + i],CENTER - 4"
				U.client.screen += H
				i++

			U.SNAME.update(U)

			U.SDESC.update(U)

			U.update_skin()

			U.update_preview()

	species_changer_down

		icon = 'character_creation.dmi'
		icon_state = "species_changer_down"

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			P.species--
			if(P.species < 1)
				P.species = 4

			if(P.species == SPECIES_HUMAN)

				P.species_datum = new /datum/species/human

			if(P.species == SPECIES_SAIYAN)

				P.has_tail = 1
				P.overlays += /obj/overlay/hair_saiyan_tail
				P.species_datum = new/datum/species/saiyan

			if(P.species == SPECIES_ANDROID)

				P.species_datum = new /datum/species/android

			if(P.species == SPECIES_NAMEKIAN)

				P.species_datum = new /datum/species/namekian

			if(P.species != SPECIES_SAIYAN)
				P.has_tail = 0
				P.overlays -= /obj/overlay/hair_saiyan_tail

			if(P.species_datum.sub_species.len)
				var/obj/hud/sub_species_changer_up/SUB_UP = new
				SUB_UP.screen_loc = "CENTER - 2,CENTER + 3"
				U.client.screen += SUB_UP

				var/obj/hud/sub_species_changer_down/SUB_DOWN = new
				SUB_DOWN.screen_loc = "CENTER - 5,CENTER + 3"
				U.client.screen += SUB_DOWN

				var/obj/hud/sub_species_name/SUB_NAME = new
				SUB_NAME.screen_loc = "CENTER - 4,CENTER + 3"

				U.client.screen += SUB_NAME

				U.sub_species_choice = 1

				var/sub_species_path = P.species_datum.sub_species.[U.sub_species_choice]

				P.species_datum = new sub_species_path

				SUB_NAME.update(U)

			if(!P.species_datum.sub_species.len)

				for(var/obj/hud/sub_species_changer_up/SUB_UP in U.client.screen)
					del SUB_UP
				for(var/obj/hud/sub_species_changer_down/SUB_DOWN in U.client.screen)
					del SUB_DOWN
				for(var/obj/hud/sub_species_name/SUB_NAME in U.client.screen)
					del SUB_NAME

			for(var/obj/hud/trait/H in U.client.screen)
				U.client.screen -= H
				del H

			for(var/obj/hud/attribute/A in U.client.screen)
				U.client.screen -= A
				del A

			P.attribute_points = 10
			P.agility = 1
			P.tenacity = 1
			P.force = 1
			P.magic = 1
			P.insight = 1
			P.scholarship = 1
			P.personality = 1

			U.update_attributes(U)

			var/i = 1

			for(var/obj/T in P.species_datum.primary_trait)
				var/obj/hud/trait/H = new
				H.update(T)
				H.screen_loc = "CENTER - [4 + i],CENTER - 4"
				U.client.screen += H
				i++

			for(var/obj/T in P.species_datum.secondary_trait)
				var/obj/hud/trait/H = new
				H.update(T)
				H.screen_loc = "CENTER - [4 + i],CENTER - 4"
				U.client.screen += H
				i++

			U.update_attributes(U)

			U.SNAME.update(U)

			U.SDESC.update(U)

			U.update_skin()

			U.update_preview()

	skin_color_changer_up

		icon = 'character_creation.dmi'
		icon_state = "skin_changer_up"
		pixel_x = 32

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			P.skin_color++
			if(P.skin_color > 3)
				P.skin_color = 1
			U.update_skin()

			U.update_preview()

	skin_color_changer_down

		icon = 'character_creation.dmi'
		icon_state = "skin_changer_down"
		pixel_x = -32

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			P.skin_color--
			if(P.skin_color < 1)
				P.skin_color = 3
			U.update_skin()

			U.update_preview()

	sex_changer_up

		icon = 'character_creation.dmi'
		icon_state = "sex_changer_up"
		pixel_x = 32

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			P.sex++
			if(P.sex > 2)
				P.sex = 1
			U.update_skin()

			U.update_preview()

	sex_changer_down

		icon = 'character_creation.dmi'
		icon_state = "sex_changer_down"
		pixel_x = -32

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			P.sex--
			if(P.sex < 1)
				P.sex = 2

			U.update_skin()

			U.update_preview()

	hair_style_changer_up

		name = "Hair Style Changer"
		icon = 'character_creation.dmi'
		icon_state = "hair_changer_up"
		pixel_x = 32

		Click()

			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			P.hair_style++
			if(P.hair_style > 1)
				P.hair_style = 0
			P.update_hair()
			U.update_preview()

	hair_style_changer_down

		name = "Hair Style Changer"
		icon = 'character_creation.dmi'
		icon_state = "hair_changer_down"
		pixel_x = -32

		Click()
			var/mob/uninitialized/U = usr
			var/mob/combatant/player/P = U.new_character

			P.hair_style--
			if(P.hair_style < 0)
				P.hair_style = 1
			P.update_hair()
			U.update_preview()


	BG

		bonus_selection

			var/list/bonus_slots = list()

			proc/create_bonus_slots(mob/combatant/player/P)

				for(var/i = 1, i <= 14, i++)

					var/obj/hud/BG/bonus_selection/H = new

					var/column = (i - 1) % 7
					var/row = round((i - 1) / 7)

					H.screen_loc = BONUS_SLOT_LOC
					H.pixel_x = column * BONUS_SLOT_SPACING
					H.pixel_y = -row * BONUS_SLOT_SPACING

					P.client.screen += H
					bonus_slots += H

mob/uninitialized/Login()

	..()
	loc = locate(10, 10, 1)
	//var/obj/hud/BG/bonus_selection/B = new
	//B.create_bonus_slots(src)
