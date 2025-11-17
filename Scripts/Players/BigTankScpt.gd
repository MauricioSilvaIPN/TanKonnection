extends StaticBody2D

export var life := 100

signal Death_tank

func _physics_process(delta) -> void:
	death()
	$ProgressBar.value = life
	
	
func death() -> void:
	if life <= 0:
		$DeathTankFX.play()
		emit_signal("Death_tank")
		$Particles2D.emitting = true
		$DeathTimer.start()
		set_physics_process(false)


func _on_Colisor_area_entered(area) -> void:
	if area:
		life -= 1


func _on_DeathTimer_timeout() -> void:
	hide()
