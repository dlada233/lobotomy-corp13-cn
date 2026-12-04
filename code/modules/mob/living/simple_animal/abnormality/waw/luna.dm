#define STATUS_EFFECT_LUNAR /datum/status_effect/lunar
/mob/living/simple_animal/hostile/abnormality/luna
	name = "\proper 月光女神"//（出自脑叶）
	desc = "一架钢琴，旁边的凳子上坐着一个女人."
	icon = 'ModularTegustation/Teguicons/96x48.dmi'
	icon_state = "dellaluna"
	portrait = "luna"
	health = 1300
	maxHealth = 1300
	damage_coeff = list(RED_DAMAGE = 1.2, WHITE_DAMAGE = 0, BLACK_DAMAGE = 1, PALE_DAMAGE = 2)
	start_qliphoth = 3
	threat_level = WAW_LEVEL
	work_chances = list(
		ABNORMALITY_WORK_INSTINCT = list(20, 30, 40, 50, 55),
		ABNORMALITY_WORK_INSIGHT = list(40, 45, 50, 55, 55),
		ABNORMALITY_WORK_ATTACHMENT = list(30, 30, 50, 50, 55),
		ABNORMALITY_WORK_REPRESSION = 30,
		"演奏" = 100,
	)
	pixel_x = -32
	base_pixel_x = -32
	work_damage_upper = 4
	work_damage_lower = 3
	work_damage_type = WHITE_DAMAGE
	chem_type = /datum/reagent/abnormality/sin/sloth
	max_boxes = 20
	ego_list = list(
		/datum/ego_datum/weapon/moonlight,
		/datum/ego_datum/armor/moonlight,
	)
	gift_type =  /datum/ego_gifts/moonlight
	abnormality_origin = ABNORMALITY_ORIGIN_LOBOTOMY

	observation_prompt = "你尽可能恭敬地走进收容单元，钢琴旁的女人无视你的存在，只是更紧地握住手杖。<br>\
		\"开始吧。\"她命令道，双唇抿成一条细线。<br>这是她首次开口说话。<br>\
		钢琴正期待地等待着你。"
	observation_choices = list(
		"开始演奏" = list(TRUE, "你开始弹奏，没有乐谱指引，弹奏着命中注定的旋律。<br>\
			这乐声既令人难忘又美妙绝伦，<br>既恐怖又迷人。<br>\
			每次按键都让身体愈加沉重，踩着充当踏板的干瘪头颅让思维愈发迟钝。<br>\
			演奏结束时，你瘫倒在琴键上，几乎无力动弹。<br>\
			透过模糊的视线，你确信在钢琴上方看见了月亮。<br>\
			你陷入绝望。"),
		"拒绝演奏" = list(FALSE, "她未显露失望之色。<br>或许若你弹奏，便能如她般洞悉自身背后的真相。"),
	)

	work_start_lines = list("热情之炎自%ABNO的深处燃起.")
	early_work_lines = list("无需乐谱，%ABNO将指引人们完成此生最辉煌的演出.")
	late_work_lines = list("月光依附的演奏者所弹出的奏鸣曲美妙至极，它能打破人与人之间的壁障.")
	work_end_lines = list("悠扬的乐声会毫无偏见地解放每一个人.")

	var/performance = FALSE
	var/performance_length = 60 SECONDS
	var/breach_length = 404 SECONDS		//How long the song is (when I finally finish it)
	var/breached = FALSE
	var/breached_monster
	var/killspawn

/mob/living/simple_animal/hostile/abnormality/luna/Move()
	return FALSE

/mob/living/simple_animal/hostile/abnormality/luna/CanAttack(atom/the_target)
	return FALSE

/mob/living/simple_animal/hostile/abnormality/luna/death(gibbed)
	if(breached_monster)
		qdel(breached_monster)
	..()

/mob/living/simple_animal/hostile/abnormality/luna/NeutralEffect(mob/living/carbon/human/user, work_type, pe)
	. = ..()
	if(prob(50))
		datum_reference.qliphoth_change(-1)
	return

/mob/living/simple_animal/hostile/abnormality/luna/FailureEffect(mob/living/carbon/human/user, work_type, pe)
	. = ..()
	datum_reference.qliphoth_change(-1)
	return

/mob/living/simple_animal/hostile/abnormality/luna/ZeroQliphoth(mob/living/carbon/human/user)
	icon_state = "dellaluna_breach"
	//Normal breach
	if(!IsCombatMap())
		var/turf/W = pick(GLOB.department_centers)
		var/mob/living/simple_animal/hostile/aminion/luna/spawningmonster = new(get_turf(W))
		spawningmonster.owner = src
		breached_monster = spawningmonster
		addtimer(CALLBACK(src, PROC_REF(BreachEnd), user), breach_length)

	//--Side Gamemodes stuff--
	//Timer will not run the timer on Rcorp.
	else
		var/mob/living/simple_animal/hostile/aminion/luna/spawningmonster = new(get_turf(src))
		breached_monster = spawningmonster
		core_enabled = FALSE//Subject to be changed later on, as the core may need to be dropped by the monster even if not lore accurate. -Mr. H
		QDEL_IN(src, 1 SECONDS) //Destroys the piano, as it is unecessary in Rcorp.

	breached = TRUE
	if(client)
		mind.transfer_to(breached_monster) //For playable abnormalities, directly lets the playing currently controlling pianto get control of the spawned mob
	return

/mob/living/simple_animal/hostile/abnormality/luna/WorkComplete(mob/living/carbon/human/user, work_type, pe)
	if(work_type == "演奏")
		datum_reference.qliphoth_change(-1)
		if(get_attribute_level(user, PRUDENCE_ATTRIBUTE) < 60)
			user.adjustSanityLoss(-500) // It's not stated in game but performing with level 3 prudence and lower make them instantly panic

		//and half your HP.
		user.adjustBruteLoss(user.maxHealth*0.5)
	..()

/mob/living/simple_animal/hostile/abnormality/luna/Worktick(mob/living/carbon/human/user, work_type)
	if(performance)
		user.deal_damage(rand(work_damage_lower,work_damage_upper)*0.60, BLACK_DAMAGE)	//take work damage
	..()


/mob/living/simple_animal/hostile/abnormality/luna/AttemptWork(mob/living/carbon/human/user, work_type)
	if(work_type == "演奏")
		to_chat(user, span_nicegreen("请等演奏结束."))
		addtimer(CALLBACK(src, PROC_REF(PerformanceEnd), user), performance_length)
		for(var/mob/living/carbon/human/L in GLOB.player_list)
			L.apply_status_effect(STATUS_EFFECT_LUNAR)

		if(!performance)
			performance = TRUE
			playsound(user, 'sound/abnormalities/luna/moonlight_sonata.ogg', 100, FALSE, 28)	//Let the people know.

		if(breached)	//You will have to start a new performance to delete the breached abno.
			killspawn = TRUE
	return ..()

/mob/living/simple_animal/hostile/abnormality/luna/proc/BreachEnd(mob/living/carbon/human/user)
	if(!breached)
		return
	datum_reference.qliphoth_change(3)
	breached = FALSE
	icon_state = "dellaluna"
	qdel(breached_monster)


/mob/living/simple_animal/hostile/abnormality/luna/proc/PerformanceEnd(mob/living/carbon/human/user)
	if(breached && killspawn)
		BreachEnd()

	killspawn = FALSE
	performance = FALSE
	to_chat(user, span_nicegreen("演奏结束."))


//Side Gamemodes stuff, should only ever be called outside of the main gamemode
/mob/living/simple_animal/hostile/abnormality/luna/BreachEffect(mob/living/carbon/human/user, breach_type)
	ZeroQliphoth()
	return FALSE

/* Monster Half */
/mob/living/simple_animal/hostile/aminion/luna
	name = "月光"
	desc = "一个身披斗篷的高大身影."
	icon = 'ModularTegustation/Teguicons/48x64.dmi'
	icon_state = "luna"
	base_pixel_x = -8
	pixel_x = -8
	health = 900
	maxHealth = 900
	melee_damage_type = RED_DAMAGE
	damage_coeff = list(RED_DAMAGE = 1.2, WHITE_DAMAGE = 0, BLACK_DAMAGE = 1, PALE_DAMAGE = 2)
	melee_damage_lower = 14
	melee_damage_upper = 16
	rapid_melee = 1
	robust_searching = TRUE
	ranged = TRUE
	stat_attack = HARD_CRIT
	del_on_death = TRUE
	attack_verb_continuous = "beats"
	attack_verb_simple = "beat"
	attack_sound = 'sound/weapons/teasmack.ogg'
	can_patrol = TRUE
	threat_level = WAW_LEVEL
	var/aoeactive
	var/canaoe = TRUE
	var/aoerange = 5
	var/aoedamage = 30
	var/mob/living/simple_animal/hostile/abnormality/luna/owner = null

//mob/living/simple_animal/hostile/aminion/luna/Initialize()
//Cannot figure out how to make this stop
//	..()
//	playsound(src, 'sound/abnormalities/luna/mvmt3.ogg', 180, FALSE, 28)	//Let the people know.

/mob/living/simple_animal/hostile/aminion/luna/Move()
	if(aoeactive)
		return FALSE
	..()

/mob/living/simple_animal/hostile/aminion/luna/OpenFire()
	if(!canaoe)
		return
	aoeactive = TRUE
	canaoe = FALSE
	playsound(src, 'sound/magic/wandodeath.ogg', 200, FALSE, 9)
	addtimer(CALLBACK(src, PROC_REF(AOE)), 9)
	addtimer(CALLBACK(src, PROC_REF(Reset)), 7 SECONDS)


/mob/living/simple_animal/hostile/aminion/luna/proc/AOE()
	for(var/turf/T in view(aoerange, src))
		new /obj/effect/temp_visual/revenant(T)
		HurtInTurf(T, list(), aoedamage, BLACK_DAMAGE, check_faction = TRUE, hurt_mechs = TRUE, attack_type = (ATTACK_TYPE_SPECIAL))
	aoeactive = FALSE

/mob/living/simple_animal/hostile/aminion/luna/proc/Reset()
	canaoe = TRUE

/mob/living/simple_animal/hostile/aminion/luna/death(gibbed)
	if(owner)
		owner.BreachEnd()
	..()

/mob/living/simple_animal/hostile/aminion/luna/Destroy()
	owner = null
	return ..()

//Lunar
//Just the classic La Luna buff
/datum/status_effect/lunar
	id = "lunar"
	status_type = STATUS_EFFECT_UNIQUE
	duration = 60 SECONDS
	alert_type = /atom/movable/screen/alert/status_effect/lunar

/atom/movable/screen/alert/status_effect/lunar
	name = "月光祝福"
	desc = "你的自律能力会在短时间内得到加强."
	icon = 'ModularTegustation/Teguicons/status_sprites.dmi'
	icon_state = "lunar"

/datum/status_effect/lunar/on_apply()
	. = ..()
	if(!ishuman(owner))
		return
	var/mob/living/carbon/human/status_holder = owner
	status_holder.adjust_attribute_buff(JUSTICE_ATTRIBUTE, 10)
	status_holder.adjust_attribute_buff(TEMPERANCE_ATTRIBUTE, 10)

/datum/status_effect/lunar/on_remove()
	. = ..()
	if(!ishuman(owner))
		return
	var/mob/living/carbon/human/status_holder = owner
	status_holder.adjust_attribute_buff(JUSTICE_ATTRIBUTE, -10)
	status_holder.adjust_attribute_buff(TEMPERANCE_ATTRIBUTE, -10)

#undef STATUS_EFFECT_LUNAR
