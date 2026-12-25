#define STATUS_EFFECT_REDPOSSESS /datum/status_effect/red_possess
/mob/living/simple_animal/hostile/abnormality/red_shoes
	name = "红舞鞋"//(出自脑叶)（安徒生童话 红舞鞋）
	desc = "一双雅致的红色女鞋，像是古董款式，但没有说明它是在哪里和如何制造的."
	health = 220
	maxHealth = 220
	icon = 'ModularTegustation/Teguicons/32x32.dmi'
	icon_state = "redshoes"
	icon_living = "redshoes"
	icon_dead = "redshoes_breach"//dels on death if it's possessing someone. Egg goes here
	portrait = "red_shoes"
	can_breach = TRUE
	gender = NEUTER
	threat_level = HE_LEVEL
	damage_coeff = list(RED_DAMAGE = 1, WHITE_DAMAGE = 1, BLACK_DAMAGE = 1, PALE_DAMAGE = 1)
	start_qliphoth = 2
	work_chances = list(
		ABNORMALITY_WORK_INSTINCT = list(50, 50, 45, 50, 60),
		ABNORMALITY_WORK_INSIGHT = list(50, 60, 55, 55, 55),
		ABNORMALITY_WORK_ATTACHMENT = list(99, 99, 50, 40, 30),
		ABNORMALITY_WORK_REPRESSION = 0,
	)
	work_damage_upper = 6
	work_damage_lower = 4
	work_damage_type = RED_DAMAGE
	chem_type = /datum/reagent/abnormality/sin/wrath
	max_boxes = 16
	del_on_death = TRUE
	death_message = "crumples into a pile of bones."
	attack_sound = 'sound/abnormalities/redshoes/RedShoes_Attack.ogg'
	melee_damage_lower = 3
	melee_damage_upper = 6
	melee_damage_type = RED_DAMAGE
	move_to_delay = 2
	rapid_melee = 2
	ego_list = list(
		/datum/ego_datum/weapon/sanguine,
		/datum/ego_datum/armor/sanguine,
	)
	gift_type =  /datum/ego_gifts/desire
	abnormality_origin = ABNORMALITY_ORIGIN_LOBOTOMY

	observation_prompt = "眼前有一双红舞鞋。<br>\
		它可能正摆在我面前，或已穿在我脚上。我是......"
	observation_choices = list( //TODO: Second line of dialogue, must be coded
		"正穿着" = list(TRUE, "我穿上了这双鞋。<br>\
			无比合脚，感觉美妙。<br>恍若置身异界的错觉袭来。<br>\
			面前出现锋利的斧头或许早已高举，而我此时方才察觉。<br>\
			武器将改变一切。"),
		"未穿着" = list(FALSE, "我并未穿上舞鞋。<br>\
			鞋的猩红色正逐渐加深。"),
	)

	work_start_lines = list("%ABNO被安放在一块精美的天鹅绒垫上，就像是在展出一样.",
	"如果你在%ABNO中看到类似牙齿的东西，那一定是某种障眼法.",
	"无论是谁看到%ABNO，都会产生一种“想要穿上”的冲动.", "女孩泪流满面地哀求着. \"先生，求您把我的脚砍下来吧！\"")
	early_work_lines = list("%PERSON将%ABNO放到垫子上后开始了工作.",
	"%ABNO掉到了地上，就好像最近有人碰过它似的.", "%PERSON将%ABNO清理干净后继续进行工作.")
	middle_work_lines = list("%ABNO那红色的珐琅皮革在灯光下闪闪发光.",
	"尽管有些磨损，可%ABNO的踝带依然很有光彩.",
	"红舞鞋”有着悠远的历史，那条磨损的踝带正无声地诉说这着一切.",
	"%ABNO的皮革保养得非常好，这真是不可思议.")
	late_work_lines = list("%PERSON在工作时偷偷瞥了%ABNO一眼.",
	"%PERSON正盯着%ABNO看", "%PERSON无法集中注意力，停下了手头的工作，直勾勾地看着“红舞鞋.",
	"为了避免再看到%ABNO，%PERSON把头转向另一边，并试图重新开始手头的工作.")
	work_end_lines = list("%ABNO显然不是一个活着的有机体，可它能够营造出阴郁的氛围.",
	"%ABNO不是一个活着的有机体，但它独特的氛围让周围的人想起了它血腥的过往.", "%ABNO那深红的颜色看起来很眼熟.", "%ABNO被静静地放置在那儿.")

	//For solo breach
	var/mob/living/simple_animal/hostile/aminion/red_shoe/second_foot

	var/mutable_appearance/breach_icon
	var/mob/living/possessee
	var/list/death_lines = list(
		"把它们还给我！",
		"别从我身边夺走...",
		"不不不！别拿走，不要！",
		"对不起...",
	)
	var/list/possessee_lines = list(
		"人都去哪了？",
		"快看我！这双舞鞋多漂亮！",
		"你们都得看看我的舞鞋多可爱！",
		"沾上血迹后更美了。",
	)
	var/list/finisher_lines = list(
		"我告诉过你，我不会交出鞋子.",
		"鞋子沾上血后会更美。",
		"你是睡着了吗？",
	)
	var/finishing = FALSE
	var/datum/looping_sound/redshoes_ambience/soundloop
	var/numbermarked = 0//default amount of people that get possessed
	var/say_chance = 7

//*** Simple Mob Procs ***//
/mob/living/simple_animal/hostile/abnormality/red_shoes/Life()
	. = ..()
	if(!.)//dead
		return
	if(!possessee)
		return
	if(finishing)
		return
	if(!prob(say_chance))
		return
	var/line = pick(possessee_lines)
	say(line)

/mob/living/simple_animal/hostile/abnormality/red_shoes/CanAttack(atom/the_target)
	if(finishing)
		return FALSE
	return ..()

/mob/living/simple_animal/hostile/abnormality/red_shoes/Move()
	if(finishing)
		return FALSE
	return ..()

/mob/living/simple_animal/hostile/abnormality/red_shoes/Goto(target, delay, minimum_distance)
	if(finishing)
		return FALSE
	return ..()

/mob/living/simple_animal/hostile/abnormality/red_shoes/DestroySurroundings()
	if(finishing)
		return FALSE
	return ..()

/mob/living/simple_animal/hostile/abnormality/red_shoes/death()
	if(possessee)
		death_message = FALSE
		del_on_death = TRUE
	density = FALSE
	for(var/obj/O in src)
		O.forceMove(loc)
	if(possessee)//hopefully this refers to the specific individual
		var/mob/living/carbon/human/H = possessee
		possessee.status_flags &= ~GODMODE
		possessee.forceMove(loc)
		possessee = null
		REMOVE_TRAIT(H, TRAIT_NOBREATH, type)
		REMOVE_TRAIT(H, TRAIT_INCAPACITATED, type)
		REMOVE_TRAIT(H, TRAIT_IMMOBILIZED, type)
		REMOVE_TRAIT(H, TRAIT_HANDS_BLOCKED, type)
		H.say(pick(death_lines))
		H.adjustBruteLoss(500)//the host dies
		var/obj/item/bodypart/l_foot = H.get_bodypart(BODY_ZONE_L_LEG)//Feet are defined as BODY_ZONE_PRECISE_L_FOOT. Does the dismember proc not affect them?
		var/obj/item/bodypart/r_foot = H.get_bodypart(BODY_ZONE_R_LEG)
		if(!HAS_TRAIT(H, TRAIT_NODISMEMBER))
			playsound(src, 'sound/abnormalities/redshoes/RedShoes_Kill.ogg', 100, 1)
			l_foot?.dismember()
			r_foot?.dismember()
	for(var/mob/living/carbon/human/H in GLOB.mob_living_list)//stops possessing people, prevents runtimes. Panicked players are ghosted so use mob_living_list
		UnPossess(H)
	QDEL_NULL(soundloop)
	return ..()

/mob/living/simple_animal/hostile/abnormality/red_shoes/Destroy()
	if(soundloop)
		QDEL_NULL(soundloop)
	for(var/obj/O in src)
		O.forceMove(loc)
	if(possessee)//hopefully this refers to the specific individual
		var/mob/living/carbon/human/H = possessee
		possessee.status_flags &= ~GODMODE
		possessee.forceMove(loc)
		possessee = null
		REMOVE_TRAIT(H, TRAIT_NOBREATH, type)
		REMOVE_TRAIT(H, TRAIT_INCAPACITATED, type)
		REMOVE_TRAIT(H, TRAIT_IMMOBILIZED, type)
		REMOVE_TRAIT(H, TRAIT_HANDS_BLOCKED, type)
		H.say(pick(death_lines))
		H.adjustBruteLoss(500)//the host dies
		var/obj/item/bodypart/l_foot = H.get_bodypart(BODY_ZONE_L_LEG)//Feet are defined as BODY_ZONE_PRECISE_L_FOOT. Does the dismember proc not affect them?
		var/obj/item/bodypart/r_foot = H.get_bodypart(BODY_ZONE_R_LEG)
		if(!HAS_TRAIT(H, TRAIT_NODISMEMBER))
			playsound(src, 'sound/abnormalities/redshoes/RedShoes_Kill.ogg', 100, 1)
			l_foot?.dismember()
			r_foot?.dismember()
	for(var/mob/living/carbon/human/H in GLOB.mob_living_list)//stops possessing people, prevents runtimes. Panicked players are ghosted so use mob_living_list
		UnPossess(H)
	second_foot = null
	return ..()

/mob/living/simple_animal/hostile/abnormality/red_shoes/Initialize()
	. = ..()
	if(locate(/obj/structure/redshoes_cushion) in get_turf(src))
		icon_state = "redshoes"
		update_icon()
	soundloop = new(list(src), FALSE)

/mob/living/simple_animal/hostile/abnormality/red_shoes/PostSpawn()
	if(locate(/obj/structure/redshoes_cushion) in get_turf(src))
		return
	new /obj/structure/redshoes_cushion(get_turf(src))
	soundloop.start()
	return ..()

//*** Work Mechanics ***//
/mob/living/simple_animal/hostile/abnormality/red_shoes/proc/Apply_Desire(mob/living/carbon/human/user)
	if(user.has_status_effect(/datum/status_effect/red_possess))//crimsons ownzoned people too hard
		return
	user.apply_status_effect(STATUS_EFFECT_REDPOSSESS)//desire applied
	playsound(src, 'sound/abnormalities/redshoes/RedShoes_Activate.ogg', 100, 1)
	return

/mob/living/simple_animal/hostile/abnormality/red_shoes/FailureEffect(mob/living/carbon/human/user, work_type, pe)
	. = ..()
	datum_reference.qliphoth_change(-1)
	return

/mob/living/simple_animal/hostile/abnormality/red_shoes/PostWorkEffect(mob/living/carbon/human/user, work_type, pe)
	if(get_attribute_level(user, TEMPERANCE_ATTRIBUTE) < 60)
		Apply_Desire(user)
		user.adjustSanityLoss(500)
		user.visible_message(span_userdanger("[user]无视指令，目光无法从红舞鞋上移开. [user]正伸手去拿舞鞋."), span_userdanger("多美的舞鞋啊..."))

//***Breach Mechanics***//
/mob/living/simple_animal/hostile/abnormality/red_shoes/ZeroQliphoth(mob/living/carbon/human/user)//silent girl with extra steps
	if(!(status_flags & GODMODE)) // If it's breaching right now
		return
	if(possessee)//If the first check fails
		return
	SLEEP_CHECK_DEATH(30)
	if(LAZYLEN(AllLivingAgents(TRUE)) < 3)//solo breach if there aren't many agents
		BreachEffect()
		return
	numbermarked = (1 + round(LAZYLEN(GLOB.player_list) / 6))
	var/list/potentialmarked = list()//mark code from cherry
	var/list/marked = list()
	for(var/mob/living/carbon/human/L in GLOB.player_list)
		if(L.stat >= HARD_CRIT || L.sanity_lost || z != L.z) // Dead or in hard crit, insane, or on a different Z level.
			continue
		potentialmarked += L
	var/mob/living/Y
	while(numbermarked > marked.len && potentialmarked.len > 0)
		Y = pick(potentialmarked)
		potentialmarked -= Y
		if(faction_check_mob(Y, FALSE) || Y.z != z || Y.stat == DEAD)
			continue
		marked+=Y
		Apply_Desire(Y)
	datum_reference.qliphoth_change(2)
	return

/mob/living/simple_animal/hostile/abnormality/red_shoes/proc/Assimilate(mob/living/carbon/human/user)
	if(!(status_flags & GODMODE))
		return
	if(possessee)
		return
	if(!istype(user))
		return
	possessee = user
	if(user.sanity_lost)
		var/obj/item/clothing/suit/armor/ego_gear/EQ = user.get_item_by_slot(ITEM_SLOT_OCLOTHING)//copies all resistances from worn E.G.O
		if(EQ)
			var/list/temp = EQ.armor.getList()
			for(var/damtype in temp)
				temp[damtype] = 1 - (temp[damtype] / 100)
			ChangeResistances(temp)

		//Shouldn't this be its own proc?
		var/obj/item/held = user.get_active_held_item()
		var/obj/item/other_held = user.get_inactive_held_item()

		user.dropItemToGround(held)
		user.dropItemToGround(other_held)
		//We really, REALLY don't want the agent to die while assimulated
		for(var/datum/disease/D in user.diseases)
			qdel(D)
		var/parasite_slot = user.getorganslot(ORGAN_SLOT_PARASITE_EGG)
		if(parasite_slot)
			qdel(parasite_slot)
		user.status_flags |= GODMODE
		user.remove_status_effect(/datum/status_effect/panicked_type)
		//For some god forsaken reason, appearance doesn't give a shit if an overlay was removed unless there's a delay. UNLESS this is used. Thank you BYOND
		COMPILE_OVERLAYS(user)
		ADD_TRAIT(user, TRAIT_NOBREATH, type)
		ADD_TRAIT(user, TRAIT_INCAPACITATED, type)
		ADD_TRAIT(user, TRAIT_IMMOBILIZED, type)
		ADD_TRAIT(user, TRAIT_HANDS_BLOCKED, type)
		user.forceMove(src)

		playsound(src, 'sound/abnormalities/redshoes/RedShoes_Activate.ogg', 50, 1)
		name = user.name
		appearance = user.appearance
		gender = user.gender
		desc = "[user.name]笑得合不拢嘴，脚下的鞋是平常穿的那双吗?"
		maxHealth = (user.maxHealth * 4.5)
		revive(full_heal = TRUE, admin_revive = FALSE)

		add_overlay(mutable_appearance('icons/mob/clothing/feet.dmi', "red_shoes", -ABOVE_MOB_LAYER))
		add_overlay(mutable_appearance('icons/mob/inhands/weapons/ego_righthand.dmi', "sanguine", -ABOVE_MOB_LAYER))
		cut_overlay(mutable_appearance('icons/effects/32x64.dmi', "panicked", -ABOVE_MOB_LAYER))
		BreachEffect(user)
		return TRUE


/mob/living/simple_animal/hostile/abnormality/red_shoes/proc/UnPossess(mob/living/carbon/human/user)//called on death() and BreachEffect()
	if(HAS_AI_CONTROLLER_TYPE(user, /datum/ai_controller/insane/red_possess))
		user.SanityLossEffect(FORTITUDE_ATTRIBUTE)

//BreachEffect and combat
/mob/living/simple_animal/hostile/abnormality/red_shoes/BreachEffect(mob/living/carbon/human/user, breach_type)
	soundloop.stop()
	for(var/mob/living/carbon/human/H in GLOB.mob_living_list)//stops possessing people, prevents runtimes. Panicked players are ghosted so use mob_living_list
		UnPossess(H)
	score_divider = 2 //Weird case due to it being 2 entities.
	. = ..()
	if(!possessee)
		name = "红舞鞋"
		desc = "血色的光滑皮革在灯光下闪闪发光."
		icon_state = "redshoes_breach"
		icon_living = "redshoes_breach"
		ChangeResistances(list(RED_DAMAGE = 0.5, WHITE_DAMAGE = 1.5, BLACK_DAMAGE = 1, PALE_DAMAGE = 1.5))
		sleep(10)
		var/mob/living/simple_animal/hostile/aminion/red_shoe/SHOE = new(get_turf(src))
		second_foot = SHOE
	datum_reference.qliphoth_change(-2)

/mob/living/simple_animal/hostile/abnormality/red_shoes/CreateAbnoCore()//The simple mob created will leave a core behind when regular conditions are fulfilled ie. when this proc is called
	if(!second_foot || QDELETED(second_foot))
		return ..()
	second_foot.core_enabled = TRUE
	second_foot = null
	return

/mob/living/simple_animal/hostile/abnormality/red_shoes/Found(atom/A)//The solo breach generally sticks together
	if(istype(A, /mob/living/simple_animal/hostile/aminion/red_shoe))
		var/mob/living/simple_animal/hostile/aminion/red_shoe/S = A
		if(S.stat != DEAD && !S.target && !S.client && faction_check_mob(S))//cannibalized from steel ordeals
			S.Goto(src,S.move_to_delay,1)

/mob/living/simple_animal/hostile/abnormality/red_shoes/AttackingTarget(atom/attacked_target)
	. = ..()
	if(!ishuman(attacked_target))
		return
	var/mob/living/carbon/human/H = attacked_target
	if(istype(H) && (H.stat >= SOFT_CRIT || H.health < 0))
		ChopFeet(H)

/mob/living/simple_animal/hostile/abnormality/red_shoes/proc/ChopFeet(mob/living/carbon/human/H)
	if(possessee || H.health > 0)
		if(H.stat == DEAD)
			return
		finishing = TRUE
		H.Stun(4 SECONDS)
		var/line = pick(finisher_lines)
		SLEEP_CHECK_DEATH(3)
		say(line)
		attack_sound = 'sound/abnormalities/redshoes/RedShoes_Kill.ogg'
		for(var/i = 1 to 6)
			if(!targets_from.Adjacent(H) || QDELETED(H) || H.health > 0) // They can still be saved if you move them away
				finishing = FALSE
				attack_sound = initial(attack_sound)
				return
			SLEEP_CHECK_DEATH(2)
			H.attack_animal(src)
			if(i % 2 == 0)
				adjustBruteLoss(-maxHealth * 0.04) //4% per hit
			new /obj/effect/temp_visual/dir_setting/bloodsplatter(get_turf(H), pick(GLOB.alldirs))
		attack_sound = initial(attack_sound)
		finishing = FALSE
		return

	var/obj/item/bodypart/l_foot = H.get_bodypart(BODY_ZONE_L_LEG)//Feet are defined as BODY_ZONE_PRECISE_L_FOOT. Does the dismember proc not affect them?
	var/obj/item/bodypart/r_foot = H.get_bodypart(BODY_ZONE_R_LEG)
	if(HAS_TRAIT(H, TRAIT_NODISMEMBER))
		return
	if(!l_foot && !r_foot)//stops spamming the sound effect after being applied once
		return
	playsound(src, 'sound/abnormalities/redshoes/RedShoes_Kill.ogg', 100, 1)
	l_foot?.dismember()
	r_foot?.dismember()

//***Debuff Definition***/
//Possession
/datum/status_effect/red_possess//This status will cause you to special panic if your sanity reaches 0 while you have it. If red shoes isn't present or already breached, it will swap to murder panic.
	id = "redpossess"
	status_type = STATUS_EFFECT_UNIQUE
	duration = 2 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/red_possess

/atom/movable/screen/alert/status_effect/red_possess
	name = "魅力"
	desc = "红舞鞋正尝试占有你!"
	icon = 'ModularTegustation/Teguicons/status_sprites.dmi'
	icon_state = "allure"

/datum/status_effect/red_possess/on_apply()
	if(!ishuman(owner))
		qdel(src)
		return
	var/mob/living/carbon/human/status_holder = owner
	var/usertemp = (get_attribute_level(status_holder, TEMPERANCE_ATTRIBUTE))
	var/desire_damage = clamp((80 - (usertemp / 2)),80, 10)//deals between 80 and 10 white damage depending on your temperance attribute when applied.
	status_holder.deal_damage(desire_damage, WHITE_DAMAGE, attack_type = (ATTACK_TYPE_STATUS)) //DIE!
	status_holder.adjust_attribute_bonus(PRUDENCE_ATTRIBUTE, -50)//By using bonuses, this lowers your maximum prudence
	if(status_holder.sanity_lost)
		qdel(src)
		return
	return ..()

/datum/status_effect/red_possess/on_remove()
	if(!ishuman(owner))
		return
	var/mob/living/carbon/human/status_holder = owner
	status_holder.adjust_attribute_bonus(PRUDENCE_ATTRIBUTE, 50)//Return prudence back to normal
	if(status_holder.sanity_lost)
		QDEL_NULL(owner.ai_controller)
		status_holder.ai_controller = /datum/ai_controller/insane/red_possess
		status_holder.InitializeAIController()
	return ..()

/datum/status_effect/red_possess/tick()//delete the status if sanity is restored or a panic occurs
	..()
	var/mob/living/carbon/human/status_holder = owner
	if(status_holder.sanityhealth == status_holder.maxSanity)
		qdel(src)
	if(status_holder.sanity_lost)
		qdel(src)

//***Custom Panic Definiton***
/datum/ai_controller/insane/red_possess//define AI controller
	lines_type = /datum/ai_behavior/say_line/insanity_red_possess

/datum/ai_behavior/say_line/insanity_red_possess
	lines = null

/datum/ai_controller/insane/red_possess/SelectBehaviors(delta_time)//Selects red shoes as the target
	if(blackboard[BB_INSANE_CURRENT_ATTACK_TARGET] != null)
		return
	var/mob/living/simple_animal/hostile/abnormality/red_shoes/shoes
	for(var/mob/living/simple_animal/hostile/abnormality/red_shoes/M in GLOB.mob_living_list)
		if(!istype(M))
			continue
		shoes = M
	if (!shoes)//No runtimes after suppression, woohoo!
		return
	if(shoes.status_flags & GODMODE)//don't get possessed if it's already breaching
		current_behaviors += GET_AI_BEHAVIOR(/datum/ai_behavior/desire_move)
		blackboard[BB_INSANE_CURRENT_ATTACK_TARGET] = shoes

/datum/ai_behavior/desire_move//define AI behavior
	behavior_flags = AI_BEHAVIOR_REQUIRE_MOVEMENT | AI_BEHAVIOR_MOVE_AND_PERFORM
	var/list/current_path = list()

/datum/ai_behavior/desire_move/perform(delta_time, datum/ai_controller/controller)//Paths the pancicked to red shoes, causes runtimes if it's dead
	. = ..()
	var/walkspeed = 1
	var/mob/living/carbon/human/living_pawn = controller.pawn//the panicked
	if(IS_DEAD_OR_INCAP(living_pawn))//stop if the panicked is dead
		return
	var/mob/living/simple_animal/hostile/abnormality/red_shoes/target = controller.blackboard[BB_INSANE_CURRENT_ATTACK_TARGET]
	if(!istype(target))
		finish_action(controller, FALSE)
		return
	if(!LAZYLEN(current_path))
		current_path = get_path_to(living_pawn, target, TYPE_PROC_REF(/turf, Distance_cardinal), 0, 80)
		if(!current_path) // Returned FALSE or null.
			finish_action(controller, FALSE)
			return
	if(!ishuman(living_pawn))
		return
	walkspeed -= (min(0.95,((get_attribute_level(living_pawn, JUSTICE_ATTRIBUTE)) * 0.01)))//one-hundreth of a second for every point of justice, capped at 95
	addtimer(CALLBACK(src, PROC_REF(Movement), controller), walkspeed SECONDS, TIMER_UNIQUE)
	if(isturf(target.loc) && living_pawn.Adjacent(target))
		finish_action(controller, TRUE)
		return

/datum/ai_behavior/desire_move/proc/Movement(datum/ai_controller/controller)//Ditto
	var/mob/living/carbon/human/living_pawn = controller.pawn
	var/mob/living/simple_animal/hostile/abnormality/red_shoes/target = controller.blackboard[BB_INSANE_CURRENT_ATTACK_TARGET]
	if(!target)
		if(living_pawn)//there's a runtime if you panic right next to it
			living_pawn.SanityLossEffect(FORTITUDE_ATTRIBUTE)//switch to a murder panic
		return
	if(!LAZYLEN(current_path))
		living_pawn.SanityLossEffect(FORTITUDE_ATTRIBUTE)//ditto
		return
	var/target_turf = current_path[1]
	step_towards(living_pawn, target_turf)
	current_path.Cut(1, 2)
	if(target)
		if(isturf(target.loc) && living_pawn.Adjacent(target))
			finish_action(controller, TRUE)
			return

/datum/ai_behavior/desire_move/finish_action(datum/ai_controller/controller, succeeded)//When the panicked reach Red Shoes
	. = ..()
	var/mob/living/carbon/human/living_pawn = controller.pawn
	var/mob/living/simple_animal/hostile/abnormality/red_shoes/target = controller.blackboard[BB_INSANE_CURRENT_ATTACK_TARGET]
	if(succeeded)
		QDEL_NULL(living_pawn.ai_controller)
		target.Assimilate(living_pawn)//breaches red shoes with target as the argument for user
	controller.blackboard[BB_INSANE_CURRENT_ATTACK_TARGET] = null

//Simple mob
/mob/living/simple_animal/hostile/aminion/red_shoe
	name = "红舞鞋"
	desc = "牙齿和腿骨从这只破旧的鞋子里伸出来，仿佛穿鞋者的意志得到了体现."
	health = 220
	maxHealth = 220
	icon = 'ModularTegustation/Teguicons/32x32.dmi'
	icon_state = "redshoes_breach2"
	icon_living = "redshoes_breach2"
	icon_dead = "redshoes_breach2"//dels on death
	gender = NEUTER
	damage_coeff = list(RED_DAMAGE = 0.5, WHITE_DAMAGE = 1, BLACK_DAMAGE = 1.5, PALE_DAMAGE = 1.5)
	del_on_death = TRUE
	death_message = "crumples into a pile of bones."
	attack_sound = 'sound/abnormalities/redshoes/RedShoes_Attack.ogg'
	melee_damage_lower = 3
	melee_damage_upper = 6
	melee_damage_type = RED_DAMAGE
	speed = 1
	move_to_delay = 3
	threat_level = HE_LEVEL
	score_divider = 2
	var/core_enabled = FALSE

/mob/living/simple_animal/hostile/aminion/red_shoe/AttackingTarget(atom/attacked_target)
	. = ..()
	if(!ishuman(attacked_target))
		return
	var/mob/living/carbon/human/H = attacked_target
	if(istype(H) && (H.stat >= SOFT_CRIT || H.health < 0))
		ChopFeet(H)

/mob/living/simple_animal/hostile/aminion/red_shoe/proc/ChopFeet(mob/living/carbon/human/H)
	var/obj/item/bodypart/l_foot = H.get_bodypart(BODY_ZONE_L_LEG)//Feet are defined as BODY_ZONE_PRECISE_L_FOOT. Does the dismember proc not affect them?
	var/obj/item/bodypart/r_foot = H.get_bodypart(BODY_ZONE_R_LEG)
	if(HAS_TRAIT(H, TRAIT_NODISMEMBER))
		return
	if(!l_foot && !r_foot)//stops spamming the sound effect after being applied once
		return
	playsound(src, 'sound/abnormalities/redshoes/RedShoes_Kill.ogg', 100, 1)
	l_foot?.dismember()
	r_foot?.dismember()

/mob/living/simple_animal/hostile/aminion/red_shoe/Destroy()
	if(core_enabled)
		CreateAbnoCore()
	..()

/mob/living/simple_animal/hostile/aminion/red_shoe/proc/CreateAbnoCore()//this is at the carbon level
	var/obj/structure/abno_core/C = new(get_turf(src))
	C.name = "Red Shoes Core"
	C.desc = "The core of Red Shoes"
	C.icon_state = ""//core icon goes here
	C.contained_abno = /mob/living/simple_animal/hostile/abnormality/red_shoes//release()ing or extract()ing this core will spawn the abnormality, making it a valid core.
	C.threat_level = 3
	C.icon = 'ModularTegustation/Teguicons/abno_cores/he.dmi'
	C.ego_list = list(
		/datum/ego_datum/weapon/sanguine,
		/datum/ego_datum/armor/sanguine,
	)

//*** Pedestal ***//
/obj/structure/redshoes_cushion
	name = "红色的底座"
	desc = "这双鞋有一定很讲究.."
	icon = 'ModularTegustation/Teguicons/32x32.dmi'
	icon_state = "redshoes_cushion"
	anchored = TRUE
	density = FALSE
	layer = BELOW_MOB_LAYER//beneath the shoes
	plane = FLOOR_PLANE
	resistance_flags = INDESTRUCTIBLE

#undef STATUS_EFFECT_REDPOSSESS
