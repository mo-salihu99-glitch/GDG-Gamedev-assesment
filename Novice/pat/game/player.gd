extends CharacterBody2D

@export var speed = 300

@warning_ignore("unused_parameter")
func _physics_process(delta):
	var direction = Vector2.ZERO

	if Input.is_action_pressed("ui_left"):
		direction.x -= 1
	if Input.is_action_pressed("ui_right"):
		direction.x += 1

	velocity = direction.normalized() * speed
	move_and_slide()

	# Keep player on screen
	var screen_size = get_viewport_rect().size
	position.x = clamp(position.x, 0, screen_size.x)


func _on_enemy_area_entered(area: Area2D) -> void:
	if	area.name	==	"Player":
		get_tree().reload_current_scene()
