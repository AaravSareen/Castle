extends Area2D
func _ready() -> void:
	print("Strawberry ready, mask = ", collision_mask)
	if not body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	print("Touched by", body.name)
	if (body.name =="Bunny"):
	
		body.boost_speed(450,2)
		queue_free()
