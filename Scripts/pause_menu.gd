extends MarginContainer
@onready var main: Node2D = $".."



func _ready() -> void:
	pass # Replace with function body.



func _process(delta: float) -> void:
	pass


func _on_resume_pressed() -> void:
	main.pause()


func _on_configure_pressed() -> void:
	%Resume.hide()
	%Configure.hide()
	%Quit.hide()
	%Settings.show()


func _on_quit_pressed() -> void:
	get_tree().quit()
