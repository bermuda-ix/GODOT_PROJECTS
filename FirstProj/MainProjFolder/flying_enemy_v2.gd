extends CharacterBody2D

@onready var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var player : PlayerEntity = null
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var fx_sprite: AnimatedSprite2D = $AnimatedSprite2D/FXSprite
@onready var fx_player: AnimationPlayer = $AnimationPlayer/FXPlayer


###Healh and hitbox
@onready var health: Health = $Health
@onready var stagger: Stagger = $Stagger
@onready var hurt_box: HurtBox = $HurtBox

###Movement
@onready var navigation_agent_2d: NavigationAgent2D = $NavigationAgent2D
@onready var flying_movement_handler: FlyingMovementHandler = $FlyingMovementHandler
@onready var nav_timer: Timer = $NavTimer
@onready var current_speed : float = 0.0
@onready var knocked_back : bool = false
@onready var knockback : Vector2 = Vector2.ZERO 


###Vision
@onready var player_tracker_pivot: Node2D = $PlayerTrackerPivot
@onready var world_tracker: RayCast2D = $PlayerTrackerPivot/WorldTracker
@onready var player_tracking: ShapeCast2D = $PlayerTrackerPivot/PlayerTracking
@onready var vision_handler: VisionHandler = $VisionHandler
@onready var visible_on_screen_notifier_2d: VisibleOnScreenNotifier2D = $VisibleOnScreenNotifier2D
@onready var player_found : bool = true
@onready var player_behind : bool = false
@onready var player_right : bool = false
@onready var player_state : LimboState = null

###State Machine
@onready var state_machine: LimboHSM = $LimboHSM
@onready var idle: Idle = $LimboHSM/Idle
@onready var chasing: Chasing = $LimboHSM/Chasing
@onready var shooting_bt: ShootingBT = $LimboHSM/ShootingBT
@onready var dying_state: DyingState = $LimboHSM/DyingState
@onready var death: Death = $LimboHSM/Death

#Attacking
@onready var ammo_pool_handler: AmmoPoolHandler = $AmmoPoolHandler

###Death
@onready var death_handler: DeathHandler = $DeathHandler
@export var death_knockback := 400.0
@export var death_launch := -30

###DEBUG
@onready var debug_text: Label = $DEBUG_TEXT

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	_init_state_machine()

func _init_state_machine():
	state_machine.initial_state=chasing
	state_machine.initialize(self)
	state_machine.set_active(true)
	
	state_machine.add_transition(idle, chasing, &"begin_chase")
	state_machine.add_transition(idle, dying_state, &"die")
	state_machine.add_transition(chasing, dying_state, &"die")
	state_machine.add_transition(shooting_bt, dying_state, &"die")
	state_machine.add_transition(dying_state, death, dying_state.success_event)
	
func _physics_process(delta: float) -> void:

	#print_debug(current_speed)
	move_and_slide()
	if state_machine.get_active_state()==death or \
	state_machine.get_active_state()==dying_state:
		motion_mode=CharacterBody2D.MOTION_MODE_GROUNDED
		#velocity.y += gravity * delta
		print_debug(velocity.y)
		move_and_slide()
		#if is_on_floor():
			#dying_state.blackboard.set_var("hit_the_floot", true)
		#else:
			#dying_state.blackboard.set_var("hit_the_floot", false)
		#if state_machine.get_active_state()==death:
			#velocity.x=lerpf(velocity.x, 0, 0.4*delta)
	else:
		velocity=current_speed*flying_movement_handler.dir


func _process(delta: float) -> void:
	debug_text.text=str(ammo_pool_handler.ammo_pool)
	
	

func _on_vision_handler_player_sighted() -> void:
	if visible_on_screen_notifier_2d.is_on_screen():
		pass
		#chasing.run_anim=="shoot_and_move"
		#animation_player.play("shoot_and_move")


func _on_visible_on_screen_notifier_2d_screen_entered() -> void:
	pass
	#chasing.run_anim=="shoot_and_move"
	#animation_player.play("shoot_and_move")


func _on_animation_player_animation_changed(old_name: StringName, new_name: StringName) -> void:
	pass

func _on_dying_state_entered() -> void:
	set_collision_mask_value(7, true)


func _on_health_health_depleted() -> void:
	death_handler.death()


func _on_shoot_attack_manager_reloading_done() -> void:
	if state_machine.get_active_state()==chasing:
		animation_player.play("shoot_and_move")


func _on_animation_player_animation_started(anim_name: StringName) -> void:
	if anim_name=="death":
		fx_sprite.visible=true
		fx_player.play("smoke")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name=="death":
		fx_sprite.visible=false
		fx_player.stop()
