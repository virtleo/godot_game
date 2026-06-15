extends Button
@export_file("*.tscn") var path: String
func _ready():
	add_to_group("toggle_button")
func _on_pressed() -> void:
	Game.into_plane(path) 
	
	
