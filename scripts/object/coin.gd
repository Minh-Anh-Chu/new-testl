extends Area3D

@export var rotation_speed: float = 2

func _process(delta):
	rotate_y(deg_to_rad(rotation_speed))
