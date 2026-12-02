obj

	OOB

		density = 1

	item

		verb

			Get()
				set src in oview(1)
				src.Move(usr)

			Drop()
				set src in usr
				src.Move(usr.loc)

		wearable

			var
				overlay_path
				equipped = 0
				overlay_appearance
			Drop()
				if(equipped) return
				..()

			Click()

				var/mob/combatant/player/P = usr

				if(loc != P)
					return

				if(!equipped)

					var/obj/overlay/O = new overlay_path
					O.color = src.color
					overlay_appearance = O.appearance
					name = "[name] - Equipped"

					P.overlays += overlay_appearance
					equipped = 1

				else

					P.overlays -= overlay_appearance
					overlay_appearance = null
					name = initial(name)
					equipped = 0

			martial_arts_gi

				name = "Martial Arts Gi"
				icon = 'clothing_MA_gi.dmi'
				overlay_path = /obj/overlay/clothing_martial_arts_gi

			sash

				name = "Sash"
				icon = 'clothing_sash.dmi'
				overlay_path = /obj/overlay/clothing_sash

			shirt

				name = "Shirt"
				icon = 'clothing_shirt.dmi'
				overlay_path = /obj/overlay/clothing_shirt

			shoes

				name = "Shoes"
				icon = 'clothing_shoes.dmi'
				overlay_path = /obj/overlay/clothing_shoes

			boots

				name = "Boots"
				icon = 'clothing_boots.dmi'
				overlay_path = /obj/overlay/clothing_boots

			wrist_bands

				name = "Wristbands"
				icon = 'clothing_wristbands.dmi'
				overlay_path = /obj/overlay/clothing_wristbands