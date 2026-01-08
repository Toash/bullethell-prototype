extends Area2D

class_name Bullet

var speed = 100
var direction := Vector2.RIGHT
var hit_context: HitContext


func _ready():
	body_entered.connect(_on_body_entered)

func _physics_process(delta):
	translate(direction * speed * delta)

func _on_body_entered(_body: Node2D):
	if _body is Character:
		if _body.take_hit(hit_context):
			queue_free()