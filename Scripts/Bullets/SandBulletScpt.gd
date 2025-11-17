extends Area2D

export var speed := 450

var pos := Vector2.ZERO
var direct := 1

onready var big_tank : StaticBody2D = null

func _ready() -> void:
	big_tank = get_parent().get_node("BigTank")
	$Shoot.play()
	look_at(big_tank.global_position)


func _physics_process(delta) -> void:
	translate(pos * speed * delta)
	
	
func set_direction(value : int) -> void:
	direct = value
	if direct == 1:
		$Sprite.scale.x = 1
	else:
		$Sprite.scale.x = -1


func _on_VisibilityNotifier2D_screen_exited() -> void:
	queue_free()


func _on_SandBullet_body_entered(body) -> void:
	if body:
		$Explosion.play()
		$Particles2D.emitting = true
		set_physics_process(false)
		yield(get_tree().create_timer(0.5), "timeout")
		queue_free()
