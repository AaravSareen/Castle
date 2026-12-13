extends CharacterBody2D
@export var target: Node2D
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

var JUMP_VELOCITY = -900.0
var normal_SPEED = 260
var SPEED = normal_SPEED
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
	if target:
		var dx = target.global_position.x - global_position.x	
		if abs(dx) >0.1 :
			velocity.x = sign(dx) * SPEED
		else:
			velocity.x = 0
		if is_on_floor() and is_on_wall():
			velocity.y = JUMP_VELOCITY
	move_and_slide()
func boost_speed(new_SPEED, duration):
	SPEED = new_SPEED
	await get_tree().create_timer(duration).timeout
	SPEED= normal_SPEED
