extends Node2D

export (Array, PackedScene) var mobs

var timer_end := 5.00

var blue_alive := true
var red_alive := true

signal Tanks_win
signal lose_game


func _ready() -> void:
	$HUD.show_instructions()
	$LocalArenaTheme.play()
	$BlueTank.set_physics_process(true)
	$RedTank.set_physics_process(true)
	$Timer.start()


func _physics_process(delta) -> void:
	if $RedTank/Camera2D.current == true:
		$WinGame.global_position = $RedTank.global_position
		$LostGame.global_position = $RedTank.global_position
		$LocalArenaTheme.global_position = $RedTank.global_position
	else:
		$WinGame.global_position = $BlueTank.global_position
		$LostGame.global_position = $BlueTank.global_position
		$LocalArenaTheme.global_position = $BlueTank.global_position
	
	if red_alive == false and blue_alive == false:
		emit_signal("lose_game")
	
	
	if Input.is_action_pressed("TankRed"):
		$RedTank/Camera2D.current = true
		$BlueTank/Camera2D.current = false
		
	elif Input.is_action_pressed("TankBlue"):
		$RedTank/Camera2D.current = false
		$BlueTank/Camera2D.current = true

	if timer_end <= 0.00:
		emit_signal("Tanks_win")
		timer_end = 0.00
		
	if timer_end <= 3.00:
		$SpawnTimer.wait_time = 3


func _on_SpawnTimer_timeout() -> void:
	var mob_types = randi() % 3
	
	var mob
	
	var mob_spawn = get_node("MobSpawn/MobSpawnLocation")
	mob_spawn.unit_offset = randf()
	
	if mob_types == 0:
		mob = mobs[0].instance() as KinematicBody2D
	if mob_types == 1:
		mob = mobs[1].instance() as KinematicBody2D
	if mob_types == 2:
		mob = mobs[2].instance() as KinematicBody2D

	mob.position = mob_spawn.position
	
	add_child(mob)


func _on_Timer_timeout() -> void:
	timer_end -= 0.01
	$HUD.update_timer(timer_end)


func _on_BigTank_Death_tank() -> void:
	$LocalArenaTheme.stop()
	$RedTank/Camera2D.shake_camera(25)
	$BlueTank/Camera2D.shake_camera(25)
	$LostGame.play()
	get_tree().call_group('ETanks', 'queue_free')
	$HUD.game_over()
	$BlueTank.set_physics_process(false)
	$RedTank.set_physics_process(false)
	$SpawnTimer.stop()
	$Timer.stop()
#	yield(get_tree().create_timer(0.5), "timeout")
#	Transition.transition("res://Scenes/Arenas/UI.tscn")


func _on_LocalArena_Tanks_win() -> void:
	$LocalArenaTheme.stop()
	$HUD.win_game()
	#$WinGame.play()
	get_tree().call_group('ETanks', 'queue_free')
#	yield(get_tree().create_timer(0.5), "timeout")
#	Transition.transition("res://Scenes/Arenas/Credits.tscn")


func _on_BlueTank_no_energy() -> void:
	blue_alive = false


func _on_RedTank_no_energy() -> void:
	red_alive = false


func _on_RedTank_total_energy() -> void:
	red_alive = true


func _on_BlueTank_total_energy() -> void:
	blue_alive = true


func _on_LocalArena_lose_game() -> void:
	$HUD.game_over()
