obj/talent

	proc/prereq(mob/combatant/player/P)
		return 1

	counter

		wild_counter

			name = "Wild Counter"
			desc = "Able to defend and attack in the same motion, you respond to being attacked with an attack of your own!"
			//–Prerequisites: N/A
			//(1)-[Triggered, 1/Round]: When you successfully avoid an Attacking Maneuver through the Parry effect of the Defend Maneuver, you can use the Basic Attack Maneuver against the attacking Opponent as an Out-of-Sequence Maneuver.

	damaging

		bruising_wound

			name = "Bruising Wound"
			desc = "The power behind your strikes leaves a lasting mark on your opponents."

			prereq(mob/combatant/player/P)
				if(P.force >= 4 || P.magic >= 4)
					return 1
				return 0
			//–Prerequisites: Force and/or Magic Score of 4+
			//(1)-[Passive]: Increase the Dice Category of your Critical Result Extra Dice by 1 Category for your Wound Rolls.
			//(2)-[Triggered, 1/Round]: If your Wound Roll’s Natural Result is 1 below the Critical Target, score a Critical Result on that Wound Roll.

	dodging

		cunning_dodge

			name = "Cunning Dodge"
			desc = "Masterfully skilled at evading attacks, you duck and weave out of the way of any incoming assault."

			prereq(mob/combatant/player/P)
				if(P.agility >= 4)
					return 1
				return 0
			//–Prerequisites: Agility Score of 4+
			//(1)-[Passive]: Increase the Dice Category of your Critical Result Extra Dice by 1 Category for your Dodge Rolls.
			//(2)-[Triggered, 1/Round]: If your Dodge Roll’s Natural Result is 1 below the Critical Target, score a Critical Result on that Dodge Roll.

	durability

		effective_defenses
			name = "Effective Defenses"
			desc = "Able to withstand damage more efficiently than most, you are nearly indestructible."
			//–Prerequisites: N/A
			//(1)-[Passive]: Reduce the Ki Point Cost for the Guard option of the Defend Maneuver by 2(T).
			//(2)-[Passive]: Increase your Soak Value by 2(T) (before any calculations) for the duration of an Attacking Maneuver that targets you if you use the Defend Maneuver in response to it.

		resilience
			name = "Resilience"
			desc = "Able to bounce back from damage more easily than most, you are exceptionally good at ignoring injuries."

			prereq(mob/combatant/player/P)
				if(P.tenacity >= 4)
					return 1
				return 0
			//–Prerequisites: Tenacity Score 6+
			//(1)-[Passive]: Increase your Soak Value by 1(bT).
			//(2)-[Passive]: Increase the amount of Life Points regained through a Healing Surge by 1d10(T).