extends CharacterBody2D


@onready var player : PlayerEntity = null
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

###Healh and hitbox
@onready var health: Health = $Health
@onready var stagger: Stagger = $Stagger
@onready var hurt_box: HurtBox = $HurtBox

###Movement
@onready var navigation_agent_2d: NavigationAgent2D = $NavigationAgent2D
@onready var flying_movement_handler: FlyingMovementHandler = $FlyingMovementHandler
@onready var nav_timer: Timer = $NavTimer
@onready var current_speed : float = 0.0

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


###DEBUG
@onready var debug_text: Label = $DEBUG_TEXT

func _ready() -> void:
	_init_state_machine()

func _init_state_machine():
	state_machine.initial_state=chasing
	state_machine.initialize(self)
	state_machine.set_active(true)
	
	state_machine.add_transition(idle, chasing, &"begin_chase")
	
func _physics_process(delta: float) -> void:
	velocity=current_speed*flying_movement_handler.dir
	print_debug(current_speed)
	move_and_slide()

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
	if old_name=="shoot_and_move":
		pass
	if new_name=="shoot_and_move":
		pass
