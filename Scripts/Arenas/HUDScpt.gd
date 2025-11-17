extends CanvasLayer


func _ready() -> void:
	$GameOverLabel.visible = false
	$YouWinLabel.visible = false


func update_timer(timer) -> void:
	$TimeLabel.text = String(timer)


func game_over() -> void:
	$GameOverLabel.visible = true
	$Anim.play("GameOver")
	
	
func win_game() -> void:
	$YouWinLabel.visible = true
	$Anim.play("YouWin")
	
	
func show_instructions() -> void:
	$InstructionsLabel.visible = true
	yield(get_tree().create_timer(1.5), "timeout")
	$InstructionsLabel.text = 'To move use arrow keys or WASD'
	yield(get_tree().create_timer(3.5), "timeout")
	$InstructionsLabel.text = 'To shoot click in the mouse\nleft button'
	yield(get_tree().create_timer(3.5), "timeout")
	$InstructionsLabel.text = 'Protect the big tank until times left'
	yield(get_tree().create_timer(2.0), "timeout")
	$InstructionsLabel.text = "He's the key to the victory\n and connection with your tank friend"
	yield(get_tree().create_timer(3.5), "timeout")
	$InstructionsLabel.text = "You can't be destroyed, but take care\nwith your stamina"
	yield(get_tree().create_timer(3.5), "timeout")
	$InstructionsLabel.text = 'To change tank just press 1 or 2'
	yield(get_tree().create_timer(3.5), "timeout")
	$InstructionsLabel.text = 'Good luck tiny warrior'
	yield(get_tree().create_timer(3.5), "timeout")
	$InstructionsLabel.visible = false
	
	
func scene_ui() -> void:
	Transition.transition("res://Scenes/Arenas/UI.tscn")


func scene_credits() -> void:
	Transition.transition("res://Scenes/Arenas/Credits.tscn")
