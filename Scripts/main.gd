extends Node2D
var paused = false
var save_path = "user://variable.save"


func _on_personaje_player_ded() -> void:
	if Scoreboard.score >= Scoreboard.highscore:
		Scoreboard.highscore = Scoreboard.score
		save()
		print("saved highscore")
	%GameOver.visible = true
	get_tree().paused = true
	

func pause():
	if paused:
		%PauseMenu.hide()
		get_tree().paused = false
	else:
		%PauseMenu.show()
		get_tree().paused = true
		
	paused = !paused
		
func _ready() -> void:
	print("loaded highscore")
	load_data()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_pause"):
		pause()
		print("pause")
	
func save():
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_string(str(Scoreboard.highscore))

func load_data():
	if FileAccess.file_exists(save_path): 
		var file = FileAccess.open(save_path, FileAccess.READ)
		Scoreboard.highscore = int(file.get_as_text())
	else:
		print("no data has been saved")
		Scoreboard.highscore = 0
