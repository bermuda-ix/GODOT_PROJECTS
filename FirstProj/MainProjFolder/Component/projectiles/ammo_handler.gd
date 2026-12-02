class_name AmmoPoolHandler extends Node

@export var ammo_pool : int = 50 : set=set_ammo_pool, get=get_ammo_pool
@export var max_ammo : int = 50 : set=set_max_ammo, get=get_max_ammo

signal out_of_ammo
signal reload

func set_ammo_pool(_value: int) -> void:
	ammo_pool=_value
	if ammo_pool==0:
		out_of_ammo.emit()
		
func get_ammo_pool() -> int:
	return ammo_pool

func set_max_ammo(_value : int) -> void:
	max_ammo=_value
	
func get_max_ammo() -> int:
	return max_ammo
