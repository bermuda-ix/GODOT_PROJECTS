class_name InputBufferHandler extends Node

enum input_button {FORWARD, BACK, UP, DOWN, JUMP, ATTACK, DODGE, SHOOT}

const INPUTS: Array[StringName] = [
	&"jump",
	&"up",
	&"down",
	&"walk_left",
	&"walk_right",
	&"attack",
	&"special_attack"
	]

@onready var player : PlayerEntity = get_tree().get_first_node_in_group("player")

@export var input_action: StringName = &"jump"
@export var buffer_time: float =0.10

@onready var buffered_inputs : Array[String]
@onready var buffered_input : String = ""
@export var buffer_ready : bool = false
@export var light_attack_buffer_ready : bool = false
@export var special_attack_buffer_ready: bool = false
@onready var jump_buffered : bool = false
@export var floor_detector : RayCast2D = null
@export var input_timer : Timer

@export var animation_player : AnimationPlayer = null
@onready var current_state


#func _ready() -> void:
#	player = get_tree().get_first_node_in_group("player")

#func _physics_process(delta: float) -> void:
#	bufferInput(Input.action_press())

func bufferInput(_input_event : String)->void:
	match _input_event:
		"jump":
			buffered_inputs.push_front(_input_event)
			input_timer.start(0.01)
			print_debug(_input_event)
	buffered_input=_input_event
	

func _unhandled_input(event: InputEvent) -> void:
	
	if buffered_input!="":
		return
	if buffer_ready:
		if event.is_action_pressed("jump") and floor_detector.is_colliding():
			buffered_inputs.push_back("jump")
			buffered_input="jump"
			jump_buffered=true
	elif light_attack_buffer_ready:
		if event.is_action_pressed("attack"):
			buffered_input="light_attack"
			buffered_inputs.push_back("attack")
	elif special_attack_buffer_ready:
		if event.is_action_pressed("special_attack"):
			buffered_input="special_attack"
			input_timer.start(0.2)
	if event.is_action_pressed("special_attack"):
		pass


func _on_input_timer_timeout() -> void:
	#var buffered_input = buffered_inputs.pop_back()
	match buffered_input:
		"jump":
			if player.is_on_floor():
				jump_buffered=true
			else:
				print_debug("no")
		"special_attack":
			player.shotgun_combo()
			input_consumed()
		"light_attack":
			input_consumed()
	
	
func input_consumed() -> void:
	buffered_input=""
	buffer_ready=false
	light_attack_buffer_ready=false
	special_attack_buffer_ready=false
	jump_buffered=false
