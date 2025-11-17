extends Control


func _ready() -> void:
	$BackButton.grab_focus()
	

func _on_BackButton_pressed() -> void:
	$ButtonPressedFX.play()
	Transition.transition("res://Scenes/Arenas/UI.tscn")
