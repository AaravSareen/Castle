extends Node
@onready var result_label: Label = $ResultLabel

func _on_level_1_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level1.tscn")
func _ready() -> void:
	result_label.text = Global.result
	Global.result = ""
