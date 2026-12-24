extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$MarginContainer/HBoxContainer/Label.text = "SCORE: " +str(Globals.score);
	$MarginContainer/HBoxContainer/Label2.text ="LIVES LEFT: " +str(Globals.HP);
	$MarginContainer/HBoxContainer/Label3.text ="HIGHEST SCORE: " +str(Globals.topScore);
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_level_ball_out() -> void:
	$MarginContainer/HBoxContainer/Label2.text ="LIVES LEFT: " +str(Globals.HP);

func _on_ball_brickHit() -> void:
		$MarginContainer/HBoxContainer/Label.text = "SCORE: " +str(Globals.score);
func _on_restart() -> void:
	$MarginContainer/HBoxContainer/Label.text = "SCORE: " +str(Globals.score);
	$MarginContainer/HBoxContainer/Label2.text ="LIVES LEFT: " +str(Globals.HP);
	$MarginContainer/HBoxContainer/Label3.text ="HIGHEST SCORE: " +str(Globals.topScore);
