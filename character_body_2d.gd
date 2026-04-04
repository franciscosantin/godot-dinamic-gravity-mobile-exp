extends CharacterBody2D

@export var walk_speed: float = 300.0
@export var gravity_power: float = 800.0

var gravity_dir: Vector2 = Vector2.ZERO
var is_pressing: bool = false

func aplicar_gravedad(dir: Vector2) -> void:
	gravity_dir = dir
	# Le decimos a Godot que el "techo" es lo opuesto a la gravedad
	# Esto permite que is_on_floor() funcione correctamente
	up_direction = -gravity_dir

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch or event is InputEventMouseButton:
		is_pressing = event.pressed

func _physics_process(delta: float) -> void:
	# 1. ESTADO: ¿Estamos tocando el suelo (pared) según la gravedad?
	if not is_on_floor():
		# --- ESTADO CAYENDO ---
		# Solo aplicamos gravedad. Ignoramos por completo el dedo del jugador.
		velocity = gravity_dir * gravity_power
	else:
		# --- ESTADO APOYADO (CAMINANDO) ---
		# Frenamos la velocidad de caída porque ya chocamos
		velocity = Vector2.ZERO 
		
		if is_pressing:
			var target = get_global_mouse_position()
			var diff = target - global_position
			
			if diff.length() > 20:
				# Solo permitimos caminar si la dirección es distinta a la gravedad
				# (Opcional: esto evita que el personaje intente "atravesar" el suelo)
				var move_dir = Vector2.ZERO
				if abs(diff.x) > abs(diff.y):
					move_dir = Vector2(sign(diff.x), 0)
				else:
					move_dir = Vector2(0, sign(diff.y))
				
				# Si el jugador intenta caminar hacia donde ya hay gravedad, lo ignoramos
				if move_dir != gravity_dir:
					velocity = move_dir * walk_speed

	# 2. EJECUTAR MOVIMIENTO
	# move_and_slide usa automáticamente la up_direction que seteamos antes
	move_and_slide()
