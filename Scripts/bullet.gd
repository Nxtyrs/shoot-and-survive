extends Area2D
@export var speed = 1000
@export var max_range = 2000
var distance_travelled = 0
var direction = Vector2.RIGHT.rotated(rotation)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	rotation = direction.angle()
	position += direction * speed * delta
	
	distance_travelled += speed * delta
	if distance_travelled > max_range:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	queue_free()
	if body.has_method("damage"):
		body.damage()
