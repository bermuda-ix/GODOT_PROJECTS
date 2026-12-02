class_name ShootingBT extends BTState

@export var turret : Turret
@export var stagger : Stagger
@export var health : Health
@export var shoot_attack_manager : ShootAttackManager = null
@export var animation_player: AnimationPlayer = null
@export_category("shared_ammo")
@export var shared_ammo := false
@export var ammo_pool_handler : AmmoPoolHandler = null

func _ready() -> void:
	#blackboard.bind_var_to_property("ammo", turret, "&ammo_count", true)
	#blackboard.bind_var_to_property("stagger", stagger, "&stagger", true)
	blackboard.set_var("empty_clip", false)
	if shared_ammo:
		blackboard.set_var("ammo", ammo_pool_handler.ammo_pool)
	else:
		blackboard.set_var("ammo", turret.ammo_count)
	blackboard.set_var("stagger", stagger.stagger)
	blackboard.set_var("health", health.health)
	if shoot_attack_manager!=null:
		shoot_attack_manager.reloading.connect(_on_shoot_attack_manager_reloading)
		shoot_attack_manager.reloading_done.connect(_on_shoot_attack_manager_reloading_done)

func _update(delta: float) -> void:
	if shared_ammo:
		blackboard.set_var("ammo", ammo_pool_handler.ammo_pool)
	else:
		blackboard.set_var("ammo", turret.ammo_count)
	blackboard.set_var("stagger", stagger.stagger)
	blackboard.set_var("health", health.health)



func _on_shoot_attack_manager_reloading_done() -> void:
	blackboard.set_var("reloaded", true)


func _on_shoot_attack_manager_reloading() -> void:
	blackboard.set_var("reloaded", false)

func restart_animation() -> void:
	if animation_player.is_playing() and animation_player!=null:
		animation_player.seek(0, true) 
