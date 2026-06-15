extends Button
@export_file("*.tscn") var path: String
func _on_pressed() -> void:
	Game.into_plane(path)
	if Game.is_music_played_2:
		Game.switch_music_2()
		Game.is_music_played_2=false 
		print("guandiao")
