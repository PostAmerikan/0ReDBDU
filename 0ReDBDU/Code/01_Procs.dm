proc
	colorize(A, color)
		var/mutable_appearance/MA = new(A)
		var/list/RGB = rgb2num(color)

		var/r_scale = RGB[1] / 255
		var/g_scale = RGB[2] / 255
		var/b_scale = RGB[3] / 255

		MA.color = list(
			1, 0, 0, 0,
			0, 1, 0, 0,
			0, 0, 1, 0,
			0, 0, 0, 1,
			r_scale, g_scale, b_scale, 0
		)

		return MA.appearance

mob/combatant/proc

	update_aura()
		var/mob/combatant/P = src

		// Remove the current aura appearance if one exists.
		if(P.aura_visibility && P.aura_appearance)
			P.overlays -= P.aura_appearance

		// Create and colorize a new aura appearance.
		var/obj/overlay/aura/A = new()

		if(P.is_super_saiyan)
			P.aura_appearance = colorize(A.appearance, COLOR_SSJ)

		else P.aura_appearance = colorize(A.appearance, P.aura_color)

		// Re-apply the updated appearance if the aura is currently active.
		if(P.aura_visibility)
			P.overlays += P.aura_appearance

	update_hair()
		var/mob/combatant/P = src
		P.overlays -= P.hair_appearance
		//P << "update_hair fired"
		if(P.hair_style == HAIR_BALD)
		//	P << "BALD"
			return
		if(P.hair_style == HAIR_GOKU)
		//	P << "GOKU"
			if(P.is_super_saiyan)
				var/obj/overlay/hair_goku_ssj/H = new()
				P.hair_appearance = colorize(H.appearance, COLOR_SSJ)
				P.overlays += P.hair_appearance
				return
			else
				var/obj/overlay/hair_goku/H = new()
				P.hair_appearance = colorize(H.appearance, P.hair_color)
				P.overlays += P.hair_appearance
				return

	update_eyes()
		var/mob/combatant/P = src

		// Remove the current aura appearance if one exists.
		P.overlays -= P.eye_appearance

		// Create and colorize a new aura appearance.
		var/obj/overlay/eyes/A = new()

		if(P.is_super_saiyan)
			P.eye_appearance = colorize(A.appearance, COLOR_SSJ_EYES)

		else	P.eye_appearance = colorize(A.appearance, P.eye_color)

		// Re-apply the updated appearance if the aura is currently active.
		P.overlays += P.eye_appearance