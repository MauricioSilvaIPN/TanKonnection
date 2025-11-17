extends KinematicBody2D
 
export var blue_bullet : PackedScene
export var speed := 750
export var energy_bar := 25

var pos := Vector2.ZERO
var player
var can_shoot = true

signal no_energy
signal total_energy

func _ready() -> void:
	player = self


func _process(delta) -> void:
	$EnergyBar.value = energy_bar
	if $Camera2D.current == false:
		yield(get_tree().create_timer(1.0), "timeout")
		energy_bar += 1
	if energy_bar >= 25:
		energy_bar = 25
		emit_signal("total_energy")


func _physics_process(delta) -> void:
	$EnergyBar.value = energy_bar
	
	if energy_bar > 0:
		set_process(false)
	
	if $Camera2D.current == true:
		movement()
		zero_energy()
		move_cannon()
		
		pos = move_and_slide(pos)
		
		if Input.is_action_pressed("MouseClick") and can_shoot:
			$ShootTimer.start()
			can_shoot = false
			create_bullet()
			
	else:
		if $Camera2D.current == false and energy_bar < 25:
			yield(get_tree().create_timer(1.0), "timeout")
			energy_bar += 1
		if energy_bar >= 25:
			energy_bar = 25

	
func movement() -> void:
	var direction_x = int(Input.is_action_pressed("ui_right")) - int(Input.is_action_pressed("ui_left"))
	var direction_y = int(Input.is_action_pressed("ui_down")) -int(Input.is_action_pressed("ui_up"))

	pos.x =  direction_x * speed
	pos.y = direction_y * speed
	
	if direction_x != 0:
		$Sprite.rotation_degrees = 90
		$Sprite.scale.x = direction_x
		
	if direction_y != 0:
		$Sprite.rotation_degrees = 0
		$Sprite.scale.y = direction_y


func zero_energy() -> void:
	if energy_bar <= 0:
		$Particles2D.emitting = true
		energy_bar = 0
		emit_signal("no_energy")


func move_cannon() -> void:
	$TankCannon.look_at(get_global_mouse_position())
	
	if Input.is_action_pressed("MouseClick"):
		$TankCannon.look_at(get_global_mouse_position())


func create_bullet() -> void:
	var bullet_direction : Vector2 = (player.get_global_mouse_position() - player.global_position).normalized()
	
	var new_bullet = blue_bullet.instance()
	if get_global_mouse_position().x > 0:
		new_bullet.set_direction(1)
	else:
		new_bullet.set_direction(-1)
	new_bullet.pos = bullet_direction
	new_bullet.global_position = $TankCannon/Position2D.global_position
	get_parent().add_child(new_bullet)


func _on_ShootTimer_timeout() -> void:
	can_shoot = true


func _on_Colisor_area_entered(area) -> void:
	if area:
		energy_bar -= 1
		$Camera2D.shake_camera(20)


func _on_BlueTank_no_energy() -> void:
	set_physics_process(false)
	set_process(true)


func _on_BlueTank_total_energy() -> void:
	set_physics_process(true)
	set_process(false)
