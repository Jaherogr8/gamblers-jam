extends Area2D
class_name Hitbox_heavy
@onready var hitbox_shape: CollisionPolygon2D = $hitbox_shape

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	disable()
	print(name)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func enable() -> void:
	monitoring = true
	hitbox_shape.disabled= false
	
func disable()-> void:
	monitoring = false
	hitbox_shape.disabled= true
