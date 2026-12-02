mob/combatant/player/verb //verbs for the player go here

	Create_Item()
		set category = "Test"

		var/item_type = input(src, "Select an item to create:", "Create Item") as null|anything in typesof(/obj/item)

		if(!item_type)
			return

		var/obj/item/I = new item_type(src)

		I.color = input(src, "Choose a color:", "Item Color", "#FFFFFF") as color

		var/icon/colored_icon = new(I.icon)
		colored_icon.Blend(I.color, ICON_MULTIPLY)
		I.icon = colored_icon

	OOC(msg as text)
		set category = "Chat"
		if(/datum/trait/loud_mouth in traits)
			msg = uppertext(msg)
		world << "<b>[usr.key]</b> OOC: [msg]"

	set_icon_state()
		set category = "Test"
		var/mob/combatant/player/P = usr
		var/state = input(P, "Enter state name", "Set Icon State") as text
		P.icon_state = "[state]"


	attack()
		set category = "Test"
		if(target) dir = get_dir(src, target)
		var/attack = rand(1, 4)
		flick("attack[attack]", usr)

	set_aura_color()
		set category = "Test"
		set name = "Set Aura Color"

		// Get the RGB components of the currently saved color for the input defaults.
		var/mob/combatant/player/P = usr
		var/list/RGB = rgb2num(P.aura_color)

		// Prompt for RGB values.
		var/r = input(P, "Choose Red intensity (0-255):", "Aura Customization", RGB[1]) as num
		var/g = input(P, "Choose Green intensity (0-255):", "Aura Customization", RGB[2]) as num
		var/b = input(P, "Choose Blue intensity (0-255):", "Aura Customization", RGB[3]) as num

		// Clamp and save the new color.
		r = clamp(r, 0, 255)
		g = clamp(g, 0, 255)
		b = clamp(b, 0, 255)

		P.aura_color = rgb(r, g, b)

		P.update_aura()

		P << "Your aura color has been updated!"

	set_hair_color()
		set category = "Test"
		// Get the RGB components of the currently saved color for the input defaults.
		var/mob/combatant/player/P = usr
		var/list/RGB = rgb2num(P.hair_color)

		// Prompt for RGB values.
		var/r = input(P, "Choose Red intensity (0-255):", "Hair Customization", RGB[1]) as num
		var/g = input(P, "Choose Green intensity (0-255):", "Hair Customization", RGB[2]) as num
		var/b = input(P, "Choose Blue intensity (0-255):", "Hair Customization", RGB[3]) as num

		// Clamp and save the new color.
		r = clamp(r, 0, 255)
		g = clamp(g, 0, 255)
		b = clamp(b, 0, 255)

		P.hair_color = rgb(r, g, b)

		P.update_hair()

		P << "Your hair color has been updated!"

	set_eye_color()
		set category = "Test"
		// Get the RGB components of the currently saved color for the input defaults.
		var/mob/combatant/player/P = usr
		var/list/RGB = rgb2num(P.eye_color)

		// Prompt for RGB values.
		var/r = input(P, "Choose Red intensity (0-255):", "Eye Customization", RGB[1]) as num
		var/g = input(P, "Choose Green intensity (0-255):", "Eye Customization", RGB[2]) as num
		var/b = input(P, "Choose Blue intensity (0-255):", "Eye Customization", RGB[3]) as num

		// Clamp and save the new color.
		r = clamp(r, 0, 255)
		g = clamp(g, 0, 255)
		b = clamp(b, 0, 255)

		P.eye_color = rgb(r, g, b)

		P.update_eyes()

		P << "Your eye color has been updated!"

	toggle_aura()
		set category = "Test"
		var/mob/combatant/player/P = usr

		// If they don't have an aura appearance yet, build it from their saved color.
		if(!P.aura_appearance)
			var/obj/overlay/aura/A = new()
			P.aura_appearance = colorize(A.appearance, P.aura_color)

		if(P.aura_visibility == 0)
			// Add the unique colored appearance instead of the raw type path.
			P.overlays += P.aura_appearance
			P.aura_visibility ++
			usr << "You toggle your aura on."
		else
			// Remove the unique colored appearance.
			P.overlays -= P.aura_appearance
			P.aura_visibility --
			usr << "You toggle your aura off."

	go_super_saiyan()
		set category = "Test"
		var/mob/combatant/P = usr

		if(!P.is_super_saiyan)
			P.is_super_saiyan ++
			P.update_aura()
			P.update_hair()
			P.update_eyes()

		else
			P << "You are already a super saiyan!"

	revert()
		set category = "Test"
		var/mob/combatant/P = usr

		if(P.is_super_saiyan)
			P.is_super_saiyan --
			P.update_aura()
			P.update_hair()
			P.update_eyes()

		else
			P << "You are already in base form!"

	power_level()
		set category = "Test"
		var/mob/combatant/player/P = usr
		var/sum = P.agility + P.tenacity + P.force
		var/power_level = sum * (10 ** P.tier_of_power)
		usr << "Your power level is [power_level]!"

	increase_stat()
		set category = "Test"
		var/mob/combatant/player/P = usr
		var/stat = input("Which stat do you want to increase?") as null|anything in list(
			"Agility",
			"Tenacity",
			"Force",
			"Energy",
			"Magic",
			"Insight",
			"Scholarship",
			"Tier of Power"
		)
		if(!stat)
			return
		switch(stat)
			if("Agility")
				P.agility ++
				P << "<span class='notice'>Agility increased by 1! New value: [P.agility]</span>"
			if("Tenacity")
				P.tenacity ++
				P << "<span class='notice'>Tenacity increased by 1! New value: [P.tenacity]</span>"
			if("Force")
				P.force ++
				P << "<span class='notice'>Force increased by 1! New value: [P.force]</span>"
			if("Magic")
				P.magic ++
				P << "<span class='notice'>Magic increased by 1! New value: [P.magic]</span>"
			if("Insight")
				P.insight ++
				P << "<span class='notice'>Insight increased by 1! New value: [P.insight]</span>"
			if("Scholarship")
				P.scholarship ++
				P << "<span class='notice'>Scholarship increased by 1! New value: [P.scholarship]</span>"
			if("Tier of Power")
				P.tier_of_power ++
				P << "<span class='notice'>Tier of Power increased by 1! New value: [P.tier_of_power]</span>"
