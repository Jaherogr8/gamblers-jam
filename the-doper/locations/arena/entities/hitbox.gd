extends Area2D
class_name Hitbox

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	disable()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func enable() -> void:
	monitoring = true

	
func disable()-> void:
	monitoring = false
