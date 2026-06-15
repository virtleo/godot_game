extends Control
@onready var v_box_container: VBoxContainer = $VBoxContainer
@onready var start: Button = $VBoxContainer/start


func  _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	start.grab_focus()
	for button:Button in v_box_container.get_children():
		button.mouse_entered.connect(button.grab_focus)



func _on_start_pressed() -> void:
	Game.new_game() # Replace with function body.


func _on_load_pressed() -> void:
	print("还没开发") # Replace with function body.


func _on_exit_pressed() -> void:
	get_tree().quit() # Replace with function body.
