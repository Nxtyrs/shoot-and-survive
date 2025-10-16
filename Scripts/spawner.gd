extends Node2D
var enemy_scn = preload("res://Scenes/enemy.tscn")
@onready var personaje: CharacterBody2D = $"../Personaje"

	
func spawn():
	var enemy = enemy_scn.instantiate()
	add_child(enemy)
	enemy.personaje = personaje
	var vx = Vector2(1100, 0).rotated(randf_range(0, PI*2))
	enemy.global_position = personaje.global_position + vx
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	spawn()
