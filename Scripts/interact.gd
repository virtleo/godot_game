class_name Interactable
extends Area2D
@export var interact_name: String = "item"
signal interacted
@onready var sprite_2d: Sprite2D = $Sprite2D
signal can_take
func _init() -> void:# Called when the node enters the scene tree for the first time.
		collision_layer=0
		collision_mask=0
		set_collision_mask_value(2,true)
		body_entered.connect(_on_body_entered)
		body_exited.connect(_on_body_exited)#body_exited是自带的信号，能识别，函数是信号执行的函数
func _on_body_entered(player:Player)->void:
	if TakeInteractSaver.can_interact[interact_name]:
		player.register_interactable(self)
		$interactPrompt.visible=true
		$kuangprompt.visible=true
func _on_body_exited(player:Player)->void:
	player.unregister_interactable(self)
	$interactPrompt.visible=false
	$kuangprompt.visible=false
func interact()->void:
	print("[interact]%s"%name)
	interacted.emit()
	

func _on_interacted() -> void:
	sprite_2d.visible=not sprite_2d.visible
	can_take.emit()
