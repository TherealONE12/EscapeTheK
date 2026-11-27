extends Node3D

@onready var hasTouched := $Area3D
@onready var key := $RootNode
@onready var doorBlock := $"../gate-door-window2/StaticBody3D"
@onready var door := $"../gate-door-window2/AnimationPlayer2"

var up = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if key.global_position.y > 1.1 and not up:
		key.global_position.y = global_position.y - 0.1
		if key.global_position.y < 0.75:
			up = true
	else:
		key.global_position.y = global_position.y + 0.1
		if key.global_position.y > 1.5:
			up = false


func _on_area_3d_body_entered(body: Node3D) -> void:
	key.visible = false
	doorBlock.global_position.y = 20 # fuck disabled, i cant make it work...
	door.play("door_with_window")
