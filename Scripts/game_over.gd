extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_personaje_player_ded() -> void:
	%ScoreDeath.set_text(str("Your score was", Scoreboard.score))
	%Highscore.set_text(str("Your highscore was", Scoreboard.highscore))
