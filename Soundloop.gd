extends Node

@onready var musicPlayer := $"CharacterBody3D/Camera3D/PlayerBehind"
@onready var label := $"CharacterBody3D/Camera3D/Label3D"
@onready var player :=$CharacterBody3D

var tick = 2
var rDelay = 7000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var spawn = get_random_room()
	add_child(spawn)
	
	player.position = Vector3(0,0,0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if roundi(tick) % rDelay == 0:
		var seeder = randi_range(1,8)
		if seeder == 1:
			musicPlayer.stream = load("res://SOUND/LoFi_Horror_SFX_ALL_OGG/OGG/ambience/amb_cello_dread_loop.ogg")
		elif seeder == 2:
			musicPlayer.stream = load("res://SOUND/LoFi_Horror_SFX_ALL_OGG/OGG/ambience/amb_crickets_loop.ogg")
		elif seeder == 3:
			musicPlayer.stream = load("res://SOUND/LoFi_Horror_SFX_ALL_OGG/OGG/ambience/amb_distant_rumble_loop.ogg")
		elif seeder == 4:
			musicPlayer.stream = load("res://SOUND/LoFi_Horror_SFX_ALL_OGG/OGG/ambience/amb_fluorescent_hum_loop.ogg")
		elif seeder == 5:
			musicPlayer.stream = load("res://SOUND/LoFi_Horror_SFX_ALL_OGG/OGG/ambience/amb_heartbeat_loop.ogg")
		elif seeder == 6:
			musicPlayer.stream = load("res://SOUND/LoFi_Horror_SFX_ALL_OGG/OGG/ambience/amb_low_drone_loop.ogg")
		elif seeder == 7:
			musicPlayer.stream = load("res://SOUND/LoFi_Horror_SFX_ALL_OGG/OGG/ambience/amb_radio_static_loop.ogg")
		elif seeder == 8:
			musicPlayer.stream = load("res://SOUND/LoFi_Horror_SFX_ALL_OGG/OGG/ambience/amb_wind_night_loop.ogg")
		musicPlayer.play(0)
		tick = 1
		rDelay = randi_range(6000, 8000)
	
	tick += 1


func get_random_room(standable := true, floor2 := false, wide := -1) -> Node3D:
	var path := "res://parts/"
	var files := Array(ResourceLoader.list_directory(path)).filter(
		func(f): return f.ends_with(".tscn")
	)
	
	var type := "-floor" if floor2 else "-room"
	
	for i in 25:
		var room: Node3D = load(path.path_join(files.pick_random())).instantiate()
		var doors = room.find_children("EndMarker*", "Marker3D", true, false)
		
		if not doors.is_empty():
			var name2 := str(doors.pick_random().name)
			
			var small := name2.contains("-small")
			
			if name2.contains(type) and ((wide == -1) or small == (wide == 0)):
				if Global.debug:
					print("Room Found. Name: %s" % [str(room.find_children("*", "Node3D", true, false))])
				return room
			
			room.free()
	
	push_warning("No room found. standable: %s, floor: %s, wide: %s" % [standable, floor2, wide])
	return null
