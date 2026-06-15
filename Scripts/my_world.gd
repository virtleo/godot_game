extends Node2D
@onready var camera_2d: Camera2D = $Camera2D
@onready var player: Player = $player
@onready var before_tip_talk: Node2D = $before_tip_talk
@onready var control: Control = $CanvasLayer2/Control
@onready var birth_location: Entrypoint = $birth_location

func update_player(pos:Vector2,lr:Player.LR)->void:
	player.global_position=pos
	player.player_direction=lr
	camera_2d.reset_smoothing()
	camera_2d.force_update_scroll()
func get_tip():
	DialogManager.now_tip=$CanvasLayer2/Control
func _ready() -> void:
	update_player(birth_location.global_position,birth_location.lr)
	get_tip()
	if !Game.is_music_played:
		Game.switch_music()
		Game.is_music_played=true


func _on_control_talk_before_next_tip() -> void:
	if before_tip_talk.dialog_groups[DialogManager.tip_count[control.tip_name]]:
		before_tip_talk.bk_start_talk(DialogManager.tip_count[control.tip_name])
	else:
		print("wuneirog")
