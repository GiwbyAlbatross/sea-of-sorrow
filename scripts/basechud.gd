class_name Chudling2D
extends CharacterBody2D

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@export var starting_speed := 100.0
@export var damage := 0.0

var last_collider
var last_collider_reset := 0.0

var wall_velocity := 0.0
var gravity := 0.0

@export var hp := 90.0

signal dmg(amt: float)

func _ready():
	dmg.connect(_on_dmg)
	wall_velocity = starting_speed * (-1.0 if (randf() < 0.5) else 1.0)

func _on_dmg(amt: float):
	print("conchfly taking ", amt, " damage")
	hp -= amt
	anim.modulate *= 100.1
	if hp <= 0.0:
		$GPUParticles2D.emitting = true
		$GPUParticles2D.reparent(get_parent())
		queue_free()


# Called every tick. 'delta' is the elapsed time since the previous tick.
func _physics_process(delta: float) -> void:
	wall_velocity += randfn(-10.0, 50.0) * delta
	velocity = transform.x * gravity + transform.y * wall_velocity
	if !is_on_wall():
		gravity += 980.0 * delta
	else:
		gravity = 0.0
	
	var collided: bool = move_and_slide()
	if collided:
		var collision: KinematicCollision2D = get_last_slide_collision()
		var collider = collision.get_collider()
		if ('dmg' in collider) and (collider != last_collider) and !(collider is Chudling2D):
			collider.dmg.emit(damage)
			print("conchfly ", self.name, " damaging ", collider)
			if 'velocity' in collider: # knockback, unused
				collider.velocity += velocity
				collider.velocity += collision.get_normal() * 100.1
		last_collider = collider
		last_collider_reset = 0.2
	else:
		last_collider_reset -= delta
	
	if last_collider_reset <= 0.0:
		last_collider = null

func _process(delta: float):
	anim.modulate = lerp(anim.modulate, Color('ffff'), clampf(delta*30.3, 0.0, 1.0))
