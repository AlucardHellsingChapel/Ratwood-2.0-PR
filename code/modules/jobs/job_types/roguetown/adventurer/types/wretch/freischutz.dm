#define VITAE_PER_DRINK 300
#define FREISCHUTZ_VITAE_PER_HIT 90

/datum/advclass/wretch/freischutz
	name = "Freischütz"
	tutorial = "Having been given Cain's GIFT, you came to be known as a lycker. With a quick mastery over your newfound abilities, you liberated the weapon through questionable means. The consequences of your actions are carried with you, only growing with each step forwards, seeping into the dirt you walk across like the blood you've spilt, poisoning the earth. You do not intend to redeem yourself, or change what you've done. Instead, you will show those who come across you the power of this blood-forged weapon."
	allowed_sexes = list(MALE, FEMALE)
	disallowed_races = list(RACES_CONSTRUCT RACES_DESPISED RACES_OOZE)
	outfit = /datum/outfit/job/roguetown/wretch/twilight_blood_raider
	category_tags = list(CTAG_WRETCH)
	class_select_category = CLASS_CAT_RANGER
	traits_applied = list(TRAIT_DODGEEXPERT, TRAIT_ARCYNE)
	maximum_possible_slots = 1

	cmode_music = sound("sound/music/combat_freischutz.ogg")
	subclass_stats = list(
		STATKEY_WIL = 2,
		STATKEY_SPD = 2,
		STATKEY_PER = 2,
		STATKEY_INT = 1
	)
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 0, "minor" = 0, "utilities" = 0) // it's for bloodlock charging
	subclass_skills = list(
		/datum/skill/combat/firearms = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/polearms = SKILL_LEVEL_APPRENTICE,
		/datum/skill/combat/swords = SKILL_LEVEL_EXPERT,
		/datum/skill/combat/knives = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/wrestling = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/combat/unarmed = SKILL_LEVEL_APPRENTICE,
		/datum/skill/magic/arcane = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/climbing = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/swimming = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/reading = SKILL_LEVEL_NOVICE,
		/datum/skill/misc/athletics = SKILL_LEVEL_EXPERT,
		/datum/skill/misc/tracking = SKILL_LEVEL_JOURNEYMAN,
		/datum/skill/misc/sneaking = SKILL_LEVEL_APPRENTICE,
		/datum/skill/misc/medicine = SKILL_LEVEL_APPRENTICE,
	)

/datum/outfit/job/roguetown/wretch/twilight_blood_raider/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_notice("You are the X'th vessel to have fallen victim to the weapon's grasp. It whispers to you, it commands you. It is a spirit with a name you cannot understand, yet you listen. It is your master and your protector. It is your König."))
	H.adjust_blindness(-3)

	H.set_blindness(0)
	backl = /obj/item/storage/backpack/rogue/satchel/black
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle/bloodraider
	head = /obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/bloodraider
	armor = /obj/item/clothing/suit/roguetown/armor/plate/fluted/zizo/bloodraider
	pants = /obj/item/clothing/under/roguetown/platelegs/zizo/bloodraider
	gloves = /obj/item/clothing/gloves/roguetown/plate/zizo/bloodraider
	r_hand = /obj/item/rogueweapon/sword/rapier/freischutz
	belt = /obj/item/storage/belt/rogue/leather/double
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/rogue/healthpot = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel = 1,
		/obj/item/rope/chain = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/chalk = 1,
		/obj/item/rogueweapon/spellbook = 1)
	H.set_patron(/datum/patron/inhumen/zizo)
	ADD_TRAIT(H, TRAIT_NOHUNGER, "bloodraider")
	ADD_TRAIT(H, TRAIT_NOBREATH, "bloodraider")
	ADD_TRAIT(H, TRAIT_VAMPBITE, "bloodraider")
	ADD_TRAIT(H, TRAIT_NASTY_EATER, "bloodraider")
	ADD_TRAIT(H, TRAIT_DARKVISION, "bloodraider")
	ADD_TRAIT(H, TRAIT_NOSLEEP, "bloodraider")
	ADD_TRAIT(H, TRAIT_SILVER_WEAK, "bloodraider")
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/zizo/bloodraider
	wrists = /obj/item/clothing/wrists/roguetown/bracers/zizo/bloodraider
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/bloodraider
	beltr = /obj/item/quiver/bullet
	beltl = /obj/item/rogueweapon/scabbard/sword
	H.grant_language(/datum/language/undead)

	H.set_maxbloodpool(3500)
	H.hud_used?.shutdown_bloodpool()
	H.hud_used?.initialize_bloodpool()
	H.hud_used?.bloodpool.set_fill_color("#510000")
	H.set_bloodpool(H.get_maxbloodpool())

	RegisterSignal(H, COMSIG_LIVING_DRINKED_LIMB_BLOOD, PROC_REF(on_drink_blood))
	if(H.mind)
		H.adjust_skillrank_up_to(/datum/skill/magic/blood, 4, TRUE)
		var/datum/antagonist/vampire/new_antag = new /datum/antagonist/vampire(generation = GENERATION_NEONATE)
		new_antag.can_sire = FALSE
		new_antag.default_clan = /datum/clan/blood_raider
		new_antag.clan_selected = TRUE
		H.mind.add_antag_datum(new_antag)

/datum/outfit/job/roguetown/wretch/twilight_blood_raider/proc/on_drink_blood(mob/living/drinker, mob/living/target)
	SIGNAL_HANDLER

	drinker.adjust_bloodpool(VITAE_PER_DRINK)

#undef VITAE_PER_DRINK

// ARMOR

/obj/item/clothing/neck/roguetown/chaincoif/chainmantle/bloodraider
	name = "raider's chain mantle"
	desc = "A thicker and more durable piece of neck protection that also covers the mouth when pulled up."
	icon_state = "bloodchainmantle"
	item_state = "bloodchainmantle"
	icon = 'icons/roguetown/clothing/neck.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/neck.dmi'

/obj/item/clothing/neck/roguetown/chaincoif/chainmantle/bloodraider/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/bloodraider
	name = "raider's helmet"
	desc = "A darksteel helmet that doesn't obstruct the wearer's vision. Fitted with a sharp horn for the most desperate situations."
	icon = 'icons/roguetown/clothing/head.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/head.dmi'
	icon_state = "bloodhelmet"
	item_state = "bloodhelmet"
	adjustable = CANT_CADJUST
	armor_class = ARMOR_CLASS_LIGHT
	max_integrity = ARMOR_INT_HELMET_ANTAG - 300
	flags_inv = HIDEEARS|HIDEFACE|HIDESNOUT|HIDEFACIALHAIR
	unenchantable = FALSE
	var/active_item = FALSE

/obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/bloodraider/ComponentInitialize()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/bloodraider/equipped(mob/living/user, slot)
	. = ..()
	if(slot == SLOT_HEAD)
		active_item = TRUE
		ADD_TRAIT(user, TRAIT_BITERHELM, TRAIT_GENERIC)
		to_chat(user, span_red("Unholy strands of darksteel worm into your flesh as the visor chitters. Her symbiotic malice tightens your jaw with predatory intent.."))
	return

/obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/bloodraider/dropped(mob/living/user)
	..()
	if(!active_item)
		return
	active_item = FALSE
	REMOVE_TRAIT(user, TRAIT_BITERHELM, TRAIT_GENERIC)
	to_chat(user, span_red("..and like that, the darksteel strands recede back into the helmet. Her oppressive grip releases your jaw, leaving a cold, hollow ache."))

/obj/item/clothing/suit/roguetown/armor/plate/fluted/zizo/bloodraider
	name = "raider's cuirass"
	desc = "An elegant cuirass that doesn't restrict movement, intimidates enemies, and is simply beautiful. What more could you need?"
	icon = 'icons/roguetown/clothing/armor.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/armor.dmi'
	icon_state = "bloodcuirass"
	item_state = "bloodcuirass"
	body_parts_covered = COVERAGE_ALL_BUT_HANDFEET
	max_integrity = ARMOR_INT_CHEST_PLATE_ANTAG - 400
	armor_class = ARMOR_CLASS_LIGHT
	unenchantable = FALSE
	smelt_bar_num = 1

/obj/item/clothing/suit/roguetown/armor/plate/cuirass/bloodraider/ComponentInitialize()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/under/roguetown/platelegs/zizo/bloodraider
	name = "raider's splinted leggings"
	desc = "Raider's best friend, designed to protect the legs while still providing almost complete free range of movement."
	icon = 'icons/roguetown/clothing/pants.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/pants.dmi'
	icon_state = "bloodsplintlegs"
	item_state = "bloodsplintlegs"
	max_integrity = ARMOR_INT_CHEST_LIGHT_ANTAG
	armor = ARMOR_BRIGANDINE
	armor_class = ARMOR_CLASS_LIGHT
	unenchantable = FALSE
	resistance_flags = null

/obj/item/clothing/under/roguetown/platelegs/zizo/bloodraider/ComponentInitialize()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/under/roguetown/platelegs/zizo/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_PLATE_STEP, 8)

/obj/item/clothing/gloves/roguetown/plate/zizo/bloodraider
	name = "raider's gauntlets"
	desc = "Clawed plate gauntlets, capable of tormenting N'wah with their tips."
	icon = 'icons/roguetown/clothing/gloves.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/gloves.dmi'
	icon_state = "bloodgauntlets"
	item_state = "bloodgauntlets"
	armor_class = ARMOR_CLASS_LIGHT
	unenchantable = FALSE

/obj/item/clothing/gloves/roguetown/plate/zizo/bloodraider/ComponentInitialize()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/shoes/roguetown/boots/armor/zizo/bloodraider
	name = "raider's boots"
	desc = "Custom-fitted sabatons, made from a series of interlinking darksteel plates."
	icon = 'icons/roguetown/clothing/feet.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/feet.dmi'
	icon_state = "bloodboots"
	item_state = "bloodboots"
	armor = ARMOR_PLATE
	armor_class = ARMOR_CLASS_LIGHT
	unenchantable = FALSE

/obj/item/clothing/shoes/roguetown/boots/armor/zizo/bloodraider/ComponentInitialize()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/wrists/roguetown/bracers/zizo/bloodraider
	name = "raider's bracers"
	desc = "A pair of steel vambraces, protecting the arms from blows-most-foul. Painted in black and red"
	icon = 'icons/roguetown/clothing/wrists.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/wrists.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/wrists.dmi'
	icon_state = "bloodbracers"
	item_state = "bloodbracers"
	allowed_race = NON_DWARVEN_RACE_TYPES
	armor_class = ARMOR_CLASS_LIGHT
	unenchantable = FALSE

/obj/item/clothing/wrists/roguetown/bracers/zizo/bloodraider/ComponentInitialize()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/suit/roguetown/armor/gambeson/bloodraider
	name = "raider's gambeson"
	desc = "A strong loosely worn quilted shirt that places little weight on the arms and legs, usually worn for protection from spiders "
	icon = 'icons/roguetown/clothing/shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/shirts.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/shirts.dmi'
	icon_state = "bloodgambeson"
	color = null
	max_integrity = ARMOR_INT_CHEST_LIGHT_ANTAG

/obj/item/clothing/suit/roguetown/armor/gambeson/bloodraider/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

// Sword

/obj/item/rogueweapon/sword/rapier/freischutz
	name = "'The Black Hand'"
	desc = ""
	icon_state = "bloodsword"
	sheathe_icon = "zizorapier"
	unenchantable = TRUE
	possible_item_intents = list(/datum/intent/sword/cut, /datum/intent/sword/thrust/rapier, /datum/intent/sword/thrust/rapier/lunge, /datum/intent/sword/strike)
	gripped_intents = list(/datum/intent/sword/thrust/estoc, /datum/intent/sword/thrust/estoc/lunge, /datum/intent/sword/strike)
	force = 25
	force_wielded = 30
	max_blade_int = 300
	max_integrity = 300

/obj/item/rogueweapon/sword/rapier/freischutz/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "SWORD")
	RegisterSignal(src, COMSIG_ITEM_ATTACK_EFFECT_SELF, PROC_REF(on_flesh_hit))

/obj/item/rogueweapon/sword/rapier/freischutz/proc/on_flesh_hit(obj/item/source, mob/living/user, obj/item/bodypart/affecting, datum/intent/intent, mob/living/victim, selzone)
	SIGNAL_HANDLER
	if(!HAS_TRAIT(user, TRAIT_VAMPBITE) || !affecting || affecting.status != BODYPART_ORGANIC || victim == user)
		return
	var/vitae_drained = min(FREISCHUTZ_VITAE_PER_HIT, victim.get_bloodpool())
	if(vitae_drained <= 0)
		return
	victim.adjust_bloodpool(-vitae_drained)
	user.adjust_bloodpool(vitae_drained)

#undef FREISCHUTZ_VITAE_PER_HIT
