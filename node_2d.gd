extends Node2D

var gcase = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var acc = Input.get_accelerometer()
	var grav = Input.get_gravity()
	var gdir = Vector3(0,-1,0)
	#PhysicsServer2D.area_set_param(get_world_2d().get('space'), PhysicsServer2D.AREA_PARAM_GRAVITY_VECTOR, gdir)
	# PhysicsServer2D.area_set_param(get_world_2d().get('space'), PhysicsServer2D.AREA_PARAM_GRAVITY, grav.length())
	# PhysicsServer2D.area_set_param(get_world_2d().get('space'), PhysicsServer2D.AREA_PARAM_GRAVITY_VECTOR, grav.normalized())
	# PhysicsServer2D.area_set_param(get_world_2d().get('space'), PhysicsServer2D.AREA_PARAM_GRAVITY, grav.length())
	pass

func _change_gravity() -> void:
	print("====== _change_gravity called ======")
	ProjectSettings.set_setting("physics/2d/default_gravity_vector", Vector2.DOWN)
	if gcase == 0:
		var gdir = Vector3(0,-1,0)
		PhysicsServer2D.area_set_param(get_world_2d().get('space'), PhysicsServer2D.AREA_PARAM_GRAVITY_VECTOR, gdir)
	else: if gcase == 1:
		var gdir = Vector3(-1,0,0)
		PhysicsServer2D.area_set_param(get_world_2d().get('space'), PhysicsServer2D.AREA_PARAM_GRAVITY_VECTOR, gdir)
	else: if gcase == 2:
		var gdir = Vector3(0,1,0)
		PhysicsServer2D.area_set_param(get_world_2d().get('space'), PhysicsServer2D.AREA_PARAM_GRAVITY_VECTOR, gdir)
	else: if gcase == 3:
		var gdir = Vector3(1,0,0)
		PhysicsServer2D.area_set_param(get_world_2d().get('space'), PhysicsServer2D.AREA_PARAM_GRAVITY_VECTOR, gdir)
	gcase = (gcase+1) % 4
	pass

func _on_texture_button_pressed() -> void:
	#_change_gravity()
	pass


func _on_texture_button_button_down() -> void:
	#_change_gravity()
	pass


func _on_button_pressed() -> void:
	#_change_gravity()
	pass # Replace with function body.
