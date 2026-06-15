extends CanvasLayer
@onready var audio_stream_player_2d_2: AudioStreamPlayer2D = $AudioStreamPlayer2D2

@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var color_rect: ColorRect = $ColorRect
enum InteractionMode {GAME, PLANE}
var can_player_input:bool=true
@export var game_end:Array
var end_index:int=-1
var is_music_played:bool=false
var is_music_played_2:bool=false
func _ready() -> void:
	color_rect.color.a=0#初始时透明度为0
func change_scene(path:String,entry_point:String)->void:
	var tree:=get_tree()#获取场景树
	var tween :=create_tween()
	tween.tween_property(color_rect,"color:a",1,0.4)#黑屏出现
	await tween.finished
	print("black")
	var a=tree.change_scene_to_file(path)
	print(a)
	await tree.tree_changed#等待直至场景改变
	print("change_scene")
	for node in tree.get_nodes_in_group("entry_points"):#返回一个 Array，其中包含的是树中所有加入了 group 分组的节点，按照场景层次结构排序
		if node.name == entry_point:
			tree.current_scene.update_player(node.global_position,node.lr)
			break
	tween=create_tween()#在创建一个tween
	tween.tween_property(color_rect,"color:a",0,0.4)
func into_plane(path:String)->void:
	var tree:=get_tree()
	var a=tree.change_scene_to_file(path)
	Inventory.set_interaction_mode(InteractionMode.PLANE)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	print(Inventory.current_mode)
func into_game(path:String,entry_point:String)->void:
	var tree:=get_tree()#获取场景树
	var a=tree.change_scene_to_file(path)
	print(a)
	await tree.tree_changed#等待直至场景改变
	for node in tree.get_nodes_in_group("entry_points"):#返回一个 Array，其中包含的是树中所有加入了 group 分组的节点，按照场景层次结构排序
		if node.name == entry_point:
			tree.current_scene.update_player(node.global_position,node.lr)
			break
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
func new_game()->void:
	change_scene("res://scene/main_game/part_1/part_1.tscn","birth_location")
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
func into_plane_black(path:String)->void:
	var tween :=create_tween()
	tween.tween_property(color_rect,"color:a",1,0.4)#黑屏出现
	await tween.finished
	print("black")
	var tree:=get_tree()
	var a=tree.change_scene_to_file(path)
	await tree.tree_changed
	tween=create_tween()#在创建一个tween
	tween.tween_property(color_rect,"color:a",0,0.4)
	Inventory.set_interaction_mode(InteractionMode.PLANE)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
func switch_music():
	audio_stream_player_2d.playing=!audio_stream_player_2d.playing
func switch_music_2():
	audio_stream_player_2d_2.playing=!audio_stream_player_2d_2.playing
		
