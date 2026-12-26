
extends Node3D

func _ready():
	if Global.debug:
		for m in find_children("*", "MeshInstance3D", true, false):
			var box: AABB = m.global_transform * m.get_aabb()
			print(m.name, " Größe: ", box.size, " von ", box.position, " bis ", box.end)
