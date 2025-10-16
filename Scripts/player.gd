extends CharacterBody2D

@export var speed = 200
@export var friction = 0.01
@export var acceleration = 0.1
#@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var score_gui: Label = %ScoreGui
@onready var hurt: AudioStreamPlayer = %Hurt

signal player_ded

var max_health = 100
var health = 100

func get_input():
	var input = Vector2()
	if Input.is_action_pressed('right'):
		input.x += 1
	if Input.is_action_pressed('left'):
		input.x -= 1
	if Input.is_action_pressed('down'):
		input.y += 1
	if Input.is_action_pressed('up'):
		input.y -= 1
	return input
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	var direction = get_input()
	if direction.length() > 0:
		velocity = velocity.lerp(direction.normalized() * speed, acceleration)
	else:
		velocity = velocity.lerp(Vector2.ZERO, friction)
	move_and_slide()
	
func _process(delta: float) -> void:
	const damage = 500
	var overlapping_enemies = %DamageBox.get_overlapping_bodies()
	if overlapping_enemies.size() > 0:
		%Hurt.play()
		health -= damage * overlapping_enemies.size() * delta
		%Health.value = health
#		%TEST1.set_text(str(health))
		%AnimationPlayer.play("Hit")
		
		if health <= 0:
			print("ded")
			player_ded.emit()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	health = max_health


func _on_timer_timeout() -> void:
#	print(health)
	pass
	
