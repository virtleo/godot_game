class_name Player
extends CharacterBody2D

@onready var e: AnimatedSprite2D = $e
var ingame_canplace:bool=false
var game_place_zone_sprite
var place_zone_change_name
var place_zone_name
const SPEED = 700.0
const JUMP_VELOCITY = -700.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var interact:Array[Interactable]
enum LR {LEFT=1,RIGHT=0}
@export var player_direction:=LR.RIGHT:
	set(v):
		player_direction=v
		if not is_node_ready():
			await ready
		animated_sprite_2d.flip_h=v
		

@onready var area_2d: Area2D = $Area2D
var nearest_item: Area2D = null

func _process(_delta)->void:
	# 检测最近的可拾取物品
	var items = area_2d.get_overlapping_areas()#返回相交的 Area2D 的列表
	nearest_item = items.reduce(func(acc, item): return item if item.global_position.distance_to(global_position) < acc.global_position.distance_to(global_position) else acc, null) if items else null

func register_interactable(v:Interactable)->void:
	if v in interact:
		return
	interact.append(v)
func unregister_interactable(v:Interactable)->void:
	interact.erase(v)
func _physics_process(delta: float) -> void:
	if not Game.can_player_input:
		return
	#if interact:
		#if TakeInteractSaver.can_interact[interact.back().interact_name]:
			#e.visible=not interact.is_empty()
	#else:
		#e.visible=false
	## Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():(jump)
		#velocity.y = JUMP_VELOCITY
		

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	if direction>0:
		
		animated_sprite_2d.flip_h=0
	elif direction<0:
		animated_sprite_2d.flip_h=1
	if is_on_floor():
		if direction==0:
			animated_sprite_2d.play("idle")
		else:
			animated_sprite_2d.play("run")
	else:
		animated_sprite_2d.play("idle")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	if Input.is_action_just_pressed("interact") and interact and TakeInteractSaver.can_interact[interact.back().interact_name]:
		interact.back().interact()
	move_and_slide()
# Player.gd
func _input(event):
	if not Game.can_player_input:
		return
	if event.is_action_pressed("ui_left"):
		Inventory.change_selection(-1)
	elif event.is_action_pressed("ui_right"):
		Inventory.change_selection(1)
	
	if event.is_action_pressed("take"):
		print("take")
		if nearest_item and  nearest_item.is_in_group("gameitem"):
			nearest_item.pickup()
		else:
			try_place_item()
	if event.is_action_pressed("end_game"):
		get_tree().quit()
func try_place_item():
	if Inventory.items.is_empty() || !Inventory.items[Inventory.selected_index]["placeable"]:
		return
	if ingame_canplace:
		print("fangzhi")
		TakeInteractSaver.now_place_zone_sprite[place_zone_name]=place_zone_change_name
		Inventory.change_place_zone(game_place_zone_sprite,place_zone_change_name)
		for i in TakeInteractSaver.special_place_zone:
			if place_zone_name==i:#特定的节点放特定的东西
				DialogManager.next_tip()
		
		Inventory.remove_item(Inventory.selected_index)#删除道具栏的东西
func stop_moving_now():
	animated_sprite_2d.play("idle")
	
