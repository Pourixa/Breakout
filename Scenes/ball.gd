extends CharacterBody2D

const normalSpeed= 400

var speed := 0
var impactSpeed := 50;
var size
var direction = Vector2(randf_range(0.4,0.8),randf_range(0.4,0.8))
signal brickHit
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
		var body := col.get_collider()
		if body.is_in_group("bricks"):
			speed = min(speed + impactSpeed, 1000.0)
			body.queue_free()
			Globals.score+=1;
			brickHit.emit()
		elif body.get_class() == "CharacterBody2D":
			speed = normalSpeed;


func _on_spawn_timer_timeout() -> void:
	speed = normalSpeed;
