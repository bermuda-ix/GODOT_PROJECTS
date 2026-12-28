class_name VisionHandler
extends Node

@export var actor : Node2D
@export var sm : LimboHSM
@export var csm : LimboHSM = null
@export var always_on : bool = false
@export var active : bool = true
@export var combat_state_active : bool = true
@export var vision_range : int = 200
@export var player_tracking : ShapeCast2D = null
@export var world_detector : RayCast2D = null
@export var bt_active : bool = true
@export var stay_on : bool = false
@export var nav_agent : NavigationAgent2D = null
@export var turret : Turret
@export var delayed_attack := false

@onready var player : PlayerEntity
@onready var player_detect : Area2D
@onready var player_colliding := false

@onready var player_found : bool = false
@onready var player_right : bool = false

@export var ground_enemy := true
@export var face_player := true

signal player_sighted
func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	player_detect = get_tree().get_first_node_in_group("player_detect")
	player_tracking.target_position = Vector2(-vision_range, 0)
	if world_detector!= null:
		world_detector.target_position = world_detector.to_local(player.global_position)
	

func _process(delta: float) -> void:
	if face_player:
		turret_face_player()
	if not path_valid() and nav_agent!=null:
		sm.dispatch(&"return_to_idle")
	if world_detector!= null:
		world_detector.target_position = world_detector.to_local(player.global_position)
	handle_vision()
	get_player_relative_loc()
 
func get_player_relative_loc():
	if player.global_position.x>actor.global_position.x:
		player_right=true
	else:
		player_right=false
	if "player_right" in actor:
		if player.global_position.x>actor.global_position.x:
			actor.player_right=true
		else:
			actor.player_right=false
	else:
		pass
			

func handle_vision():
	if not active:
		return
	player_colliding=player_tracking.is_colliding()
	
	if always_on:
		player_found=true
		return
		#sm.dispatch(&"start_chase")
	if not path_valid() and nav_agent!=null:
		
		player_found=false
		sm.dispatch(&"return_to_idle")
		
		return
	if world_detector!=null:
		if world_detector.is_colliding():
			sm.dispatch(&"return_to_idle")
			return
		else:
			#actor.player_colliding=player_tracking.is_colliding()
			if player_tracking.is_colliding():
				if nav_agent!= null:
					assert(path_valid())
				var collision_result = player_tracking.get_collider(0)
				if collision_result != player and collision_result != player_detect:
					print_debug(collision_result)
					#set_state(current_state, States.GUARD)
					sm.dispatch(&"return_to_idle")
					return
				else:
					if sm.get_active_state()==actor.death:
						return
					else:
						#actor.set_state(actor.current_state, actor.States.ATTACK)
						if delayed_attack:
							pass
						else:
							sm.dispatch(&"attack_mode")
						
						#chase_timer.start(1)
						if player_found==false:
							player_sighted.emit()
						player_found = true
					
			
	else:
	
		#actor.set_state(actor.current_state, actor.States.IDLE)
		if (stay_on and (path_valid() or actor.is_in_group("turret_top")))\
		 and sm.get_active_state()!= actor.attack:
			sm.dispatch(&"start_chase")
		else:
			sm.dispatch(&"return_to_idle")
			player_found = false
		

		
	
	if combat_state_active:
		if csm.get_active_state()==actor.ranged_mode and player_found:
			#actor.set_state(actor.current_state, actor.States.ATTACK)
			if not actor.is_on_screen:
				sm.dispatch(&"start_chase")
		elif csm.get_active_state()==actor.melee_mode and player_found:
			if bt_active:
				if actor.bt_player.blackboard.get_var("within_range"):
					#actor.set_state(actor.current_state, actor.States.ATTACK)
					if actor.state_machine.get_active_state()==actor.clashed:
						return
					sm.dispatch(&"start_attack")
				else:
					#actor.set_state(actor.current_state, actor.States.CHASE)
					if actor.attacking==false:
						sm.dispatch(&"start_chase")
					else:
						return
			else:
				pass
	#player_found = true

func turret_face_player() -> void:
	if turret == null:
		return
	if actor.player_right:
		if turret.position.x<0:
			turret.position.x*=-1
	else:
		if turret.position.x>0:
			turret.position.x*=-1


	
	
func path_valid() -> bool:
	if nav_agent==null:
		return false
	return nav_agent.is_target_reachable()

func check_player_right() -> void:
	if player.global_position.x>actor.global_position.x:
		player_right=true
	else:
		player_right=false
