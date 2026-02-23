extends Node
class_name InputController

signal on_harvest_input

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("harvest"):
		on_harvest_input.emit()
