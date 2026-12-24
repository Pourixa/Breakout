extends Node2D

var brickScene:PackedScene = load("res://Scenes/brick.tscn")
var COLORS := [Color.RED,Color.AQUA, Color.ORANGE, Color.GREEN, Color.YELLOW , Color.DARK_VIOLET]
const cols = 18;
const startPos = Vector2(32,132)
const height = 26;
const width=64;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for j in COLORS.size():
		print(j)
		for i in cols:
			var brick = brickScene.instantiate();
			brick.color = COLORS[j]
			brick.position = startPos + Vector2(i*width,j*height)
			$Bricks.add_child(brick)
			


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
