extends Character

var speed = 45


var attack_range = 140
var fire_cooldown = 1.0
var _fire_timer = 0.0
@export var bullet_scene: PackedScene
@export var bullet_speed = 100
@export var spread_angle = 15.0

func _ready():
	faction = Character.Faction.ENEMY

func _physics_process(delta):
	var player = get_tree().get_first_node_in_group("player")
	if not player:
		return
	
	var direction = (player.global_position - global_position).normalized()
	var distance = global_position.distance_to(player.global_position)
	
	if distance > attack_range:
		velocity = direction * speed
		move_and_slide()
	else:
		velocity = Vector2.ZERO
		if _fire_timer <= 0.0:
			_shoot(player)
			_fire_timer = fire_cooldown
	_fire_timer -= delta

func _shoot(player: Character):
	if not bullet_scene:
		return
	
	var distance = global_position.distance_to(player.global_position)
	var time_to_reach = distance / bullet_speed
	var predicted_position = player.global_position + player.velocity * time_to_reach
	var direction = (predicted_position - global_position).normalized()
	
	var random_angle = randf_range(-spread_angle, spread_angle)
	direction = direction.rotated(deg_to_rad(random_angle))
	
	var bullet: Bullet = bullet_scene.instantiate()
	bullet.global_position = global_position
	bullet.direction = direction
	bullet.hit_context = HitContext.new(self)
	get_tree().current_scene.add_child(bullet)
