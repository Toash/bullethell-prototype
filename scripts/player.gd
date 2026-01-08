extends Character

var speed = 160
@export var camera: Camera2D
var camera_speed = 5.0
@export var mouse_influence = 0.2
var dash_speed = 400
var dash_duration = 0.15
var dash_cooldown = 0.5
var _dash_timer = 0.0
var _dash_cooldown_timer = 0.0
var _is_dashing = false

func _ready():
	faction = Character.Faction.PLAYER
	add_to_group("player")


func _physics_process(delta):
	_dash_cooldown_timer -= delta
	
	if Input.is_key_pressed(KEY_SHIFT) and _dash_cooldown_timer <= 0.0 and not _is_dashing:
		_start_dash()
	
	if _is_dashing:
		_dash_timer -= delta
		if _dash_timer <= 0.0:
			_end_dash()
	
	var direction = Vector2()
	if Input.is_key_pressed(KEY_A):
		direction.x -= 1
	if Input.is_key_pressed(KEY_D):
		direction.x += 1
	if Input.is_key_pressed(KEY_W):
		direction.y -= 1
	if Input.is_key_pressed(KEY_S):
		direction.y += 1
	
	if _is_dashing and direction.length() > 0:
		velocity = direction.normalized() * dash_speed
	else:
		velocity = direction.normalized() * speed
	move_and_slide()

func _start_dash():
	_is_dashing = true
	_dash_timer = dash_duration
	_dash_cooldown_timer = dash_cooldown
	invincible = true

func _end_dash():
	_is_dashing = false
	invincible = false

func _process(delta):
	if camera:
		var mouse_pos = get_global_mouse_position()
		var target_pos = global_position.lerp(mouse_pos, mouse_influence)
		camera.global_position = camera.global_position.lerp(target_pos, camera_speed * delta)
