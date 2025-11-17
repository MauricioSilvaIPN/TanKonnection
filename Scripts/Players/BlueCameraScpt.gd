extends Camera2D

onready var tween = $Tween as Tween
onready var timer = $Timer as Timer

var shake_amount := 0
var initial_offset := 0
var default_offset := 5

func _ready() -> void:
	set_physics_process(false)
	
func _physics_process(delta) -> void:
	offset = Vector2(rand_range(-shake_amount, shake_amount), rand_range(shake_amount, -shake_amount))
	
	
func shake_camera(new_shake, shake_time = 0.4, shake_limit = 100) -> void:
	set_physics_process(true)
	
	shake_amount += new_shake
	
	if shake_amount > shake_limit:
		shake_amount = shake_limit
	
	timer.wait_time = shake_time
	timer.start()


func _on_Timer_timeout() -> void:
	set_physics_process(false)
	shake_amount = 0
	tween.interpolate_property(self, 'offset', initial_offset, default_offset, 0.1, Tween.TRANS_QUAD, Tween.EASE_IN_OUT)
	tween.start()


