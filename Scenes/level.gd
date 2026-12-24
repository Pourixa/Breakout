extends Node2D

var brickScene: PackedScene = load("res://Scenes/brick.tscn")
var ballScene: PackedScene = load("res://Scenes/ball.tscn")
var gameOverScene:PackedScene= load("res://Scenes/gameOver.tscn")
var COLORS := [Color.RED, Color.AQUA, Color.ORANGE, Color.GREEN, Color.YELLOW, Color.DARK_VIOLET]
const cols = 18
const startPos = Vector2(32, 132)
const height = 26
const width = 64
var size: Vector2
var ball: Node2D
signal ballOut
func _ready() -> void:
	size = get_viewport_rect().size
	for j in COLORS.size():
		for i in cols:
			var brick = brickScene.instantiate()
			brick.color = COLORS[j]
			brick.position = startPos + Vector2(i * width, j * height)
			$Bricks.add_child(brick)
	spawnBall()

func spawnBall() -> void:
	ball = ballScene.instantiate()
	ball.position = Vector2(size.x / 2, size.y - 150)  # change to your start point
	ball.brickHit.connect($UICanvas/UI._on_ball_brickHit)
	add_child(ball)

func _physics_process(_delta: float) -> void:
	if ball == null or ball.position.y <= size.y:
		return

	ball.queue_free()
	ball = null  # so this only happens once
	Globals.HP -= 1
	ballOut.emit()
	if Globals.HP > 0:
		spawnBall()
	elif Globals.HP <=0:
		var lost = gameOverScene.instantiate()
		lost.connect("restart",get_tree().reload_current_scene)
		lost.restart.connect($UICanvas/UI._on_restart)
		$UICanvas/UI.add_child(lost)
		if Globals.score > Globals.topScore:
			Globals.topScore = Globals.score
