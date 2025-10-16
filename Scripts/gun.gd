extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var enemies_in_range = get_overlapping_bodies() # array
	if enemies_in_range.size() > 0:
		var target_enemy = enemies_in_range.front() # returns the first element of the array
		look_at(target_enemy.global_position)
#	else:
#		look_at(Vector2.RIGHT)

func shoot():
	const bullet = preload("res://Scenes/bullet.tscn")
	var new_bullet = bullet.instantiate()
	new_bullet.global_position = %shoot.global_position
	new_bullet.direction = Vector2.RIGHT.rotated(rotation)
	%shoot.add_child(new_bullet)
	

func _on_timer_timeout() -> void:
	shoot()
	Scoreboard.score += 10
