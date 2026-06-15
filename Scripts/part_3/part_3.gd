extends Node2D
@onready var camera_2d: Camera2D = $Camera2D
@onready var player: Player = $player
@onready var before_tip_talk: Node2D = $before_tip_talk
@onready var control: Control = $CanvasLayer2/Control
@onready var birth_location: Entrypoint = $birth_location
@onready var fire_peng_place: Area2D = $fire_peng/Area2D2
@onready var animated_sprite_2d: AnimatedSprite2D = $fire_peng/Area2D2/AnimatedSprite2D
@onready var smell_bad_back: AnimatedSprite2D = $map/smell_bad_back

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
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)


func _on_control_talk_before_next_tip() -> void:
	if before_tip_talk.dialog_groups[DialogManager.tip_count[control.tip_name]]:
		before_tip_talk.bk_start_talk(DialogManager.tip_count[control.tip_name])
	else:
		print("wuneirog")
func _process(delta: float) -> void:
	if DialogManager.tip_count["part_3"]==2:
		fire_peng_place.can_place=true


func _on_area_2d_2_fire() -> void:
	animated_sprite_2d.visible=true
	Inventory.remove_item(0)
	smell_bad_back.play_fade_out()
	print("fade_out") 
	DialogManager.next_tip()
