extends CharacterBody2D
var personaje: CharacterBody2D
@export var speed = 75
var health = 3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().physics_frame
	$CollisionShape2D.set_deferred("disabled",false)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position += global_position.direction_to(personaje.global_position) * speed * delta
	look_at(personaje.global_position)

func damage():
	health -= 1
	print("hit")
#	%AnimationPlayer.play("Hit")
	if health <= 0:
		Scoreboard.score += 100
		print("ded")
#		%AnimationPlayer.play("Ded")
#		_on_animation_player_animation_finished("Ded")
		queue_free()

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
