class_name Character
extends CharacterBody2D

enum Faction {
	PLAYER,
	ENEMY
}

var faction: Faction
var invincible = false
var health = 3
@onready var sprite: Sprite2D = $Sprite2D
var flash_shader = preload("res://shaders/flash.gdshader")

func take_hit(hit_context: HitContext) -> bool:
	if invincible:
		return false
	if hit_context.hitter is Character:
		if faction == hit_context.hitter.faction:
			return false
	health -= 1
	flash()
	print("Damaged! Health: ", health)
	if health <= 0:
		queue_free()
	return true

func flash(duration: float = 0.1):
	if not sprite:
		return
	if not sprite.material:
		sprite.material = ShaderMaterial.new()
		sprite.material.shader = flash_shader
	var tween = create_tween()
	tween.tween_method(_set_flash_amount, 0.0, 1.0, duration / 2)
	tween.tween_method(_set_flash_amount, 1.0, 0.0, duration / 2)

func _set_flash_amount(amount: float):
	if sprite and sprite.material:
		sprite.material.set_shader_parameter("flash_amount", amount)
