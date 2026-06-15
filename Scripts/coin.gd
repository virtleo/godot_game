extends Area2D


# Called when the node enters the scene tree for the first time.
@onready var animation_player: AnimationPlayer = $AnimationPlayer





func _on_body_entered(_body: Node2D) -> void:
	animation_player.play("pick_up")
