extends Area2D

@export var fall_speed = 200

func _ready():
	# Connect the signal to detect when the enemy touches another body
	connect("body_entered", Callable(self, "_on_body_entered"))

func _physics_process(delta):
	# Make the enemy fall down
	position.y += fall_speed * delta

	# Delete enemy when it goes off-screen
	if position.y > get_viewport_rect().size.y + 50:
		queue_free()

func _on_body_entered(body):
	# When enemy touches something
	print("Enemy touched:", body.name)
	
	# If the body it touched is the player, restart the game
	if body.name == "Player":
		print("Player hit! Restarting game...")
		get_tree().reload_current_scene()
