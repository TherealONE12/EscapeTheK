extends Node3D

@onready var hasTouched := $Area3D
@onready var key := $RootNode
@onready var doorBlock := $"../gate-door-window2/StaticBody3D"
@onready var door := $"../gate-door-window2/AnimationPlayer2"

var t := 0.0
@onready var base_y: float = key.global_position.y

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	t += delta
	key.global_position.y = base_y + sin(t * 2.0) * 0.375 # go up and down


func _on_area_3d_body_entered(body: Node3D) -> void:
	key.visible = false
	doorBlock.global_position.y = 20 # fuck disabled, i cant make it work...
	door.play("door_with_window")
