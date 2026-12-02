obj/hud
	icon = 'HUD.dmi'
	layer = HUD_LAYER

	reticle

		icon_state = "reticle"
		layer = UNDER_HUD_LAYER

	BG
		icon_state = "HUDBG"
		layer = UNDER_HUD_LAYER

/*mob
    Login()
        ..()

        var/obj/hud/BG/BG = new
        BG.screen_loc = "CENTER"
        client.screen += BG*/