#define VITAE_PER_DRINK 300

/datum/advclass/wretch/twilight_blood_raider
	name = "Freischütz"
	tutorial = "Having harnessed Cain's GIFT, you came to be known as a vampir. With mastery over your newfound abilities, you obtained the weapon through honest or not-so-honest means, you carry the consequences of your actions across the surface of Grimoria, showcasing the true might of this blood-forged weapon."
	allowed_sexes = list(MALE, FEMALE)
	forbidden_races = list(RACES_CONSTRUCT RACES_DESPISED RACES_OOZE)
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
	subclass_mage_aspects = list("mastery" = FALSE, "major" = 0, "minor" = 0, "utilities" = 4)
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
	H.adjust_blindness(-3)

	H.set_blindness(0)
	backl = /obj/item/storage/backpack/rogue/satchel/black
	neck = /obj/item/clothing/neck/roguetown/chaincoif/chainmantle/bloodraider
	head = /obj/item/clothing/head/roguetown/helmet/heavy/zizo/bascinet/bloodraider
	armor = /obj/item/clothing/suit/roguetown/armor/plate/fluted/zizo/bloodraider
	pants = /obj/item/clothing/under/roguetown/platelegs/zizo/bloodraider
	gloves = /obj/item/clothing/gloves/roguetown/plate/zizo/bloodraider
	r_hand = /obj/item/rogueweapon/sword/sabre/stalker
	belt = /obj/item/storage/belt/rogue/leather/double
	backpack_contents = list(
		/obj/item/reagent_containers/glass/bottle/rogue/healthpot = 1,
		/obj/item/rogueweapon/huntingknife/idagger/steel/stalker = 1,
		/obj/item/rope/chain = 1,
		/obj/item/storage/belt/rogue/pouch/coins/poor = 1,
		/obj/item/chalk = 1,
		/obj/item/rogueweapon/spellbook = 1)
	bountychoice_blood_raider(H)
	H.set_patron(/datum/patron/inhumen/zizo)
	ADD_TRAIT(H, TRAIT_NOHUNGER, "bloodraider")
	ADD_TRAIT(H, TRAIT_NOBREATH, "bloodraider")
	ADD_TRAIT(H, TRAIT_VAMPBITE, "bloodraider")
	ADD_TRAIT(H, TRAIT_NASTY_EATER, "bloodraider")
	ADD_TRAIT(H, TRAIT_DARKVISION, "bloodraider")
	ADD_TRAIT(H, TRAIT_NOSLEEP, "bloodraider")
	ADD_TRAIT(H, TRAIT_SILVER_WEAK, "bloodraider")
	shoes = /obj/item/clothing/shoes/roguetown/boots/armor/zizo/bloodraider
	backr = /obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock
	wrists = /obj/item/clothing/wrists/roguetown/bracers/zizo/bloodraider
	shirt = /obj/item/clothing/suit/roguetown/armor/gambeson/bloodraider
	beltr = /obj/item/quiver/bullet
	beltl = /obj/item/rogueweapon/scabbard/sword
	H.grant_language(/datum/language/undead)

	H.maxbloodpool = 3500
	H.hud_used?.shutdown_bloodpool()
	H.hud_used?.initialize_bloodpool()
	H.hud_used?.bloodpool.set_fill_color("#510000")
	H.set_bloodpool(H.maxbloodpool)

	RegisterSignal(H, COMSIG_LIVING_DRINKED_LIMB_BLOOD, PROC_REF(on_drink_blood))

/datum/outfit/job/roguetown/wretch/twilight_blood_raider/proc/on_drink_blood(mob/living/drinker, mob/living/target)
	SIGNAL_HANDLER

	drinker.adjust_bloodpool(VITAE_PER_DRINK)

#undef VITAE_PER_DRINK


//Bloodlock

#define BLOODLOCK_AWAKEN_TIME 90 SECONDS
#define BLOODLOCK_LOSS_TIME 120 SECONDS
#define BLOODLOCK_VITAE_PER_DRINK 90
#define BLOODLOCK_PHRASE_TIME 1200 SECONDS

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock
	name = "bloodlock rifle"
	desc = "A blood-fed rifle wrought in Zizo's name. It looks...</br><font color='FF0000'>...alive?</font>"
	icon = 'modular_twilight_axis/firearms/icons/bloodlock.dmi'
	icon_state = "bloodlock"
	icon_state_ready = "bloodlock_r"
	default_icon_state = "bloodlock"
	item_state = "bloodlock"
	mag_type = /obj/item/ammo_box/magazine/internal/shot/twilight_bloodlock
	load_sound = 'modular_twilight_axis/firearms/sound/musketload.ogg'
	obj_flags = CAN_BE_HIT | CLAMP_BREAK
	anvilrepair = null
	smeltresult = /obj/item/ingot/component/zizo
	damfactor = 1.1
	reload_stamina_cost = 0
	var/list/weighted_fire_sound = list(
		'modular_twilight_axis/firearms/sound/musketfire2.ogg' = 99.99,
		'modular_twilight_axis/firearms/sound/musketfire11.ogg' = 0.01
	)
	var/vitae_cost = 200
	var/mob/living/carbon/human/bloodlock_owner
	var/bloodlock_awakened = FALSE
	var/bloodlock_awaken_timer
	var/bloodlock_phrase_timer
	var/mob/living/carbon/human/bloodlock_phrase_user
	var/bloodlock_loss_timer
	var/previous_maxbloodpool = 0
	var/last_slot

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/shoot_live_shot(mob/living/user as mob|obj, pointblank = 0, mob/pbtarget = null, message = 1)
	fire_sound = pickweight(weighted_fire_sound)
	. = ..()

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/cursed_item, TRAIT_CABAL, "GUN")
	addtimer(CALLBACK(src, PROC_REF(bloodlock_random_phrase)), BLOODLOCK_PHRASE_TIME)

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/get_examine_highlight_status()
	return list(EXAMINEHIGHLIGHT_HERESYSEVERITY_ALARMING, HERESYDESC_ZIZO_WEAPON)

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/examine(mob/living/carbon/human/user)
	. = ..()
	if(ishuman(user))
		var/mob/living/carbon/human/u = user
		if(HAS_TRAIT(u, TRAIT_ARCYNE) || HAS_TRAIT(u, TRAIT_VAMPBITE))
			if(cocked)
				if(chambered)
					. += span_notice("Infused with blood and ready to fire.")
				else
					. += span_notice("The lock is infused with blood, but no bullet is loaded.")
			else
				. += span_notice("Requires blood to prime.")
		else
			. += span_notice("The workings of this strange, seemingly living lock are completely unfamiliar to you.")

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/attack_self(mob/living/user)
	if(twohands_required)
		return
	if(altgripped || wielded) //Trying to unwield it
		ungrip(user)
		return
	if(!cocked)
		var/mob/living/carbon/human/H = user
		if(ishuman(user) && HAS_TRAIT(H, TRAIT_ARCYNE) && HAS_TRAIT(H, TRAIT_VAMPBITE))
			if(H.bloodpool < vitae_cost)
				to_chat(H, span_warning("The weapon needs more blood!"))
				return
			if(prob(5))
				to_chat(H, "<span style='color:#5E2129'>The bloodlock</span> slurs, " + span_cult(pick("<i>\"Yes, yes, YES! What bliss...\"</i>", "<i>\"This surge of power... Shoot the mongrel!\"</i>", "<i>\"They'll pay for raising a blade against you!\"</i>")))
			playsound(src,'modular_twilight_axis/firearms/sound/bloodlock_reload.ogg', 100, FALSE)
			var/adj_reload_time = reload_time
			if(H.mind)
				var/skill = H.get_skill_level(/datum/skill/combat/twilight_firearms)
				if(skill)
					adj_reload_time = reload_time / skill
			if(do_after(H, adj_reload_time SECONDS, src))
				H.adjust_bloodpool(-vitae_cost)
				H.update_action_buttons()
				playsound(H, 'modular_twilight_axis/firearms/sound/musketcock.ogg', 100, FALSE)
				cocked = TRUE
		else
			to_chat(user, span_warning("I have no idea how to use this!"))
	else
		if(alt_grips)
			altgrip(user)
		if(gripped_intents)
			wield(user)
	update_icon()

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/get_mechanics_examine(mob/user)
	. = ..()
	. += span_info("Arcane locks require your own blood and arcane potential to charge. The lock must then be cocked before firing.")

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/process_fire/(atom/target, mob/living/user, message = TRUE, params = null, zone_override = "", bonus_spread = 0)
	if(chambered && HAS_TRAIT(user, TRAIT_PACIFISM))
		if(chambered.harmful)
			to_chat(user, span_warning("[src] is lethally chambered! You don't want to risk harming anyone..."))
			return
	var/skill = user.get_skill_level(/datum/skill/combat/twilight_firearms)
	if(skill)
		misfire_chance = max(0, misfire_chance - (skill * 2))
	if(user.client)
		if(user.client.chargedprog >= 100)
			spread = 0
		else
			spread = 150 - (150 * (user.client.chargedprog / 100))
	else
		spread = 0
	if(prob(misfire_chance))
		to_chat(user, span_warning("The [name] misfires!"))
		explosion(src, light_impact_range = 2, heavy_impact_range = 1, smoke = FALSE, soundin = 'sound/misc/explode/bomb.ogg')
		qdel(src)
		return
	for(var/obj/item/ammo_casing/CB in get_ammo_list(FALSE, TRUE))
		var/obj/projectile/bullet/BB = CB.BB
		BB.gunpowder_npc_critfactor *= npcdamfactor
		BB.critfactor *= critfactor
		BB.damage *= damfactor * get_per_damage_scaling(user)
	cocked = FALSE
	update_icon()
	var/shoot_dir = get_dir(src, target)
	new /obj/effect/temp_visual/small_smoke/gunsmoke/black(get_step(user, shoot_dir), shoot_dir)
	..()

/obj/item/ammo_box/magazine/internal/shot/twilight_bloodlock
	ammo_type = /obj/item/ammo_casing/caseless/bullet/lead
	caliber = "lead_sphere"
	max_ammo = 1
	start_empty = TRUE

/datum/intent/shoot/twilight_bloodlock/get_chargetime()
	if(mastermob && chargetime)
		var/newtime = chargetime
		//skill block
		newtime = newtime + 75
		newtime = newtime - (mastermob.get_skill_level(/datum/skill/combat/twilight_firearms) * 15)
		//per block
		newtime = newtime + 20
		newtime = newtime - ((mastermob.STAPER)*1.5)
		if(newtime > 0)
			return newtime
		else
			return 0.1
	return chargetime

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/proc/is_blood_raider(mob/living/carbon/human/H)
	if(!H?.mind)
		return FALSE
	if(HAS_TRAIT_FROM(H, TRAIT_VAMPBITE, "bloodraider"))
		return TRUE
	return FALSE

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/proc/can_awaken(mob/living/carbon/human/H)
	if(!H)
		return FALSE
	if(HAS_TRAIT(H, TRAIT_ARCYNE))
		return TRUE
	return FALSE

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/equipped(mob/user, slot)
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

		return

	last_slot = null

	if(is_blood_raider(H))
		if(prob(10))
			to_chat(H, "<span style='color:#5E2129'>The bloodlock</span> slurs, " + span_cult(pick("<i>\"Hello...\"</i>", "<i>\"Greetings!\"</i>", "<i>\"I missed you...\"</i>", "<i>\"Aim me. Let me fire!\"</i>")))
		return

	if(bloodlock_awakened)
		if(H == bloodlock_owner)
			reset_loss_timer()
			if(prob(10))
				to_chat(H, "<span style='color:#5E2129'>The bloodlock rifle</span> slurs, " + span_cult(pick("<i>\"Hello...\"</i>", "<i>\"Greetings!\"</i>", "<i>\"I missed you...\"</i>", "<i>\"Aim me. Let me fire!\"</i>")))
		return

	if(!can_awaken(H))
		to_chat(H, span_warning(pick("The weapon is silent.", "You must have imagined it.", "You feel nothing as you hold the weapon.")))
		return

	if(bloodlock_awaken_timer)
		return

	bloodlock_owner = H

	to_chat(H, span_info(pick("You feel uneasy. The weapon seems to be trying to reach you...", "The weapon pulses faintly beneath your fingers.", "Something inside the weapon responds to your presence.", "For a moment, it feels as though the weapon is staring right at you.", "An alien will brushes against your mind.", "You sense a faint call coming from the weapon.")))

	bloodlock_awaken_timer = addtimer(CALLBACK(src, PROC_REF(finish_bloodlock_awaken)), BLOODLOCK_AWAKEN_TIME, TIMER_STOPPABLE)
	reset_loss_timer()

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/proc/finish_bloodlock_awaken()
	bloodlock_awaken_timer = null
	if(!bloodlock_owner)
		return
	if(QDELETED(bloodlock_owner))
		bloodlock_owner = null
		return
	if(src.loc != bloodlock_owner)
		to_chat(bloodlock_owner, span_warning("The weapon falls silent. The connection is severed."))
		bloodlock_owner = null
		return
	bloodlock_awakened = TRUE
	awaken_bloodlock(bloodlock_owner)

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/proc/awaken_bloodlock(mob/living/carbon/human/H)
	if(!H)
		return

	ADD_TRAIT(H, TRAIT_NOSLEEP, "bloodlock")
	ADD_TRAIT(H, TRAIT_NOHUNGER, "bloodlock")
	ADD_TRAIT(H, TRAIT_NASTY_EATER, "bloodlock")
	ADD_TRAIT(H, TRAIT_VAMPBITE, "bloodlock")

	previous_maxbloodpool = H.maxbloodpool
	var/previous_bloodpool = H.bloodpool
	H.maxbloodpool = max(H.maxbloodpool, 1700)
	H.hud_used?.shutdown_bloodpool()
	H.hud_used?.initialize_bloodpool()
	H.hud_used?.bloodpool?.set_fill_color("#510000")
	if(previous_maxbloodpool > 0)
		H.set_bloodpool(min(previous_bloodpool, H.maxbloodpool))
	else
		H.set_bloodpool(H.maxbloodpool)

	RegisterSignal(H, COMSIG_LIVING_DRINKED_LIMB_BLOOD, PROC_REF(on_drink_blood))

	reset_loss_timer()

	to_chat(H, "<span style='color:#5E2129'>The bloodlock rifle</span> slurs, " + span_cult(pick("<i>\"Welcome, new owner...\"</i>", "<i>\"Can you feel me?\"</i>", "<i>\"Feel my gift!\"</i>", "<i>\"My name is S'ang. Remember it.\"</i>", "<i>\"I despised my last owner... But you..!\"</i>")))

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/proc/bloodlock_random_phrase()
	if(ishuman(src.loc))
		var/mob/living/carbon/human/H = src.loc
		to_chat(H, span_warning("The weapon is trying to tell you something..."))
		if(prob(40))
			to_chat(H, "<span style='color:#5E2129'>The bloodlock rifle</span> whispers, " + span_cult(pick(
				"<i>\"Back when I was kept in some back-alley workshop, a band of sellswords came through. All I remember is... darkness.\"</i>",
				"<i>\"They say the ones who bound me and made one of the first shells struck some sort of deal with the creatures of Inferno... What do you think?\"</i>",
				"<i>\"Looks like the smell of iron caught you off guard. Are you sure you're right for me?!\"</i>",
				"<i>\"A new ruler took the throne and appointed her older siblings as advisors... Ah, the court mages are deeply involved in demon-summoning. Do you think that giant spider was their doing?\"</i>",
				"<i>\"Ah, I remember the wonderful times at the Graves' house. How often they cocked me, how often we fired. No, no, don't get the wrong idea! But you really don't measure up!\"</i>",
				"<i>\"There, look at that freak. Shall we shoot it?\"</i>",
				"<i>\"I can't see a damn thing... Could you raise the barrel?\"</i>",
				"<i>\"I thought you were much worse when you first picked me up. It's nice to be wrong.\"</i>",
				"<i>\"When are we going to do something?!\"</i>",
				"<i>\"I only became this handsome recently. Maybe... a couple of yils ago. Before that, they kept passing me from vessel to vessel.\"</i>",
				"<i>\"They named me S'ang. There was another one... Maybe even twins. I can't remember their names at all.\"</i>",
				"<i>\"Pum-purum-purum-pum...\"</i>",
				"<i>\"What yil is it now? Surely the thousandth has come around by now, hasn't it?\"</i>",
				"<i>\"Ah... Huh?! Mierda, you're here...\"</i>"
				)))

	addtimer(CALLBACK(src, PROC_REF(bloodlock_random_phrase)), BLOODLOCK_PHRASE_TIME)

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/dropped(mob/user, silent)
	. = ..()

	if(bloodlock_awaken_timer && bloodlock_owner == user)
		deltimer(bloodlock_awaken_timer)
		bloodlock_awaken_timer = null
		to_chat(user, span_warning("The weapon falls silent. Its awakening is interrupted."))
		bloodlock_owner = null
		return

	if(bloodlock_awakened && bloodlock_owner == user)
		reset_loss_timer()

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/proc/reset_loss_timer()
	if(bloodlock_loss_timer)
		deltimer(bloodlock_loss_timer)
	bloodlock_loss_timer = addtimer(CALLBACK(src, PROC_REF(check_owner_loss)), BLOODLOCK_LOSS_TIME, TIMER_STOPPABLE)

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/proc/check_owner_loss()
	bloodlock_loss_timer = null
	if(!bloodlock_owner)
		return
	if(src.loc == bloodlock_owner)
		reset_loss_timer()
		return
	remove_bloodlock_power()

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/proc/remove_bloodlock_power()
	if(!bloodlock_owner)
		return

	var/mob/living/carbon/human/H = bloodlock_owner

	REMOVE_TRAIT(H, TRAIT_NOSLEEP, "bloodlock")
	REMOVE_TRAIT(H, TRAIT_NOHUNGER, "bloodlock")
	REMOVE_TRAIT(H, TRAIT_NASTY_EATER, "bloodlock")
	REMOVE_TRAIT(H, TRAIT_VAMPBITE, "bloodlock")

	UnregisterSignal(H, COMSIG_LIVING_DRINKED_LIMB_BLOOD)

	var/current_bloodpool = H.bloodpool
	H.maxbloodpool = previous_maxbloodpool
	H.hud_used?.shutdown_bloodpool()
	if(H.maxbloodpool > 0)
		H.hud_used?.initialize_bloodpool()
		H.hud_used?.bloodpool.set_fill_color("#510000")
		H.set_bloodpool(min(current_bloodpool, H.maxbloodpool))
	else
		H.set_bloodpool(0)
	previous_maxbloodpool = 0
	bloodlock_awakened = FALSE
	bloodlock_owner = null

	to_chat(H, "<span style='color:#5E2129'>The bloodlock rifle</span> slurs, " + span_cult(pick("<i>\"How dare you abandon me?!\"</i>", "<i>\"My previous owner was better after all.\"</i>", "<i>\"N'vah!\"</i>", "<i>\"Progress is wasted on a fool like you!\"</i>")))

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/Destroy()
	if(bloodlock_awaken_timer)
		deltimer(bloodlock_awaken_timer)
		bloodlock_awaken_timer = null
	if(bloodlock_loss_timer)
		deltimer(bloodlock_loss_timer)
		bloodlock_loss_timer = null
	if(bloodlock_awakened && bloodlock_owner && !QDELETED(bloodlock_owner))
		remove_bloodlock_power()
	else
		bloodlock_owner = null
	return ..()

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/proc/on_drink_blood(mob/living/drinker, mob/living/target)
	SIGNAL_HANDLER
	if(drinker != bloodlock_owner)
		return
	drinker.adjust_bloodpool(BLOODLOCK_VITAE_PER_DRINK)

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/get_examine_string(mob/living/user)
	. = ..()

	if(name != "bloodlock rifle")
		return

	if(!ishuman(user))
		return

	var/mob/living/carbon/human/H = user
	var/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/own_bloodlock

	for(var/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/B in H)
		if(B.loc != H)
			continue

		if(B.bloodlock_owner == H && B.bloodlock_awakened)
			own_bloodlock = B
			break

		if(B.is_blood_raider(H))
			own_bloodlock = B
			break

	if(!own_bloodlock)
		return

	if(own_bloodlock == src)
		return

	own_bloodlock.bloodlock_second_examine(H)

/obj/item/gun/ballistic/revolver/grenadelauncher/twilight_runelock/rifle/twilight_bloodlock/proc/bloodlock_second_examine(mob/living/carbon/human/H)
	if(!H)
		return

	if(bloodlock_owner != H && !is_blood_raider(H))
		return

	to_chat(H, span_warning("The weapon begins to vibrate uneasily at the sight of its twin."))
	if(prob(50))
		to_chat(H, "<span style='color:#5E2129'>The bloodlock</span> whispers, " + span_cult(pick("<i>\"What in Zizo's name?! A fake!\"</i>", "<i>\"Non... non... NO! KILL THE OWNER OF THAT FAKE AND DESTROY IT!\"</i>", "<i>\"Shoot its owner and destroy the fake before they notice us!\"</i>", "<i>\"KILL, KILL, KILL!!\"</i>", "<i>\"Destroy the impostors!\"</i>", "<i>\"Ha... We should finish off the fake before it does the same to us!\"</i>")))

#undef BLOODLOCK_AWAKEN_TIME
#undef BLOODLOCK_LOSS_TIME
#undef BLOODLOCK_VITAE_PER_DRINK
#undef BLOODLOCK_PHRASE_TIME
