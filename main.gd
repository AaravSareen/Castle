extends Node
var score = 0
var rabbit_scene = preload("res://rabbit.tscn")

func _on_timer_timeout() -> void:
	var rabbit = rabbit_scene.instantiate()
	rabbit.position = Vector2(randf_range(50,1100), -50)
	add_child(rabbit)

func update_score():
	score +=1
	$Score.text = "Score: " +str(score)
