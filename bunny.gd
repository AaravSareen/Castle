extends CharacterBody2D
@export var target: Node2D
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var SPEED = 260.0
var JUMP_VELOCITY = -900.0
@onready var player = get_parent().get_parent().get_node("Player")
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
	if target:
		var dx = target.global_position.x - global_position.x	
		if abs(dx) >3 :
			velocity.x = sign(dx) * SPEED
		else:
			velocity.x = 0
		if is_on_floor() and is_on_wall():
			velocity.y = JUMP_VELOCITY
	move_and_slide()
