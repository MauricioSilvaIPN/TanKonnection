extends Control

func _ready() -> void:
	$VBoxContainer/PlayBtn.grab_focus()


func _on_PlayBtn_pressed() -> void:
	$ButtonPressedFX.play()
	Transition.transition("res://Scenes/Arenas/LocalArena.tscn")


func _on_CreditsBtn_pressed() -> void:
	$ButtonPressedFX.play()
	Transition.transition("res://Scenes/Arenas/Credits.tscn")
