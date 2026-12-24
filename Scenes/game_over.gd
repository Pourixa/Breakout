extends Control

signal restart;
# Called when the node enters the scene tree for the first time.
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("restart"):
		queue_free()
		Globals.score =0;
		Globals.HP = 3;
		restart.emit()
		
