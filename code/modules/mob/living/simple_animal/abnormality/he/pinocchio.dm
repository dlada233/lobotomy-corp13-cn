//Coded by Coxswain
/mob/living/simple_animal/hostile/abnormality/pinocchio
	name = "匹诺曹"//（出自图书馆）（童话）
	desc = "它是一个木制的人形木偶，带着孩子般的喜悦哼着歌."
	icon = 'ModularTegustation/Teguicons/32x32.dmi'
	icon_state = "pinocchio"
	icon_living = "pinocchio"
	portrait = "pinocchio"
	maxHealth = 120
	health = 120
	threat_level = HE_LEVEL
	can_breach = TRUE
	start_qliphoth = 1
	speak_emote = list("creaks", "snaps")
	work_chances = list(
		ABNORMALITY_WORK_INSTINCT = 35,
		ABNORMALITY_WORK_INSIGHT = list(50, 55, 55, 50, 45),
		ABNORMALITY_WORK_ATTACHMENT = 45,
		ABNORMALITY_WORK_REPRESSION = list(40, 45, 45, 40, 40),
		"说谎是不对的!" = 0,
	)

	damage_coeff = list(RED_DAMAGE = 1.2, WHITE_DAMAGE = 0.5, BLACK_DAMAGE = 0.7, PALE_DAMAGE = 0.9, FIRE = 1.5)
	work_damage_upper = 6
	work_damage_lower = 3
	work_damage_type = WHITE_DAMAGE
	chem_type = /datum/reagent/abnormality/sin/envy
	max_boxes = 16

	ego_list = list(
		/datum/ego_datum/weapon/marionette,
		/datum/ego_datum/armor/marionette,
	)
	gift_type = /datum/ego_gifts/marionette
	abnormality_origin = ABNORMALITY_ORIGIN_RUINA

	observation_prompt = "自从知晓人类起，我就在观察他们，模仿他人并不困难。<br>\
		如果我模仿人类，能成为人类吗？"
	observation_choices = list(
		"你永远无法成为人类" = list(TRUE, "我...不能变成人类吗..？<br>你本可以让我骗过你的，你太残忍了。"),
		"你是人类" = list(FALSE, "我看起来像人类吗？<br>希望我骗到你了，别人上当可是他们自己的错。"),
	)

	work_start_lines = list("%PERSON提醒%ABNO谁才是员工，谁又是异想体.",
	"%ABNO已经准备好开始工作了.", "我一如既往的渴望学习. 你愿意看到我学习吗?")
	early_work_lines = list("我梦想变成人类.", "%PERSON抓了抓痒，%ABNO也跟着模仿.",
	"都市不能容忍任何非人但可以思考的东西.", "啦啦啦...我跟着唱起那首所有人都在唱的谎言之歌.")
	middle_work_lines = list("人无时无刻不在说谎，为什么这会是件坏事？",
	"%PERSON对%ABNO不断的模仿感到沮丧.", "我看起来像个人类吗? 我希望像...")
	late_work_lines = list("别无选择，我只能撒谎才能变成人类...",
	"%ABNO说了一些%PERSON知道是假的谎话，后者告诉%ABNO停止撒谎.", "%PERSON思考着，首脑没有动手，是否意味着%ABNO终究还是人类.")
	work_end_lines = list("我可以...不变成人类吗？", "你为什么没被骗到...？那谎言几乎完美...",
	"%ABNO试图与%PERSON一同离开，却被告知只有人类才被允许离开.")

	var/lying = FALSE
	var/caught_lie = FALSE
	var/mob/living/carbon/human/species/pinocchio/realboy = null
	var/list/modular_work_chance = list(
		"lie1" = list( //LIES!
			"直觉" = 0,
			ABNORMALITY_WORK_INSIGHT = 0,
			ABNORMALITY_WORK_ATTACHMENT = 0,
			"压泊" = 0,
			"说谎是不对的!" = 100,
		),
		"lie2" = list(
			ABNORMALITY_WORK_INSTINCT = 0,
			ABNORMALITY_WORK_INSIGHT = 0,
			"聊天" = 0,
			"压倒" = 0,
			"说谎是不对的!" = 100,
		),
		"lie3" = list(
			"木能" = 0,
			ABNORMALITY_WORK_INSIGHT = 0,
			"勾通" = 0,
			ABNORMALITY_WORK_REPRESSION = 0,
			"说谎是不对的!" = 100,
		),
		"normal" = list(
			ABNORMALITY_WORK_INSTINCT = 35,
			ABNORMALITY_WORK_INSIGHT = list(50, 55, 55, 50, 45),
			ABNORMALITY_WORK_ATTACHMENT = 45,
			ABNORMALITY_WORK_REPRESSION = list(40, 45, 45, 40, 40),
			"说谎是不对的!" = 0,
		),
	)

//Spawn
/mob/living/simple_animal/hostile/abnormality/pinocchio/PostSpawn()
	..()
	alpha = 0
	pixel_z = 16
	animate(src, alpha = 255,pixel_x = 0, pixel_z = -16, time = 4 SECONDS)
	pixel_z = 0
	if(!datum_reference?.console)
		return
	datum_reference.console.updateUsrDialog()

//Work/Misc
/mob/living/simple_animal/hostile/abnormality/pinocchio/AttemptWork(mob/living/carbon/human/user, work_type)
	if(work_type == "说谎是不对的!")
		if(lying)
			playsound(src, 'sound/abnormalities/pinocchio/success.ogg', 40, 0, 1)
			caught_lie = TRUE
			lying = FALSE
			datum_reference.qliphoth_change(1)
			PostWorkEffect()
			datum_reference.console.updateUsrDialog()
			return
		else
			datum_reference.qliphoth_change(-1)
		return
	return ..()

/mob/living/simple_animal/hostile/abnormality/pinocchio/PostWorkEffect(mob/living/carbon/human/user, work_type, pe)
	if(lying)
		playsound(src, 'sound/abnormalities/pinocchio/lie.ogg', 40, 0, 1)
		datum_reference.qliphoth_change(-1)
		new /obj/effect/temp_visual/pinocchio/lies(get_turf(src))
		return
	if(caught_lie)
		caught_lie = FALSE
		var/list/new_work_chances = modular_work_chance["normal"]
		work_chances = new_work_chances.Copy()
		datum_reference.available_work = work_chances
		new /obj/effect/temp_visual/pinocchio/caught(get_turf(src))
		return
	playsound(src, 'sound/abnormalities/pinocchio/activate.ogg', 40, 0, 1)
	new /obj/effect/temp_visual/pinocchio(get_turf(src))
	if(!lying && prob(30))
		var/lienumber = pick("lie1","lie2","lie3")
		var/list/new_work_chances = modular_work_chance[lienumber]
		lying = TRUE
		work_chances = new_work_chances.Copy()
		datum_reference.available_work = work_chances

/mob/living/simple_animal/hostile/abnormality/pinocchio/IsContained()
	if(realboy)//We want to check if its actually breaching by checking if his breach form exists
		return FALSE
	return ..()

//Breach
/mob/living/simple_animal/hostile/abnormality/pinocchio/BreachEffect(mob/living/carbon/human/user, breach_type)
	playsound(src, 'sound/abnormalities/pinocchio/activate.ogg', 40, 0, 1)
	density = FALSE
	animate(src, alpha = 0,pixel_x = 0, pixel_z = 16, time = 4 SECONDS)
	SLEEP_CHECK_DEATH(1 SECONDS)
	realboy = new (get_turf(src)) //Technically the breach version is a separate entity, requires a lot of tinkering but works.
	RegisterSignal(realboy, COMSIG_LIVING_DEATH, PROC_REF(PuppetDeath))
	SEND_GLOBAL_SIGNAL(COMSIG_GLOB_ABNORMALITY_BREACH, src)
	if(istype(datum_reference))
		deadchat_broadcast(" has breached containment.", "<b>[src.name]</b>", src, get_turf(src))
	remove_from_mob_list()
	realboy.name = "匹诺曹撒谎者"
	realboy.real_name = "匹诺曹撒谎者"
	realboy.adjust_all_attribute_levels(100, FALSE)
	realboy.adjust_attribute_bonus(FORTITUDE_ATTRIBUTE, 340) // 440 health
	realboy.adjust_attribute_bonus(JUSTICE_ATTRIBUTE, -100)
	realboy.health = realboy.maxHealth
	realboy.alpha = 0
	realboy.pixel_z = 16
	animate(realboy, alpha = 255,pixel_x = 0, pixel_z = -16, time = 0.5 SECONDS)
	realboy.pixel_z = 0
	realboy.physiology.red_mod *= 1.2 //Matches wearing its own E.G.O.
	realboy.physiology.white_mod *= 0.5
	realboy.physiology.black_mod *= 0.7
	realboy.physiology.pale_mod *= 0.9
	realboy.put_in_l_hand(new /obj/item/ego_weapon/marionette/abnormality(realboy))
	ADD_TRAIT(realboy, TRAIT_COMBATFEAR_IMMUNE, "Abnormality")
	ADD_TRAIT(realboy, TRAIT_WORK_FORBIDDEN, "Abnormality")
	ADD_TRAIT(realboy, TRAIT_IGNOREDAMAGESLOWDOWN, "Abnormality")
	ADD_TRAIT(realboy, TRAIT_NODROP, "Abnormality")
	ADD_TRAIT(realboy, TRAIT_STUNIMMUNE, "Abnormality")
	ADD_TRAIT(realboy, TRAIT_PUSHIMMUNE, "Abnormality")
	realboy.update_icon()

	//--Side Gamemodes stuff--
	//For playable abnormalities, directly lets the playing currently controlling pinocchio get control of the spawned mob
	if(client)
		mind.transfer_to(realboy)
	//Prevents pinocchio from going insane on Rcorp.
	if(!IsCombatMap())
		realboy.ai_controller = /datum/ai_controller/insane/murder/puppet
		realboy.InitializeAIController()
		realboy.apply_status_effect(/datum/status_effect/panicked_type/puppet)
	//Destroys the invisible pinocchio, as it is unecessary in Rcorp, also gives him NV goggles and shoes.
	else
		realboy.equip_to_slot(new /obj/item/clothing/shoes/combat, ITEM_SLOT_FEET)
		qdel(src)
	return TRUE

/mob/living/simple_animal/hostile/abnormality/pinocchio/proc/PuppetDeath(gibbed) //we die when the puppet mob dies
	UnregisterSignal(realboy, COMSIG_LIVING_DEATH)
	if(!QDELETED(realboy))
		realboy.dropItemToGround(realboy.get_inactive_held_item())
		realboy.dropItemToGround(realboy.get_active_held_item())
		QDEL_IN(realboy, 15) //In theory we could do an egg transformation at this point but I have no sprite.
	death()

/mob/living/simple_animal/hostile/abnormality/pinocchio/CreateAbnoCore()//The simple mob created will leave a core behind when regular conditions are fulfilled ie. when this proc is called
	realboy.core_enabled = TRUE
	return

//Special item
/obj/item/ego_weapon/marionette/abnormality
	name = "说谎者的七弦琴"
	desc = "一把木斧，不知何故锋利得吓人，看起来很脆弱."
	damtype = WHITE_DAMAGE

	item_flags = ABSTRACT
	var/delete_timer

/obj/item/ego_weapon/marionette/abnormality/attack(mob/living/M, mob/living/user)
	if(ishuman(M))
		var/mob/living/carbon/human/L = M
		if(L.sanity_lost)
			damtype = RED_DAMAGE
	..()
	damtype = WHITE_DAMAGE

/obj/item/ego_weapon/marionette/abnormality/dropped(mob/user)
	. = ..()
	if(!QDELING(src))
		delete_timer = addtimer(CALLBACK(src, PROC_REF(TryDelete), user), 3 SECONDS, TIMER_STOPPABLE)

/obj/item/ego_weapon/marionette/abnormality/proc/TryDelete(mob/user)
	if(!delete_timer)
		return
	deltimer(delete_timer)
	delete_timer = null
	qdel(src)

/obj/item/ego_weapon/marionette/abnormality/equipped(mob/living/carbon/human/user, slot)
	. = ..()
	if(delete_timer)
		deltimer(delete_timer)
		delete_timer = null
	if(user.dna.species.id != "puppet")
		to_chat(user, span_warning("[src]在你的手中崩溃成碎片!"))
		qdel(src)
		return


//Effects
/obj/effect/temp_visual/pinocchio
	icon = 'ModularTegustation/Teguicons/tegu_effects.dmi'
	icon_state = "curiosity"
	duration = 15

/obj/effect/temp_visual/pinocchio/Initialize()
	. = ..()
	animate(src, alpha = 255,pixel_x = 0, pixel_z = 24, time = 0 SECONDS)
	src.pixel_z = 24

/obj/effect/temp_visual/pinocchio/lies
	icon_state = "lies"

/obj/effect/temp_visual/pinocchio/caught
	icon_state = "long-nosed"

//Special panic type for carbon mob
/datum/ai_controller/insane/murder/puppet
	lines_type = /datum/ai_behavior/say_line/insanity_murder/puppet
	continue_processing_when_client = FALSE //Prevents playable pinocchio from going around murdering everyone.

/datum/ai_controller/insane/murder/puppet/CanTarget(atom/movable/thing)
	. = ..()
	var/mob/living/living_pawn = pawn
	if(. && isliving(thing) && living_pawn.faction_check_mob(thing))
		return FALSE

/datum/status_effect/panicked_type/puppet
	icon = null

/datum/ai_behavior/say_line/insanity_murder/puppet
	lines = list(
		"我像往常一样渴望学习，你想看我学习吗?",
		"啦啦啦...我随众民所唱的谎言之歌而唱.",
		"我看起来像人类吗? 我希望我是...",
		"相信我的谎言是人们的错.",
	)

//Carbon code
/mob/living/carbon/human/species/pinocchio //a real boy. Compatiable with being spawned by admins to boot! Can't panic outside of fear, though.
	race = /datum/species/puppet
	faction = list("hostile")
	var/core_enabled = FALSE

/mob/living/carbon/human/species/pinocchio/Initialize(mapload, cubespawned=FALSE, mob/spawner) //There is basically no documentation for bodyparts and hair, so this was the next best thing.
	. = ..()
	var/strings = icon('icons/mob/mutant_bodyparts.dmi', "strings_pinnochio_ADJ")
	src.add_overlay(strings)

/mob/living/carbon/human/species/pinocchio/canBeHandcuffed()
	return FALSE

/mob/living/carbon/human/species/pinocchio/UnarmedAttack(atom/A, proximity)
	if((istype(A, /obj/structure/toolabnormality/touch)) || (istype(A, /obj/structure/bough)))
		to_chat(src, span_userdanger("你的愚蠢令人印象深刻."))
		return
	. = ..()

/mob/living/carbon/human/species/pinocchio/Destroy()
	if(core_enabled)
		CreateAbnoCore()
	..()

/mob/living/carbon/human/species/pinocchio/proc/CreateAbnoCore()//this is at the carbon level
	var/obj/structure/abno_core/C = new(get_turf(src))
	C.name = "匹诺曹核心"
	C.desc = "The core of 匹诺曹"
	C.icon_state = ""//core icon goes here
	C.contained_abno = /mob/living/simple_animal/hostile/abnormality/pinocchio//release()ing or extract()ing this core will spawn the abnormality, making it a valid core.
	C.threat_level = 3
	C.icon = 'ModularTegustation/Teguicons/abno_cores/he.dmi'
	C.ego_list = list(
		/datum/ego_datum/weapon/marionette,
		/datum/ego_datum/armor/marionette,
	)

/datum/species/puppet
	name = "木偶"
	id = "puppet"
	sexes = FALSE
	hair_color = "352014"
	say_mod = "creaks, snaps"
	attack_verb = "slash"
	attack_sound = 'sound/abnormalities/pinocchio/attack.ogg'
	miss_sound = 'sound/abnormalities/pinocchio/attack.ogg'
	meat = /obj/item/stack/sheet/mineral/wood
	knife_butcher_results = list(/obj/item/stack/sheet/mineral/wood = 5)
	species_traits = list(NO_UNDERWEAR,NOBLOOD,NOEYESPRITES)
	inherent_traits = list(TRAIT_ADVANCEDTOOLUSER,TRAIT_NOMETABOLISM,TRAIT_TOXIMMUNE,TRAIT_NOBREATH,TRAIT_RESISTCOLD,TRAIT_RESISTHIGHPRESSURE,TRAIT_RESISTLOWPRESSURE,TRAIT_RADIMMUNE,TRAIT_GENELESS,\
	TRAIT_NOHUNGER,TRAIT_XENO_IMMUNE,TRAIT_NOCLONELOSS,TRAIT_LIGHT_STEP,TRAIT_BRUTEPALE,TRAIT_BRUTESANITY, TRAIT_TRUE_NIGHT_VISION,)
	punchdamagelow = 3
	punchdamagehigh = 4
	bodypart_overides = list(
	BODY_ZONE_L_ARM = /obj/item/bodypart/l_arm/puppet,\
	BODY_ZONE_R_ARM = /obj/item/bodypart/r_arm/puppet,\
	BODY_ZONE_HEAD = /obj/item/bodypart/head/puppet,\
	BODY_ZONE_L_LEG = /obj/item/bodypart/l_leg/puppet,\
	BODY_ZONE_R_LEG = /obj/item/bodypart/r_leg/puppet,\
	BODY_ZONE_CHEST = /obj/item/bodypart/chest/puppet)
	speedmod = 1.3
	changesource_flags = MIRROR_BADMIN | WABBAJACK
	burnmod = 2

/datum/species/puppet/check_roundstart_eligible()
	return FALSE //heck no

/obj/item/bodypart/head/puppet
	name = "木偶异想体头"
	desc = "a head made of ...wood?"
	icon = 'icons/mob/human_parts.dmi'
	icon_state = "puppet_head"
	dismemberable = FALSE
	can_be_disabled = FALSE

/obj/item/bodypart/chest/puppet
	name = "木偶异想体躯干"
	desc = "a torso made of ...wood?"
	icon = 'icons/mob/human_parts.dmi'
	icon_state = "puppet_chest"

/obj/item/bodypart/l_arm/puppet
	name = "木偶异想体左臂"
	desc = "a limb made of ...wood?"
	icon = 'icons/mob/human_parts.dmi'
	icon_state = "puppet_l_arm"
	dismemberable = FALSE
	can_be_disabled = FALSE

/obj/item/bodypart/r_arm/puppet
	name = "木偶异想体右臂"
	desc = "a limb made of ...wood?"
	icon = 'icons/mob/human_parts.dmi'
	icon_state = "puppet_r_arm"
	dismemberable = FALSE
	can_be_disabled = FALSE

/obj/item/bodypart/l_leg/puppet
	name = "木偶异想体左腿"
	desc = "a limb made of ...wood?"
	icon = 'icons/mob/human_parts.dmi'
	icon_state = "puppet_l_leg"
	dismemberable = FALSE
	can_be_disabled = FALSE

/obj/item/bodypart/r_leg/puppet
	name = "木偶异想体右腿"
	desc = "a limb made of ...wood?"
	icon = 'icons/mob/human_parts.dmi'
	icon_state = "puppet_r_leg"
	dismemberable = FALSE
	can_be_disabled = FALSE
