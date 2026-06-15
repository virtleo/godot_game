extends AnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
func play_fade_out():
	animation_player.play("fade_out")
