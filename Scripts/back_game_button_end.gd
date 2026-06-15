extends Button

@export_file("*.tscn") var path: String
@export var entry_point:String
func _ready():
	add_to_group("toggle_button")
func _on_pressed() -> void:
	Game.into_game(path,entry_point) # Replace with function body.
	Game.switch_music()
