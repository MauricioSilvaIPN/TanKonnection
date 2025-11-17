extends CanvasLayer

var scene : String

func transition(new_scene : String) -> void:
	scene = new_scene
	$Anim.play("Fade_out")
	
	
func change_scene() -> void:
	get_tree().change_scene(scene)
