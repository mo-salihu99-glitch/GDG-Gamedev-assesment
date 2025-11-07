extends Node2D

@export var enemy_scene: PackedScene
@export var spawn_interval = 0.28
var timer = 0.0

func _process(delta):
	timer += delta
	if timer >= spawn_interval:
		timer = 0
		spawn_enemy()

func spawn_enemy():
	var enemy = enemy_scene.instantiate()
	var screen_width = get_viewport_rect().size.x
	enemy.position = Vector2(randf() * screen_width, -50)
	get_parent().add_child(enemy)
