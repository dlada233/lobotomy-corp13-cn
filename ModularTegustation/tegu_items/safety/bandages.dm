/// Safety department healing items for health, sanity, etc are covered here.
/// Injectors, bandages, and pills are the types of healing items.
/// These items take advantage of legacy code to make our own items.

/obj/item/safety_bandage/kcorp
	name = "治愈敷料"
	icon_state = "kcorp"
	desc = "用K公司药物浸泡过的敷料，能够快速治愈重伤."
	special = "能极快地修复外伤及器官损伤。短时间内不宜使用超过一次，否则极易导致药物过量。"
	list_reagents = list(/datum/reagent/medicine/helapoeisis/concentrated = 3)

/obj/item/safety_bandage/kcorp/try_heal(mob/living/patient, mob/user)
	if(patient.health >= patient.maxHealth)
		if(patient == user)
			to_chat(user, span_warning("现在使用只会导致浪费."))
			return FALSE
		to_chat(user, span_warning("[patient]看起来没有受伤."))
		return FALSE
	..()

/obj/item/safety_bandage/mcorp
	name = "月长石"
	icon_state = "mcorp"
	desc = "MDM公司出品的月长石。通过集中精神，可以用来抵御心理压力。"
	special = "能快速治愈精神损伤。短时间内不宜使用超过一次，否则极易导致药物过量。"
	list_reagents = list(/datum/reagent/medicine/enkephalin/concentrated = 3)
	use_sound = 'sound/effects/curse3.ogg'

/obj/item/safety_bandage/mcorp/try_heal(mob/living/patient, mob/user)
	if(!ishuman(patient))
		to_chat(user, span_warning("[patient]看起来不需要这个."))
	var/mob/living/carbon/human/H = patient
	if(H.sanityhealth >= H.maxSanity)
		if(H == user)
			to_chat(user, span_warning("现在使用只会导致浪费."))
			return FALSE
		to_chat(user, span_warning("[H]精神状态还算正常，至少目前是正常的."))
		return FALSE
	..()

/obj/item/safety_bandage/hcorp
	name = "鸿园浸药绷带"
	icon_state = "gauze"
	desc = "鸿园出品的“奇迹产品”。据说将皮肤浸泡在药液中，便可治愈一切病症。该产品存在副作用，但相关信息并未对外披露。"
	special = "对除暴力伤之外的各类伤害均有效，且愈合速度极快。过量使用可能导致严重的精神损伤。"
	list_reagents = list(/datum/reagent/medicine/bolus/concentrated = 3)

