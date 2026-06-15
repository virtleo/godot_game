extends Node
@export var can_interact:Dictionary
@export var can_take:Dictionary
@export var special_place_zone:Array #存放特殊的放置物品，放置后会影响tip，让tip变为下一个（存的是名字）
@export var after_talk_tip_next:Dictionary #键写对话的名字。值写对话的索引（都符合时会让tip变到下一个）
var now_place_zone_sprite:Dictionary
var now_map_1="1"
var now_place_mouse_zone_1:Dictionary={"can_paper_place":Control.MOUSE_FILTER_STOP,"1_bu_place":Control.MOUSE_FILTER_IGNORE}
var now_map_2="1"
var now_place_mouse_zone_2:Dictionary={"cut_sangye_place":Control.MOUSE_FILTER_STOP,'take_sui_sangye':Control.MOUSE_FILTER_IGNORE,"fang_sui_sangye_place":Control.MOUSE_FILTER_STOP}
var is_placed:bool=false #挑选桑叶用到的变量
var is_placed_4:bool=false
var already_add_tip:bool=false#挑选桑叶用到的变量
var already_add_tip_4:bool=false
var now_place_mouse_zone_4:Dictionary={"4_shihui_place":Control.MOUSE_FILTER_STOP,"4_sangye_place":Control.MOUSE_FILTER_STOP,"4_can_place":Control.MOUSE_FILTER_STOP}
var now_4_visible:Array=[false,false]#分别代表石灰和叶子是否已经放了
var can_is_take:bool=false#part4_看蚕是不是拿走了
var can_cantake:bool=false#part_4看是不是能拿蚕了
