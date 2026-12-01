#define VITAE_PER_DRINK 300
#define FREISCHUTZ_VITAE_PER_HIT 90

/datum/advclass/wretch/freischutz
	name = "Freischütz"
	tutorial = "Having been given Cain's GIFT, you came to be known as a lycker. With a quick mastery over your newfound abilities, you liberated the weapon through questionable means. The consequences of your actions are carried with you, only growing with each step forwards, seeping into the dirt you walk across like the blood you've spilt, poisoning the earth. You do not intend to redeem yourself, or change what you've done. Instead, you will show those who come across you the power of this blood-forged weapon."
	allowed_sexes = list(MALE, FEMALE)
	disallowed_races = list(RACES_CONSTRUCT RACES_DESPISED RACES_OOZE)
	outfit = /datum/outfit/job/roguetown/wretch/freischutz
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

/datum/outfit/job/roguetown/wretch/freischutz/pre_equip(mob/living/carbon/human/H)
	..()
	to_chat(H, span_notice("You are the X'th vessel to have fallen victim to the weapon's grasp. It whispers to you, it commands you. It is a spirit that has not yet given you its name, yet you listen. It is your master and your protector. It is your König."))
	H.adjust_blindness(-3)

	H.set_blindness(0)
	backl = /obj/item/storage/backpack/rogue/satchel/black
	backr = /obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle/freischutz
	head = /obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/freischutz
	armor = /obj/item/clothing/suit/roguetown/armor/plate/fluted/zizo/freischutz
	pants = /obj/item/clothing/under/roguetown/platelegs/zizo/freischutz
	gloves = /obj/item/clothing/gloves/roguetown/plate/zizo/freischutz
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
	ADD_TRAIT(H, TRAIT_NOHUNGER, "freischutz")
	ADD_TRAIT(H, TRAIT_NOBREATH, "freischutz")
	ADD_TRAIT(H, TRAIT_VAMPBITE, "freischutz")
	ADD_TRAIT(H, TRAIT_NASTY_EATER, "freischutz")
	ADD_TRAIT(H, TRAIT_DARKVISION, "freischutz")
	ADD_TRAIT(H, TRAIT_NOSLEEP, "freischutz")
	ADD_TRAIT(H, TRAIT_SILVER_WEAK, "freischutz")
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/zizo/freischutz
	wrists = /obj/item/clothing/wrists/roguetown/bracers/zizo/freischutz
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/freischutz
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

/datum/outfit/job/roguetown/wretch/freischutz/proc/on_drink_blood(mob/living/drinker, mob/living/target)
	SIGNAL_HANDLER

	drinker.adjust_bloodpool(VITAE_PER_DRINK)

#undef VITAE_PER_DRINK

// ARMOR

/obj/item/clothing/neck/roguetown/chaincoif/chainmantle/freischutz
	name = "raider's chain mantle"
	desc = "A thicker and more durable piece of neck protection that also covers the mouth when pulled up."
	icon_state = "bloodchainmantle"
	item_state = "bloodchainmantle"
	icon = 'icons/roguetown/clothing/neck.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/neck.dmi'

/obj/item/clothing/neck/roguetown/chaincoif/chainmantle/freischutz/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/freischutz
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

/obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/freischutz/ComponentInitialize()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/freischutz/equipped(mob/living/user, slot)
	. = ..()
	if(slot == SLOT_HEAD)
		active_item = TRUE
		ADD_TRAIT(user, TRAIT_BITERHELM, TRAIT_GENERIC)
		to_chat(user, span_red("Unholy strands of darksteel worm into your flesh as the visor chitters. Her symbiotic malice tightens your jaw with predatory intent.."))
	return

/obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/freischutz/dropped(mob/living/user)
	..()
	if(!active_item)
		return
	active_item = FALSE
	REMOVE_TRAIT(user, TRAIT_BITERHELM, TRAIT_GENERIC)
	to_chat(user, span_red("..and like that, the darksteel strands recede back into the helmet. Her oppressive grip releases your jaw, leaving a cold, hollow ache."))

/obj/item/clothing/suit/roguetown/armor/plate/fluted/zizo/freischutz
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

/obj/item/clothing/suit/roguetown/armor/plate/fluted/zizo/freischutz/ComponentInitialize()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/under/roguetown/platelegs/zizo/freischutz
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

/obj/item/clothing/under/roguetown/platelegs/zizo/freischutz/ComponentInitialize()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/under/roguetown/platelegs/zizo/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/item_equipped_movement_rustle, SFX_PLATE_STEP, 8)

/obj/item/clothing/gloves/roguetown/plate/zizo/freischutz
	name = "raider's gauntlets"
	desc = "Clawed plate gauntlets, capable of tormenting N'wah with their tips."
	icon = 'icons/roguetown/clothing/gloves.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/gloves.dmi'
	icon_state = "bloodgauntlets"
	item_state = "bloodgauntlets"
	armor_class = ARMOR_CLASS_LIGHT
	unenchantable = FALSE

/obj/item/clothing/gloves/roguetown/plate/zizo/freischutz/ComponentInitialize()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/shoes/roguetown/boots/armor/zizo/freischutz
	name = "raider's boots"
	desc = "Custom-fitted sabatons, made from a series of interlinking darksteel plates."
	icon = 'icons/roguetown/clothing/feet.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/feet.dmi'
	icon_state = "bloodboots"
	item_state = "bloodboots"
	armor = ARMOR_PLATE
	armor_class = ARMOR_CLASS_LIGHT
	unenchantable = FALSE

/obj/item/clothing/shoes/roguetown/boots/armor/zizo/freischutz/ComponentInitialize()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/wrists/roguetown/bracers/zizo/freischutz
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

/obj/item/clothing/wrists/roguetown/bracers/zizo/freischutz/ComponentInitialize()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

/obj/item/clothing/suit/roguetown/armor/gambeson/freischutz
	name = "raider's gambeson"
	desc = "A strong loosely worn quilted shirt that places little weight on the arms and legs, usually worn for protection from spiders "
	icon = 'icons/roguetown/clothing/shirts.dmi'
	mob_overlay_icon = 'icons/roguetown/clothing/onmob/shirts.dmi'
	sleeved = 'icons/roguetown/clothing/onmob/shirts.dmi'
	icon_state = "bloodgambeson"
	color = null
	max_integrity = ARMOR_INT_CHEST_LIGHT_ANTAG

/obj/item/clothing/suit/roguetown/armor/gambeson/freischutz/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "ARMOR")

// Sword

/obj/item/rogueweapon/sword/rapier/freischutz
	name = "'The Black Hand'"
	desc = "A dreadful looking armament, it sizzles with runes not of this world. Its design appears familiar to weapons used by dark elves, but a deeper glean reveals this weapon holds an insidious kind of evil. Among its runes one can spot various wards, meant to hold evil spirits, curses and all other manner of terrors."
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

// Bloodlock

#define BLOODLOCK_AWAKEN_TIME 90 SECONDS
#define BLOODLOCK_LOSS_TIME 120 SECONDS
#define BLOODLOCK_VITAE_PER_DRINK 90
#define BLOODLOCK_PHRASE_TIME 300 SECONDS
#define BLOODLOCK_VITAE_PER_HIT 300

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock
	name = "Blütgeschütz"
	desc = "A rifle cast in a lightless glen at midnight, by a hand that never gave its name. Six of its bullets fly where you aim. The seventh flies where it pleases. It looks..</br><font color='FF0000'>..alive?</font>"
	icon = 'icons/roguetown/weapons/64.dmi'
	icon_state = "bloodlock"
	icon_state_ready = "bloodlock_r"
	default_icon_state = "bloodlock"
	item_state = "bloodlock"
	mag_type = /obj/item/ammo_box/magazine/internal/shot/twilight_bloodlock
	gripped_intents = list(/datum/intent/shoot/twilight_runelock/twilight_bloodlock, /datum/intent/arc/twilight_runelock, INTENT_GENERIC)
	load_sound = 'sound/firearm/musketload.ogg'
	obj_flags = CAN_BE_HIT | CLAMP_BREAK
	anvilrepair = null
	damfactor = 1.1
	reload_stamina_cost = 0
	var/vitae_cost = 200
	var/selected_variant = 1
	var/list/bullet_variants = list(
		/obj/item/ammo_casing/caseless/bullet/lead/bloodlock,
		/obj/item/ammo_casing/caseless/bullet/lead/bloodlock/hex,
		/obj/item/ammo_casing/caseless/bullet/lead/bloodlock/slug,
	)
	var/mob/living/carbon/human/bloodlock_owner
	var/bloodlock_awakened = FALSE
	var/bloodlock_awaken_timer
	var/bloodlock_phrase_timer
	var/bloodlock_loss_timer
	var/previous_maxbloodpool = 0
	var/last_slot

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/Initialize(mapload)
	. = ..()
	var/obj/item/ammo_casing/caseless/bullet/lead/bloodlock/V = bullet_variants[selected_variant]
	vitae_cost = initial(V.bloodlock_cost)
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "GUN")
	bloodlock_phrase_timer = addtimer(CALLBACK(src, PROC_REF(bloodlock_random_phrase)), BLOODLOCK_PHRASE_TIME, TIMER_STOPPABLE)

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/Destroy()
	if(bloodlock_awaken_timer)
		deltimer(bloodlock_awaken_timer)
		bloodlock_awaken_timer = null
	if(bloodlock_loss_timer)
		deltimer(bloodlock_loss_timer)
		bloodlock_loss_timer = null
	if(bloodlock_phrase_timer)
		deltimer(bloodlock_phrase_timer)
		bloodlock_phrase_timer = null
	if(bloodlock_awakened)
		remove_bloodlock_power()
	bloodlock_owner = null
	return ..()

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/proc/get_gun_skill(mob/living/user)
	if(!user)
		return 0
	return user.get_skill_level(/datum/skill/combat/firearms)

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/proc/can_use_bloodlock(mob/living/carbon/human/H)
	return ishuman(H) && HAS_TRAIT(H, TRAIT_ARCYNE) && HAS_TRAIT(H, TRAIT_VAMPBITE)

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/examine(mob/living/carbon/human/user)
	. = ..()
	. -= span_notice("The construction of the lock on this weapon is unfamiliar to you.")
	. -= span_notice("Not charged.")
	. -= span_notice("The runes are charged with energy, but no sphere is inserted.")
	. -= span_notice("The runes are charged and the sphere is chambered. The weapon is ready to fire.")
	if(!ishuman(user))
		return
	if(can_use_bloodlock(user))
		var/obj/item/ammo_casing/caseless/bullet/lead/bloodlock/V = bullet_variants[selected_variant]
		. += span_info("Attuned to: <b>[initial(V.variant_name)]</b> ([vitae_cost] vitae to charge). Middle-click to change.")
		if(cocked)
			if(chambered)
				. += span_notice("Soaked in blood and ready to fire.")
			else
				. += span_notice("The lock is soaked in blood, but no ball is loaded.")
		else
			. += span_notice("Requires blood to charge.")
	else
		. += span_notice("The construction of this strange, almost living lock is completely unfamiliar to you.")

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/attack_self(mob/living/user)
	if(twohands_required)
		return
	if(altgripped || wielded)
		ungrip(user)
		return
	if(!cocked)
		var/mob/living/carbon/human/H = user
		if(!can_use_bloodlock(H))
			to_chat(user, span_warning("I have absolutely no idea how to use this!"))
			return
		if(H.get_bloodpool() < vitae_cost)
			to_chat(H, span_warning("The weapon needs more blood!"))
			return
		if(prob(15))
			to_chat(H, "<span style='color:#5E2129'>Blütgeschütz</span> slurs, " + span_cult(pick("<i>\"Yes, yes, YES! What bliss...\"</i>", "<i>\"This surge of power... Shoot the mutt!\"</i>", "<i>\"They'll pay for raising a blade against you!\"</i>")))
		playsound(src, 'sound/firearm/bloodlock_reload.ogg', 100, FALSE)
		var/cost = vitae_cost
		var/casing_type = bullet_variants[selected_variant]
		var/adj_reload_time = reload_time
		var/skill = get_gun_skill(H)
		if(skill)
			adj_reload_time = reload_time / skill
		if(do_after(H, adj_reload_time SECONDS, src))
			if(H.get_bloodpool() < cost)
				to_chat(H, span_warning("The weapon needs more blood!"))
				return
			H.adjust_bloodpool(-cost)
			H.update_action_buttons()
			playsound(H, 'sound/firearm/musketcock.ogg', 100, FALSE)
			cocked = TRUE
			if(magazine && !chambered)
				magazine.give_round(new casing_type(src))
				chamber_round()
	else
		if(alt_grips)
			altgrip(user)
		if(gripped_intents)
			wield(user)
	update_icon()

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/MiddleClick(mob/user, params)
	if(!ishuman(user))
		return ..()
	var/mob/living/carbon/human/H = user
	if(!can_use_bloodlock(H))
		to_chat(H, span_warning("I have absolutely no idea how to use this!"))
		return TRUE
	if(cocked)
		to_chat(H, span_warning("The lock is already soaked in blood. I must fire it before changing the sphere."))
		return TRUE
	selected_variant = (selected_variant % length(bullet_variants)) + 1
	var/obj/item/ammo_casing/caseless/bullet/lead/bloodlock/V = bullet_variants[selected_variant]
	vitae_cost = initial(V.bloodlock_cost)
	to_chat(H, span_notice("The weapon shudders as its blood turns into a <b>[initial(V.variant_name)]</b> ([vitae_cost] vitae to charge)."))
	playsound(src, 'sound/magic/charged.ogg', 40, FALSE)
	return TRUE

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Arcyne locks require your own blood and arcyne potential to charge, after which the lock must be cocked before firing.")
	. += span_info("Middle-click the weapon while it is uncocked to change the kind of sphere it forms. Each kind costs a different amount of vitae.")

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/process_fire(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	if(chambered && HAS_TRAIT(user, TRAIT_PACIFISM))
		if(chambered.harmful)
			to_chat(user, span_warning("[src] is lethally chambered! You don't want to risk harming anyone..."))
			return
	var/skill = get_gun_skill(user)
	var/effective_misfire = misfire_chance
	if(skill)
		effective_misfire = max(0, misfire_chance - (skill * 2))
	if(user.client)
		if(user.client.chargedprog >= 100)
			spread = 0
		else
			spread = 150 - (150 * (user.client.chargedprog / 100))
	else
		spread = 0
	if(prob(effective_misfire))
		to_chat(user, span_warning("The [name] misfires!"))
		explosion(src, light_impact_range = 2, heavy_impact_range = 1, smoke = FALSE, soundin = 'sound/misc/explode/bomb.ogg')
		qdel(src)
		return
	for(var/obj/item/ammo_casing/CB in get_ammo_list(FALSE, TRUE))
		var/obj/projectile/bullet/firearm/BB = CB.BB
		if(!BB)
			continue
		BB.gunpowder_npc_critfactor *= npcdamfactor
		BB.critfactor *= critfactor
		BB.damage *= damfactor * get_per_damage_scaling(user)
	cocked = FALSE
	update_icon()
	var/shoot_dir = get_dir(src, target)
	new /obj/effect/temp_visual/small_smoke/gunsmoke/bloodlock(get_step(user, shoot_dir), shoot_dir)
	..()

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/attackby(obj/item/A, mob/user, params)
	if(istype(A, /obj/item/ammo_casing) || istype(A, /obj/item/ammo_box))
		to_chat(user, span_warning("The weapon forms its own bullets from blood."))
		return
	return ..()

/obj/effect/temp_visual/small_smoke/gunsmoke/bloodlock
	color = "#a3121f"

/obj/item/ammo_box/magazine/internal/shot/twilight_bloodlock
	ammo_type = /obj/item/ammo_casing/caseless/bullet/lead/bloodlock
	caliber = "bloodlock_sphere"
	max_ammo = 1
	start_empty = TRUE

/obj/item/ammo_casing/caseless/bullet/lead/bloodlock
	name = "blood sphere"
	desc = "A sphere of congealed blood."
	projectile_type = /obj/projectile/bullet/firearm/lead/bloodlock
	caliber = "bloodlock_sphere"
	icon_state = "musketball"
	max_integrity = 0
	var/variant_name = "vitae sphere"
	var/bloodlock_cost = 150

/obj/item/ammo_casing/caseless/bullet/lead/bloodlock/slug
	name = "blood slug"
	desc = "A dense, heavy slug of clotted blood."
	projectile_type = /obj/projectile/bullet/firearm/lead/bloodlock/slug
	variant_name = "crushing slug"
	bloodlock_cost = 350

/obj/item/ammo_casing/caseless/bullet/lead/bloodlock/hex
	name = "hexed blood sphere"
	desc = "A sphere of blood that crawls with something wrong."
	projectile_type = /obj/projectile/bullet/firearm/lead/bloodlock/hex
	variant_name = "hexing sphere"
	bloodlock_cost = 200

/obj/projectile/bullet/firearm/lead/bloodlock
	name = "blood sphere"
	desc = "A sphere of congealed blood."
	color = "#80182e"
	damage = 120
	speed = 0.4
	max_range = 25
	range = 25
	icon_state = "musketball_proj"
	hitsound = 'sound/firearm/goresplat.ogg'
	ammo_type = /obj/item/ammo_casing/caseless/bullet/lead/bloodlock
	armor_penetration = PEN_BSTEEL
	damage_type = BRUTE
	var/drains_vitae = TRUE

/obj/projectile/bullet/firearm/lead/bloodlock/on_hit(atom/target, blocked = FALSE)
	. = ..()
	if(!drains_vitae)
		return
	var/mob/living/victim = target
	var/mob/living/user = firer
	if(!istype(victim) || !istype(user) || victim == user)
		return
	if(!HAS_TRAIT(user, TRAIT_VAMPBITE))
		return
	var/vitae_drained = min(BLOODLOCK_VITAE_PER_HIT, victim.get_bloodpool())
	if(vitae_drained <= 0)
		return
	victim.adjust_bloodpool(-vitae_drained)
	user.adjust_bloodpool(vitae_drained)

/obj/projectile/bullet/firearm/lead/bloodlock/slug
	name = "blood slug"
	desc = "A dense, heavy slug of clotted blood."
	color = "#3d0a14"
	damage = 200
	armor_penetration = PEN_NONE
	drains_vitae = FALSE
	ammo_type = /obj/item/ammo_casing/caseless/bullet/lead/bloodlock/slug

/obj/projectile/bullet/firearm/lead/bloodlock/hex
	name = "hexed blood sphere"
	desc = "A sphere of blood that crawls with something wrong."
	color = "#6b1f5c"
	damage = 60
	armor_penetration = PEN_HEAVY
	drains_vitae = FALSE
	ammo_type = /obj/item/ammo_casing/caseless/bullet/lead/bloodlock/hex

/obj/projectile/bullet/firearm/lead/bloodlock/hex/on_hit(atom/target, blocked = FALSE)
	. = ..()
	if(isliving(target))
		var/mob/living/L = target
		L.apply_status_effect(/datum/status_effect/debuff/bloodlock_hex)

/atom/movable/screen/alert/status_effect/debuff/bloodlock_hex
	name = "Blood Hex"
	desc = "Something foul in my blood is dragging me down..."
	icon = 'icons/mob/screen_alert.dmi'
	icon_state = "runed_poison"

/datum/status_effect/debuff/bloodlock_hex
	id = "bloodlock_hex"
	alert_type = /atom/movable/screen/alert/status_effect/debuff/bloodlock_hex
	effectedstats = list(STATKEY_STR = -2, STATKEY_SPD = -2, STATKEY_WIL = -2)
	duration = 30 SECONDS

/datum/status_effect/debuff/bloodlock_hex/on_remove()
	. = ..()
	to_chat(owner, span_warning("The hex loosens its grip..."))

/datum/intent/shoot/twilight_runelock/twilight_bloodlock/get_chargetime()
	if(mastermob && chargetime)
		var/skill = mastermob.get_skill_level(/datum/skill/combat/firearms)
		var/newtime = chargetime
		newtime = newtime + 75
		newtime = newtime - (skill * 15)
		newtime = newtime + 20
		newtime = newtime - ((mastermob.STAPER) * 1.5)
		if(newtime > 0)
			return newtime
		return 0.1
	return chargetime

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/proc/is_blood_raider(mob/living/carbon/human/H)
	if(!H?.mind)
		return FALSE
	return HAS_TRAIT_FROM(H, TRAIT_VAMPBITE, "bloodraider") || HAS_TRAIT_FROM(H, TRAIT_VAMPBITE, "freischutz")

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/proc/can_awaken(mob/living/carbon/human/H)
	return H && HAS_TRAIT(H, TRAIT_ARCYNE)

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/equipped(mob/user, slot)
	. = ..()
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/H = user

	if(slot != ITEM_SLOT_HANDS)
		last_slot = slot
		return

	if(last_slot == ITEM_SLOT_BACK)
		last_slot = null
		if(H == bloodlock_owner && bloodlock_awakened)
			reset_loss_timer()
			if(prob(25))
				to_chat(H, "<span style='color:#5E2129'>Blutkönig</span> slurs, " + span_cult(pick("<i>\"Hello...\"</i>", "<i>\"Greetings!\"</i>", "<i>\"I missed you...\"</i>", "<i>\"Aim me. Let me fire!\"</i>")))
		else if(is_blood_raider(H) && prob(25))
			to_chat(H, "<span style='color:#5E2129'>Blutkönig</span> slurs, " + span_cult(pick("<i>\"Hello...\"</i>", "<i>\"Greetings!\"</i>", "<i>\"I missed you...\"</i>", "<i>\"Aim me. Let me fire!\"</i>")))
		return
	last_slot = null

	if(is_blood_raider(H))
		if(prob(25))
			to_chat(H, "<span style='color:#5E2129'>Blutkönig</span> slurs, " + span_cult(pick("<i>\"Hello...\"</i>", "<i>\"Greetings!\"</i>", "<i>\"I missed you...\"</i>", "<i>\"Aim me. Let me fire!\"</i>")))
		return

	if(bloodlock_awakened)
		if(H == bloodlock_owner)
			reset_loss_timer()
			if(prob(25))
				to_chat(H, "<span style='color:#5E2129'>Blutkönig</span> slurs, " + span_cult(pick("<i>\"Hello...\"</i>", "<i>\"Greetings!\"</i>", "<i>\"I missed you...\"</i>", "<i>\"Aim me. Let me fire!\"</i>")))
		return

	if(!can_awaken(H))
		to_chat(H, span_warning(pick("The weapon is silent.", "Looks like you imagined it.", "You feel nothing holding the weapon.")))
		return

	if(HAS_TRAIT_FROM(H, TRAIT_VAMPBITE, "bloodlock"))
		return

	if(bloodlock_awaken_timer)
		return

	bloodlock_owner = H
	to_chat(H, span_info(pick("You feel uneasy. The weapon seems to be trying to reach you...", "The weapon pulses faintly under your fingers.", "Something inside the weapon responds to your presence.", "For a moment, it feels as though the weapon is looking straight at you.", "An alien will touches your mind.", "You sense a faint call coming from the weapon.")))
	bloodlock_awaken_timer = addtimer(CALLBACK(src, PROC_REF(finish_bloodlock_awaken)), BLOODLOCK_AWAKEN_TIME, TIMER_STOPPABLE)
	reset_loss_timer()

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/proc/finish_bloodlock_awaken()
	bloodlock_awaken_timer = null
	if(!bloodlock_owner)
		return
	if(QDELETED(bloodlock_owner))
		bloodlock_owner = null
		return
	if(src.loc != bloodlock_owner)
		to_chat(bloodlock_owner, span_warning("The weapon falls silent. The link is severed."))
		bloodlock_owner = null
		return
	bloodlock_awakened = TRUE
	awaken_bloodlock(bloodlock_owner)

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/proc/awaken_bloodlock(mob/living/carbon/human/H)
	if(!H)
		return

	ADD_TRAIT(H, TRAIT_NOSLEEP, "bloodlock")
	ADD_TRAIT(H, TRAIT_NOHUNGER, "bloodlock")
	ADD_TRAIT(H, TRAIT_NASTY_EATER, "bloodlock")
	ADD_TRAIT(H, TRAIT_VAMPBITE, "bloodlock")

	previous_maxbloodpool = H.get_maxbloodpool()
	var/previous_bloodpool = H.get_bloodpool()
	H.set_maxbloodpool(max(H.get_maxbloodpool(), 1700))
	H.hud_used?.shutdown_bloodpool()
	H.hud_used?.initialize_bloodpool()
	H.hud_used?.bloodpool?.set_fill_color("#510000")
	if(previous_maxbloodpool > 0)
		H.set_bloodpool(min(previous_bloodpool, H.get_maxbloodpool()))
	else
		H.set_bloodpool(H.get_maxbloodpool())

	RegisterSignal(H, COMSIG_LIVING_DRINKED_LIMB_BLOOD, PROC_REF(on_drink_blood))
	reset_loss_timer()

	to_chat(H, "<span style='color:#5E2129'>Blutkönig</span> slurs, " + span_cult(pick("<i>\"Greetings, new owner...\"</i>", "<i>\"Can you feel me?\"</i>", "<i>\"Feel my gift!\"</i>", "<i>\"My name is Samiel. Remember it.\"</i>", "<i>\"The previous owner disgusted me... But you..!\"</i>")))

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/proc/bloodlock_random_phrase()
	bloodlock_phrase_timer = addtimer(CALLBACK(src, PROC_REF(bloodlock_random_phrase)), BLOODLOCK_PHRASE_TIME, TIMER_STOPPABLE)
	if(!ishuman(loc))
		return
	var/mob/living/carbon/human/H = loc
	if(H != bloodlock_owner && !is_blood_raider(H))
		return
	to_chat(H, span_warning("The weapon is trying to tell you something..."))
	if(prob(40))
		to_chat(H, "<span style='color:#5E2129'>Blutkönig</span> whispers, " + span_cult(pick("<i>\"They cast me in some dripping glen at midnight. Wolves howled, the circle burned, and then... darkness. Wonderful darkness.\"</i>", "<i>\"Rumor had it that the hand which cast my first bullets struck a bargain with something old and hungry. Six for the marksman, one for the devil... And what do you think?\"</i>", "<i>\"Seems the smell of iron caught you off guard. Are you sure you are the right one to wield me?\"</i>", "<i>\"A hunter once told me that six of my bullets would fly true, and the seventh would go wherever I pleased. Hah! Do you think he ever worked out which was which?\"</i>", "<i>\"Oh, I remember the wonderful times at the old forester's lodge. How often he used to wind me up, how often we'd shoot. No, no, don't get the wrong idea! But you really don't measure up!\"</i>", "<i>\"There, look at that ugly bastard. Shall we take a shot?\"</i>", "<i>\"I can't see shit... How about raising the barrel?\"</i>", "<i>\"I thought you'd be much worse when you first picked me up. It's nice to be wrong.\"</i>", "<i>\"When are we actually going to do something?!\"</i>", "<i>\"I only became this handsome fairly recently. Maybe... a couple of yils ago. Before that, they just kept moving me from vessel to vessel.\"</i>", "<i>\"They called me Blutkönig Samiel. There was another one... Or even twins. But I can't remember their names at all.\"</i>", "<i>\"Pum-purum-purum-pum...\"</i>", "<i>\"What yil is it now, anyway? Must be the thousandth already, right?\"</i>", "<i>\"Ah... Huh?! Merde, you're here...\"</i>")))

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/dropped(mob/user, silent)
	. = ..()
	if(bloodlock_awaken_timer && bloodlock_owner == user)
		deltimer(bloodlock_awaken_timer)
		bloodlock_awaken_timer = null
		to_chat(user, span_warning("The weapon falls silent. The awakening is interrupted."))
		bloodlock_owner = null
		return
	if(bloodlock_awakened && bloodlock_owner == user)
		reset_loss_timer()

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/proc/reset_loss_timer()
	if(bloodlock_loss_timer)
		deltimer(bloodlock_loss_timer)
	bloodlock_loss_timer = addtimer(CALLBACK(src, PROC_REF(check_owner_loss)), BLOODLOCK_LOSS_TIME, TIMER_STOPPABLE)

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/proc/check_owner_loss()
	bloodlock_loss_timer = null
	if(!bloodlock_owner)
		return
	if(QDELETED(bloodlock_owner))
		bloodlock_owner = null
		bloodlock_awakened = FALSE
		previous_maxbloodpool = 0
		return
	if(src.loc == bloodlock_owner)
		reset_loss_timer()
		return
	if(bloodlock_awakened)
		remove_bloodlock_power()
	else
		bloodlock_owner = null

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/proc/remove_bloodlock_power()
	if(!bloodlock_owner || !bloodlock_awakened)
		return
	var/mob/living/carbon/human/H = bloodlock_owner
	bloodlock_owner = null
	bloodlock_awakened = FALSE

	if(QDELETED(H))
		previous_maxbloodpool = 0
		return

	REMOVE_TRAIT(H, TRAIT_NOSLEEP, "bloodlock")
	REMOVE_TRAIT(H, TRAIT_NOHUNGER, "bloodlock")
	REMOVE_TRAIT(H, TRAIT_NASTY_EATER, "bloodlock")
	REMOVE_TRAIT(H, TRAIT_VAMPBITE, "bloodlock")
	UnregisterSignal(H, COMSIG_LIVING_DRINKED_LIMB_BLOOD)

	var/current_bloodpool = H.get_bloodpool()
	H.set_maxbloodpool(previous_maxbloodpool)
	H.hud_used?.shutdown_bloodpool()
	if(H.get_maxbloodpool() > 0)
		H.hud_used?.initialize_bloodpool()
		H.hud_used?.bloodpool?.set_fill_color("#510000")
		H.set_bloodpool(min(current_bloodpool, H.get_maxbloodpool()))
	else
		H.set_bloodpool(0)
	previous_maxbloodpool = 0

	to_chat(H, "<span style='color:#5E2129'>Blutkönig</span> slurs, " + span_cult(pick("<i>\"How dare you abandon me?!\"</i>", "<i>\"The previous owner was better after all.\"</i>", "<i>\"N'wah!\"</i>", "<i>\"Progress is clearly not for a blockhead like you!\"</i>")))

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/proc/on_drink_blood(mob/living/drinker, mob/living/target)
	SIGNAL_HANDLER
	if(drinker != bloodlock_owner)
		return
	drinker.adjust_bloodpool(BLOODLOCK_VITAE_PER_DRINK)

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/get_examine_string(mob/living/user)
	. = ..()
	if(name != "Blutkönig")
		return
	if(!ishuman(user))
		return
	var/mob/living/carbon/human/H = user
	var/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/own_bloodlock
	for(var/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/B in H)
		if(B == src)
			continue
		if((B.bloodlock_owner == H && B.bloodlock_awakened) || B.is_blood_raider(H))
			own_bloodlock = B
			break
	if(!own_bloodlock)
		return
	own_bloodlock.bloodlock_second_examine(H)

/obj/item/gun/ballistic/revolver/rune/twilight_runelock/rifle/twilight_bloodlock/proc/bloodlock_second_examine(mob/living/carbon/human/H)
	if(!H)
		return
	if(bloodlock_owner != H && !is_blood_raider(H))
		return
	to_chat(H, span_warning("The weapon begins to vibrate anxiously at the sight of its twin."))
	if(prob(50))
		to_chat(H, "<span style='color:#5E2129'>Blutkönig</span> whispers, " + span_cult(pick("<i>\"What the Zizo?! A fake!\"</i>", "<i>\"Non... non... NON! KILL THIS FAKE'S OWNER AND DESTROY IT!\"</i>", "<i>\"Shoot the owner and destroy the fake before they notice us!\"</i>", "<i>\"KILL, KILL, KILL!!\"</i>", "<i>\"Destroy the impostors!\"</i>", "<i>\"Ha... We should finish the fake before it does it to us first!\"</i>")))

#undef BLOODLOCK_AWAKEN_TIME
#undef BLOODLOCK_LOSS_TIME
#undef BLOODLOCK_VITAE_PER_DRINK
#undef BLOODLOCK_PHRASE_TIME
#undef BLOODLOCK_VITAE_PER_HIT
