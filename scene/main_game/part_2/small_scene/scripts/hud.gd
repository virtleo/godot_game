extends CanvasLayer

signal start_game
func show_message(text):
	$message.text=text
	$message.show()
	$messagetimer.start()
func show_game_over():
	show_message("Game Over")
	await $messagetimer.timeout
	$message.text="Dodge the Creeps!"
	$message.show()
	await get_tree().create_timer(1.0).timeout
	$startbutton.show()
func update_score(score):
	$scorelabel.text = str(score)
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_messagetimer_timeout() -> void:
	$message.hide()


func _on_startbutton_pressed() -> void:
	$startbutton.hide()
	start_game.emit() # Replace with function body.
