extends CharacterBody2D


var speed = 270
var normal_speed = 300
const JUMP_VELOCITY = -900.0
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
func _ready() -> void:
	add_to_group("player")
func _physics_process(delta: float) -> void:
	if (velocity.x >1 || velocity.x <-1):
		sprite_2d.animation = "running"
	else:
		sprite_2d.animation = "default"
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta
	
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction = Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, 12)

	move_and_slide()
	var isLeft = velocity.x <0
	sprite_2d.flip_h = isLeft
func boost_speed(new_speed, duration):
	speed = new_speed
	await get_tree().create_timer(duration).timeout
	speed= normal_speed
