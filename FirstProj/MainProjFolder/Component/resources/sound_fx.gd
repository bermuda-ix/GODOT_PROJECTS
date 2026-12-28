extends Node

@onready var sounds : Dictionary = {
	"hit1" = "res://Art_Components/Effects/sound/Socapex - Evol Online SFX - Punches and hits/Socapex - Evol Online SFX - Punches and hits/Socapex - Swordsmall_1.wav",
	"hit2" = "res://Art_Components/Effects/sound/Socapex - Evol Online SFX - Punches and hits/Socapex - Evol Online SFX - Punches and hits/Socapex - Swordsmall_2.wav",
	"hit3" = "res://Art_Components/Effects/sound/Socapex - Evol Online SFX - Punches and hits/Socapex - Evol Online SFX - Punches and hits/Socapex - Swordsmall_3.wav",

	"swing1" = "res://Art_Components/Effects/sound/swishes/swishes/swish-1.wav",
	"swing2" = "res://Art_Components/Effects/sound/swishes/swishes/swish-3.wav",
	"swing3" = "res://Art_Components/Effects/sound/swishes/swishes/swish-5.wav",
	"parry_sfx" = "res://Art_Components/Effects/sound/Socapex - Evol Online SFX - Punches and hits/Socapex - Evol Online SFX - Punches and hits/Socapex - big punch.wav",
	"shotgun_fire" = "res://Art_Components/Effects/sound/mike_koenig-shotgun/mike_koenig-shotgun/10 Guage Shotgun-SoundBible.com-74120584.wav",
	"reload" = "res://Art_Components/Effects/sound/mike_koenig-shotgun/mike_koenig-shotgun/Chambering A Round-SoundBible.com-854171848.wav"
	}

#Shotgun SFX
const _10_GUAGE_SHOTGUN_SOUND = "res://Art_Components/Effects/sound/mike_koenig-shotgun/mike_koenig-shotgun/10 Guage Shotgun-SoundBible.com-74120584.wav"
const CHAMBERING_A_ROUND_SOUND = "res://Art_Components/Effects/sound/mike_koenig-shotgun/mike_koenig-shotgun/Chambering A Round-SoundBible.com-854171848.wav"
const DRY_FIRE_GUN_SOUND = "res://Art_Components/Effects/sound/mike_koenig-shotgun/mike_koenig-shotgun/Dry Fire Gun-SoundBible.com-2053652037.wav"
const EJECTING_MAGAZINE_SOUND = "res://Art_Components/Effects/sound/mike_koenig-shotgun/mike_koenig-shotgun/Ejecting Magazine-SoundBible.com-1801520333.wav"
const LOADING_SHOTGUN_SOUND = "res://Art_Components/Effects/sound/mike_koenig-shotgun/mike_koenig-shotgun/Loading Shotgun-SoundBible.com-1501931317.wav"
const POP_CLIP_IN_SOUND = "res://Art_Components/Effects/sound/mike_koenig-shotgun/mike_koenig-shotgun/Pop Clip In-SoundBible.com-583746573.wav"
const PUMP_SHOTGUN_2X_SOUND = "res://Art_Components/Effects/sound/mike_koenig-shotgun/mike_koenig-shotgun/Pump Shotgun 2x-SoundBible.com-278688366.wav"
const PUMP_SHOTGUN_SOUND = "res://Art_Components/Effects/sound/mike_koenig-shotgun/mike_koenig-shotgun/Pump Shotgun-SoundBible.com-1653268682.wav"
const SHOTGUN_SOUND = "res://Art_Components/Effects/sound/mike_koenig-shotgun/mike_koenig-shotgun/Shotgun-SoundBible.com-862990674.wav"

#Punch SFX
const PUNCH_DESIGNED_HEAVY_12 = "res://Art_Components/Effects/sound/hits/PUNCH_DESIGNED_HEAVY_12.wav"
const PUNCH_DESIGNED_HEAVY_14 = "res://Art_Components/Effects/sound/hits/PUNCH_DESIGNED_HEAVY_14.wav"
const PUNCH_DESIGNED_HEAVY_15 = "res://Art_Components/Effects/sound/hits/PUNCH_DESIGNED_HEAVY_15.wav"

#Sword SFX
const SWISH_1 = "res://Art_Components/Effects/sound/swishes/swishes/swish-1.wav"
const SWISH_2 = "res://Art_Components/Effects/sound/swishes/swishes/swish-2.wav"
const SWISH_3 = "res://Art_Components/Effects/sound/swishes/swishes/swish-3.wav"
const SWISH_4 = "res://Art_Components/Effects/sound/swishes/swishes/swish-4.wav"
const SWISH_5 = "res://Art_Components/Effects/sound/swishes/swishes/swish-5.wav"
const SWISH_6 = "res://Art_Components/Effects/sound/swishes/swishes/swish-6.wav"
const SWISH_7 = "res://Art_Components/Effects/sound/swishes/swishes/swish-7.wav"
const SWISH_8 = "res://Art_Components/Effects/sound/swishes/swishes/swish-8.wav"
const SWISH_9 = "res://Art_Components/Effects/sound/swishes/swishes/swish-9.wav"
const SWISH_10 = "res://Art_Components/Effects/sound/swishes/swishes/swish-10.wav"
const SWISH_11 = "res://Art_Components/Effects/sound/swishes/swishes/swish-11.wav"
const SWISH_12 = "res://Art_Components/Effects/sound/swishes/swishes/swish-12.wav"
const SWISH_13 = "res://Art_Components/Effects/sound/swishes/swishes/swish-13.wav"

#Shoot SFX
const ALIENSHOOT_1 = "res://Art_Components/Effects/sound/alienshoot1.ogg"

#Explosion SFX
const QUBODUP_BANG_LONG = "res://Art_Components/Effects/sound/qubodup-Bangs/qubodup-Bangs/ogg_vorbis/qubodup-BangLong.ogg"
const QUBODUP_BANG_MID = "res://Art_Components/Effects/sound/qubodup-Bangs/qubodup-Bangs/ogg_vorbis/qubodup-BangMid.ogg"
const QUBODUP_BANG_SHORT = "res://Art_Components/Effects/sound/qubodup-Bangs/qubodup-Bangs/ogg_vorbis/qubodup-BangShort.ogg"

#Impact SFX
const SOCAPE_SMALL_KNOCK = "res://Art_Components/Effects/sound/Socapex - Evol Online SFX - Punches and hits/Socapex - Evol Online SFX - Punches and hits/Socapex - small knock.wav"
const SOCAPEX_SWORDSMALL_2 = "uid://ra1umenu5afl"
const SOCAPEX_SWORDSMALL = "uid://i4uxrtmts5gw"
const SOCAPEX_NEW_HITS_2 = "uid://dwklbfjnk7beo"
const SOCAPEX_NEW_HITS_1 = "uid://djtknl8wsve47"


#Enums
enum ImpactSFX {SOCAPE_SMALL_KNOCK, SOCAPEX_SWORDSMALL_2, SOCAPEX_NEW_HITS_2, QUBODUP_BANG_LONG, QUBODUP_BANG_MID, QUBODUP_BANG_SHORT}
