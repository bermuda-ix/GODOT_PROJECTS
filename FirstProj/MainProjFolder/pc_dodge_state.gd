extends LimboState

@export var anim_player : AnimationPlayer
@export var pc : PlayerEntity
@export var hurt_box : HurtBox
#@export var hurtbox : CollisionShape2D
@export var stagger : Stagger
@export var stagger_recover_timer : Timer
@export var state_machine : LimboHSM
@export var dodge_buffer : Timer
@onready var dodge_chain : int = clampi(1, 1, 3)
var dodge_dist : float = 0.0
var counter_dist : float = 0.0
var dodge_speed : float = 1.0

@export  var dodge_velocity := Vector2(100.0, 0)
@export var dodge_pos_start := 0.0
@export var dodge_distance := 100.0
@export var dodge_min_dist := 25.0

func _enter() -> void:
	stagger_recover_timer.paused=true
	if not Input.is_action_pressed("special_attack"):
		pc.dodge_anim="dodge_roll"
		dodge_velocity=Vector2(400,0)
		if pc.input_axis==0:
			dodge_distance=40
		else:
			dodge_distance=150
		
	anim_player.play(pc.dodge_anim)
	pc.set_collision_mask_value(15, false)
	#pc.set_collision_layer_value(2, false)
	pc.counter_box_collision.set_deferred("disabled", false)
	hurt_box.active=false
	var _cur_stagger = stagger.stagger
	stagger.stagger-=1

	if pc.input_axis==0:
		pc.velocity.x=dodge_velocity.x*pc.face_dir
	else:
		pc.velocity.x=dodge_velocity.x*pc.input_axis
	dodge_pos_start=pc.global_position.x
	#dodge_buffer.start(0.1)
	
	

func _update(delta: float) -> void:
	#pc.global_position.x=lerpf(pc.global_position.x, dodge_dist, dodge_speed*delta)
	if abs(pc.global_position.x-dodge_pos_start)>dodge_distance or (pc.is_on_wall()):
		pc.state_machine.dispatch(&"return_to_idle")


func _exit() -> void:
	pc.velocity.x=0
	
	pc.set_collision_mask_value(15, true)
	hurt_box.active=true
	dodge_buffer.start(0.5)
	stagger_recover_timer.paused=false
	stagger_recover_timer.start()
	
func dodge_blend():
	var _current_dodge=anim_player.current_animation
	anim_player.play_section_with_markers(_current_dodge, "end")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name==(pc.dodge_anim_run+"_"+str(dodge_chain)):
		pc.state_machine.dispatch(&"return_to_idle")
		pc.set_collision_mask_value(15, true)
		#pc.set_collision_layer_value(2, true)


func _on_dodge_buffer_timeout() -> void:
	if pc.state_machine.get_active_state()==pc.dodge_state:
		return
	else:
		dodge_chain=1
	pc.counter_box_collision.call_deferred("set_disabled", true)
