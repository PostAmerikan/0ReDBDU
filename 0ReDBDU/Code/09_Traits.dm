mob/combatant

	verb/toggle_loud_mouth()
		if(/datum/trait/loud_mouth in traits)
			remove_trait(/datum/trait/loud_mouth)

		else
			add_trait(/datum/trait/loud_mouth)

	proc

		add_trait(trait)
			traits += trait
			var/datum/trait/T = new trait
			src << "You have gained the [T.name] trait!"

			del(T)

		remove_trait(trait)
			traits -= trait
			var/datum/trait/T = new trait
			src << "You have lost the [T.name] trait!"

			del(T)

datum/trait
	var/name = ""
	var/desc = ""

	loud_mouth
		name = "Loud Mouth"
		desc = "Makes you talk in uppercase."