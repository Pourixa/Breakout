extends CharacterBody2D

const normalSpeed= 350

var speed := normalSpeed
var impactSpeed := 50;
var size
var direction = Vector2(randf_range(0.4,0.8),randf_range(0.4,0.8))
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = Vector2(539 , 421)
func _draw() -> void:
	draw_circle(Vector2.ZERO,9.5,Color.WHITE)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var col = move_and_collide(direction * speed * delta)
	if col:
		direction = direction.bounce(col.get_normal()).normalized()
		if col.get_collider().get_class() == "StaticBody2D":
			speed = min(speed + impactSpeed, 1000.0)
		else:
			speed = normalSpeed;
