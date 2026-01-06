extends CSGSphere3D

@onready var og_position = global_position
@onready var move_mode = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if global_position.y > og_position.y+0.25:
		move_mode = 0
	elif global_position.y < og_position.y-0.25:
		move_mode = 1
	
	if move_mode == 1:
		global_position.y += 0.01
	elif move_mode == 0:
		global_position.y -= 0.01
