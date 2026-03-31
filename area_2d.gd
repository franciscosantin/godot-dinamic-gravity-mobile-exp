extends Area2D

var gcase = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gravity_space_override = Area2D.SPACE_OVERRIDE_REPLACE
	gravity = 980
	gravity_direction = Vector2.DOWN


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _change_gravity() -> void:
	print("====== _change_gravity called ======")
	print(gcase)
	print(gravity_direction)
	print(gravity)
	if gcase == 0:
		gravity_direction = Vector2.DOWN
	else: if gcase == 1:
		gravity_direction = Vector2.RIGHT
	else: if gcase == 2:
		gravity_direction = Vector2.UP
	else: if gcase == 3:
		gravity_direction = Vector2.LEFT
	gcase = (gcase+1) % 4

func _on_button_pressed() -> void:
	_change_gravity()
