extends CharacterBody2D

const speed = 500;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	velocity = Vector2(speed * Input.get_axis("Left","Right"),0)
	move_and_slide()
