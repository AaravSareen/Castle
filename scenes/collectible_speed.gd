extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if (body.name =="Player"):
		queue_free()
		body.boost_speed(350,5)
