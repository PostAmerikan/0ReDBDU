obj/bonus

	var
		bonus

	scholarship_1

		name = "Scholarship +1"
		bonus = 1

	personality_1

		name = "Personality +1"
		bonus = 1

	agility_2

		name = "Agility +2"
		bonus = 2

	tenacity_2

		name = "Tenacity +2"
		bonus = 2

obj/trait

	var/option = null
	var/multioption = null
	var/species

	secondary_trait/racial_factors

		alternate_upbringing

			option = list(
			new /obj/trait/secondary_trait/racial_factors/alternate_upbringing/earthling,
			new /obj/trait/secondary_trait/racial_factors/alternate_upbringing/namekian,
			new /obj/trait/secondary_trait/racial_factors/alternate_upbringing/saiyan
			)

			earthling

				name = "Earthling-Raised"
				desc = "Under the skilled guidance of Earthlings, you have absorbed their tenacious tendency to adapt to any situation."

				option = null

			namekian

				name = "Namekian-Raised"
				desc = "Living in a peaceful environment raising Ajisa trees with the Namekians, you practiced patience, analysis, and keeping a cool head under pressure."

				option = null

			saiyan

				name = "Saiyan-Raised"
				desc = "Trained relentlessly by the proud warrior Saiyans, you have earned your right to call yourself a warrior."

				option = null

	primary_trait

		technological_being

			name = "Technological Being"
			species = SPECIES_ANDROID
			desc = "Created by or enhanced by technology, Androids aren’t natural entities- or at least, not entirely."
			option
			multioption

		energy_core

			name = "Energy Core"
			species = SPECIES_ANDROID
			desc = "Powered by an internal core of some variety, Androids’ bodies are fueled by an inorganic energy source that grants them special abilities."
			option

		earthling_resolve

			name = "Earthling Resolve"
			species = SPECIES_HUMAN
			desc = "Earthlings have immeasurable and unbreakable determination to protect life, their allies, and their world. As an Earthling, you will never give up, and you will never back down."

		quick_to_master

			name = "Quick to Master"
			species = SPECIES_HUMAN
			desc = "Earthlings are known for their ability to learn fast and effectively. This allows for them to specialize in certain skills, while also adopting the ability to adjust their techniques on the fly."
			option

		born_for_battle

			name = "Born for Battle"
			species = SPECIES_SAIYAN
			desc = "A warrior race evolved for eternal combat, Saiyans adapt as battle wears on, allowing them to adjust to the fight before them and grow stronger the longer they fight for."

		saiyan_heritage

			name = "Saiyan Heritage"
			species = SPECIES_SAIYAN
			desc = "A warrior race evolved with a monkey-like tail which, in the light of the full moon, allows them to transform into the mighty Oozaru, Saiyans are extremely hard to kill."
			option

		namekian_biology

			name = "Namekian Biology"
			species = SPECIES_NAMEKIAN
			desc = "Namekians possess the unique ability to rapidly expand and divide their cells at will, allowing them to regrow limbs, stretch or grow to gigantic proportions, or regenerate damage with a thought, so long as their heads are intact. They also possess exceptional hearing."

		intelligent_fighter

			name = "Intelligent Fighter"
			species = SPECIES_NAMEKIAN
			desc = "Known as some of the most intelligent fighters in the universe, the Namekian people can quickly learn the fighting style of their opponent and use that knowledge to find openings others may miss."

	secondary_trait

		lock_on

			name = "Lock On"
			species = SPECIES_ANDROID
			desc = "Whether by sheer single-mindedness or via their on-board computers, Androids can hone in on a single target and find their weak spots."

		damage_inhibitor

			name = "Damage Inhibitor"
			species = SPECIES_ANDROID
			desc = "Durable and reinforced (often with metal), Androids can shrug off damage more easily than most."

		functional_purpose
			name = "Functional Purpose"
			species = SPECIES_ANDROID
			desc = "Specialization allows the diversity of Android designs to truly shine, allowing each Android to excel far and above others in one specific area of expertise."
			option

		last_resort

			name = "Last Resort"
			species = SPECIES_HUMAN
			desc =	"No matter the situation, no matter how grim it looks, an Earthling can dig deep and draw out an unexpected wellspring of power."

		experienced_fighter

			name = "Experienced Fighter"
			species = SPECIES_HUMAN
			desc =	"Many Earthlings that train in combat spend years honing a particular skill, allowing them to keep up with other races despite their disadvantages."

		eye_of_the_dragon

			name = "Eye of the Dragon"
			species = SPECIES_HUMAN
			desc = "Earthlings are as varied as the many cities and locales on their home planet, Earth, but one thing is always certain: what they lack in raw power, they make up for with hard work."
			option = list(
			new /obj/trait/secondary_trait/eye_of_the_dragon/way_of_the_warrior,
			new /obj/trait/secondary_trait/eye_of_the_dragon/way_of_the_mystic
			)

			way_of_the_warrior
				name = "Way of the Warrior"
				desc = "When you use the Signature Technique Maneuver, you may reduce your Life Points by up to 10(bT) to gain a free Ki Wager on this Attacking Maneuver equal to the reduction."
				option = null

			/*way_of_the_serene
				name = ""
				desc = ""
				option = null

			way_of_the_fury
				name = ""
				desc = ""
				option = null

			way_of_the_elements
				name = ""
				desc = ""
				option = null*/

			way_of_the_mystic
				name = "Way of the Mystic"
				desc = "Reduce the TP Cost of all Unique Abilities by 5 TP."
				option = null

			/*way_of_the_weaponmaster
				name = ""
				desc = ""
				option = null

			way_of_the_pilot
				name = ""
				desc = ""
				option = null*/


		warriors_pride

			name = "Warrior’s Pride"
			species = SPECIES_SAIYAN
			desc = "A proud race of warriors, Saiyans often hold their reputation above all else, believing themselves superior to all others in the heat of battle."

		blood_of_the_warrior

			name = "Blood of the Warrior"
			species = SPECIES_SAIYAN
			desc = "With their constant fighting, Saiyans evolved to grow stronger the more damage they take, allowing them to survive battles they would otherwise have lost."

		powerful_physique

			name = "Powerful Physique"
			species = SPECIES_SAIYAN
			desc = "With strong bodies built for battle, Saiyans can endure massive blows and continue to dish out great amounts of damage."

		namekian_techniques

			name = "Namekian Techniques"
			species = SPECIES_NAMEKIAN
			desc = "Known for their magical prowess, even among their warriors, this peace-loving race has developed certain techniques over time for both times of peace and times of war."

		telepathic_warning

			name = "Telepathic Warning"
			species = SPECIES_NAMEKIAN
			desc = "With their inherent grasp of telepathy and their peaceful, social nature, Namekians are capable of great feats of teamwork, helping each other to avoid attacks."

		refined_combat

			name = "Refined Combat"
			species = SPECIES_NAMEKIAN
			desc = "Literally bred for battle, Warriors train from birth to protect their brethren from any threats to their people and their planet."

		spirit_of_namek

			name = "Spirit of Namek"
			species = SPECIES_NAMEKIAN
			desc = "Known for their greater magical prowess and their healing powers, Dragon Clan Namekians focus on supporting their Warrior brethren from the rear."

datum/species

	var

		name = ""
		desc = ""
		agility = 0
		tenacity = 0
		force = 0
		magic = 0
		insight = 0
		scholarship = 0
		personality = 0
		species_life_modifier = 0
		skill_ranks = 0
		subname = ""
		list/available_genotypes = list()
		list/primary_trait = list()
		list/secondary_trait = list()
		list/available_bonuses = list()
		list/sub_species = list()
		list/racial_factors = list()

	proc

		add_stats(mob/combatant/P)  //proc to adjust players' stats
			if(agility) P.agility = agility + P.agility  //if a value >0, then add stat
			if(tenacity) P.tenacity = tenacity + P.tenacity
			if(force) P.force = force + P.force
			if(magic) P.magic = magic + P.magic
			if(insight) P.insight = insight + P.insight
			if(scholarship) P.scholarship = scholarship + P.scholarship
			if(personality) P.personality = personality + P.personality
			if(skill_ranks) P.skill_ranks = skill_ranks + P.skill_ranks

	saiyan

		name = "Saiyan"
		desc = "Saiyans are known for their natural combat prowess and ability to improve after each battle. Always searching for a good- yet fair- fight, Saiyan characters will always be eager for a challenge. Their fierce determination and instinct for combat make them formidable warriors."
		agility = 1
		tenacity = 2
		force = 2
		magic = 0
		insight = 0
		scholarship = 0
		personality = 0
		species_life_modifier = 3
		skill_ranks = 2

		racial_factors = list(
			new /obj/trait/secondary_trait/racial_factors/alternate_upbringing
		)

		primary_trait = list(
			new /obj/trait/primary_trait/born_for_battle,
			new /obj/trait/primary_trait/saiyan_heritage
		)
		secondary_trait = list(
			new /obj/trait/secondary_trait/warriors_pride,
			new /obj/trait/secondary_trait/blood_of_the_warrior,
			new /obj/trait/secondary_trait/powerful_physique
		)

	namekian

		name = "Namekian"
		desc = "Namekians are able to recover from physical damage quickly and even regrow lost limbs. They also possess incredible hearing and great resistance to colder climates. In addition to these abilities, Namekians rarely eat, if at all, typically sustaining themselves through little more than water."
		agility = 0
		tenacity = 2
		force = 0
		magic = 0
		insight = 2
		scholarship = 0
		personality = 0
		species_life_modifier = 5
		skill_ranks = 3

		racial_factors = list(
			new /obj/trait/secondary_trait/racial_factors/alternate_upbringing
		)

		sub_species = list(
			/datum/species/namekian/dragon_clan,
			/datum/species/namekian/warrior_clan
  		)

		primary_trait = list(
			new /obj/trait/primary_trait/namekian_biology,
			new /obj/trait/primary_trait/intelligent_fighter
		)

		secondary_trait = list(
			new /obj/trait/secondary_trait/namekian_techniques,
			new /obj/trait/secondary_trait/telepathic_warning
		)


		dragon_clan //sub race

			subname = "Dragon"

			secondary_trait = list(
				new /obj/trait/secondary_trait/namekian_techniques,
				new /obj/trait/secondary_trait/telepathic_warning,
				new /obj/trait/secondary_trait/spirit_of_namek
			)

		warrior_clan //sub race

			subname = "Warrior"

			secondary_trait = list(
				new /obj/trait/secondary_trait/namekian_techniques,
				new /obj/trait/secondary_trait/telepathic_warning,
				new /obj/trait/secondary_trait/refined_combat
			)


	android

		name = "Android"
		desc = "Androids are said to possess unlimited energy and eternal life. Due to their inorganic nature, they also have no aura or ki to sense. Their mechanical bodies grant them endurance, allowing them to fight for extended periods without suffering the fatigue that affects most living combatants."
		agility = 0
		tenacity = 2
		force = 2
		magic = 0
		insight = 1
		scholarship = 0
		personality = 0
		species_life_modifier = 4
		skill_ranks = 3

		racial_factors = list()

		primary_trait = list(
			new /obj/trait/primary_trait/technological_being,
			new /obj/trait/primary_trait/energy_core
		)
		secondary_trait = list(
			new /obj/trait/secondary_trait/lock_on,
			new /obj/trait/secondary_trait/damage_inhibitor,
			new /obj/trait/secondary_trait/functional_purpose
		)


	human

		name = "Earthling"
		desc = "Earthlings are considerably adaptable in combat and noted as being more skilled than most races at both learning ki control and creating techniques. They are typically perceived as weak but can take and deal much more damage than other species believe."
		agility = 0
		tenacity = 0
		insight = 2
		scholarship = 0
		personality = 0
		species_life_modifier = 4
		skill_ranks = 4

		racial_factors = list(
			new /obj/trait/secondary_trait/racial_factors/alternate_upbringing
		)

		available_bonuses = list(
			new /obj/bonus/agility_2,
			new /obj/bonus/tenacity_2,
			new /obj/bonus/personality_1,
			new /obj/bonus/scholarship_1
		)

		primary_trait = list(
			new /obj/trait/primary_trait/earthling_resolve,
			new /obj/trait/primary_trait/quick_to_master
		)
		secondary_trait = list(
			new /obj/trait/secondary_trait/last_resort,
			new /obj/trait/secondary_trait/experienced_fighter,
			new /obj/trait/secondary_trait/eye_of_the_dragon
		)


		proc/on_gain(mob/combatant/P)  //this is meant to be called before stats are adjusted


			var/choice = input(P, "Choose one:", "Human") as null|anything in list(
				"Agility +2",
				"Tenacity +2"
			)

			if(choice == "Agility +2")
				agility = 2

			else if(choice == "Tenacity +2")
				tenacity = 2

			choice = input(P, "Choose one:", "Human") as null|anything in list(
				"Scholarship +1",
				"Personality +1"
			)

			if(choice == "Scholarship +1")

				scholarship = 1

			else if(choice == "Personality +1")

				personality = 1
