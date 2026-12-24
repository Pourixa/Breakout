extends Node2D
class_name Brick
@export var color:= Color.BLUE

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$ColorRect.color = color


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
