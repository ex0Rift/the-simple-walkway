extends CSGBox3D

const FALL_SPEED = 0.3

@onready var player = $"../CharacterBody3D"
@onready var falling = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if falling:
		fall()

func fall():
	if global_position.y > 0:
		global_position.y -= FALL_SPEED
	else:
		falling = false

func _on_area_3d_body_entered(body: Node3D) -> void:
	falling = true
