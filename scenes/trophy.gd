extends Area2D




func _on_body_entered(body: Node2D) -> void:
	if (body.name=="Player") and Global.result == "":
		Global.result = "You Win"
		get_tree().call_deferred("change_scene_to_file", "res://scenes/main_menu.tscn")
