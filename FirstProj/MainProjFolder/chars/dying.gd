class_name DyingState extends BTState

@export var large_enemy := false
@export var actor : Node2D
@export var death_knockback := 500
@export var death_launch := -25
@export var drop_handler : DropHandler
@export var hit_stop : HitStop
@export var death_timer : Timer = null
@export var animation_player : AnimationPlayer = null
@export var hurt_box_collision : CollisionObject2D = null
@export var actor_collision : CollisionObject2D = null

@onready var death_knockback_end : int = 0

func _enter() -> void:
	if large_enemy:
		pass
	else:
		actor.knocked_back=true
		if actor.player_right:
			actor.knockback.x=-death_knockback
			death_knockback_end=-death_knockback/4
		else:
			actor.knockback.x=death_knockback
			death_knockback_end=death_knockback/4
		actor.knockback.y=death_launch
	if "hb_collision" in actor:
		actor.hb_collision.set_deferred("disabled", true)
	#if "knocked_back" in actor:
	#	actor.knocked_back=true
	drop_handler.spawn_drop()
	hit_stop.hit_stop(0.1, 0.3)
	actor.knockback.y=death_launch
	pass


func _update(delta: float) -> void:
	actor.velocity.x=lerpf(actor.velocity.x, death_knockback_end, 0.3)
	actor.velocity.y=lerpf(actor.velocity.y, actor.gravity				, 0.1)
	print_debug(actor.velocity.y)
	if actor.is_on_floor():
		if (animation_player.is_playing()):
			pass
		else:
			blackboard.set_var("hit_the_floor", true)
			assert(blackboard.get_var("hit_the_floor")==true)
			print_debug(blackboard.get_var("hit_the_floor"))
			dispatch(&"success")
