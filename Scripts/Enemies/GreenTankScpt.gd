extends KinematicBody2D

export var life := 3
export var speed := 450
export var green_bullet : PackedScene

var pos := Vector2.ZERO
var can_shoot := true

onready var big_tank : StaticBody2D = null

func _ready() -> void:
	big_tank = get_parent().get_node("BigTank")


func _physics_process(delta) -> void:
	movement()
	death()
	
	look_at(big_tank.global_position)
	
	pos = move_and_slide(pos)
	
	if $RayCast2D.is_colliding():
		speed = 0 
		shoot()
	else:
		speed = 450
	
	
func movement() -> void:
	if big_tank != null:
		pos = global_position.direction_to(big_tank.global_position) * speed


func death() -> void:
	if life <= 0:
		$DeathTankFX.play()
		$Particles2D.emitting = true
		$DeathTimer.start()
		set_physics_process(false)


func shoot() -> void:
	var bullet_direction : Vector2 = (big_tank.global_position - global_position).normalized()
	
	if can_shoot == true:
		var new_bullet = green_bullet.instance()
		if big_tank.global_position.x > 0:
			new_bullet.set_direction(1)
		else:
			new_bullet.set_direction(-1)
		new_bullet.pos = bullet_direction
		new_bullet.global_position = $Position2D.global_position
		get_parent().add_child(new_bullet)
		can_shoot = false
		$ShootTimer.start()


func _on_Colisor_area_entered(area) -> void:
	if area:
		life -= 1


func _on_DeathTimer_timeout() -> void:
	queue_free()


func _on_ShootTimer_timeout() -> void:
	can_shoot = true
