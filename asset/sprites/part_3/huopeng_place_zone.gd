extends Area2D
@export var accepted_type : String = "item"
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@export var place_zone_name :String 
signal fire
var can_place:bool=false
var is_in_place_zone:bool
func _ready() -> void:
	if place_zone_name not in TakeInteractSaver.now_place_zone_sprite:
		TakeInteractSaver.now_place_zone_sprite[place_zone_name]="1"
	else:
		sprite.play(TakeInteractSaver.now_place_zone_sprite[place_zone_name])
func _on_body_entered(player:Player) -> void:
	if Inventory.items and Inventory.items[0]["name"]==accepted_type and can_place:
		$interactPrompt.visible=true
		$kuangprompt.visible=true
		is_in_place_zone=true
func _on_body_exited(player:Player) -> void:
	$interactPrompt.visible=false
	$kuangprompt.visible=false
	is_in_place_zone=false
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("place") and can_place and is_in_place_zone:
		print("fire")
		fire.emit()
