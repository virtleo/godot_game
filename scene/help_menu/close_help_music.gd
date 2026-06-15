extends StaticBody2D
func _ready() -> void:
	if Game.is_music_played_2:
		Game.switch_music_2()
		Game.is_music_played_2=false
