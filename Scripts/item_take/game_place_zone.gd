extends Area2D
@export var accepted_type : String = "item"
@onready var highlight: Sprite2D = $highlight
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@export var change_sprite_name : String = "2"
@export var place_zone_name :String 
func _ready() -> void:
	if place_zone_name not in TakeInteractSaver.now_place_zone_sprite:
		TakeInteractSaver.now_place_zone_sprite[place_zone_name]="1"
	else:
		sprite.play(TakeInteractSaver.now_place_zone_sprite[place_zone_name])
func _on_body_entered(player:Player) -> void:
	
	if Inventory.items and Inventory.items[0]["name"]==accepted_type:
		$interactPrompt.visible=true
		$kuangprompt.visible=true
		player.ingame_canplace=true
		player.game_place_zone_sprite=sprite
		player.place_zone_change_name=change_sprite_name
		player.place_zone_name=place_zone_name
func _on_body_exited(player:Player) -> void:
	$interactPrompt.visible=false
	$kuangprompt.visible=false
