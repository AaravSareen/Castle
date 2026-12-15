extends CharacterBody2D
@export var target: Node2D
@onready var navigation_agent: NavigationAgent2D = $NavigationAgent2D
@export var target_to_chase: CharacterBody2D
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

var JUMP_VELOCITY = -900.0
var normal_SPEED = 255
var SPEED = normal_SPEED
var caught := false
var catch_distance = 45

func _ready() -> void:
	set_physics_process(false)
	call_deferred("wait_for_physics")
	
func wait_for_physics():
	await get_tree().physics_frame
	await get_tree().create_timer(1).timeout
	set_physics_process(true)
func _physics_process(delta: float) -> void:
	if target_to_chase == null:
		return
	if not is_on_floor():
		velocity.y += gravity*delta
	var dir_x = sign(target_to_chase.global_position.x - global_position.x)
	velocity.x = dir_x *SPEED
	
	
	if is_on_floor() and is_on_wall():
		velocity.y = JUMP_VELOCITY
	move_and_slide()
	if not caught and global_position.distance_to(target_to_chase.global_position) < catch_distance:
		caught =true
		Global.result = "Caught!"
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	
func boost_speed(new_SPEED, duration):
	SPEED = new_SPEED
	await get_tree().create_timer(duration).timeout
	SPEED= normal_SPEED
