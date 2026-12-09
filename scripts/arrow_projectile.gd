extends RigidBody3D

@export var force : float = 20
@export var gravity : Vector3 = Vector3.DOWN * 9.8
@export var speed : float = 1.0

@onready var time = 0
@onready var cast = $RayCast3D
@onready var collision = $CollisionShape3D

var velocity : Vector3
var stringforce : int
var init_xy : int = 0
var init_xz : int = 0

func _ready() -> void:
	rotate_x(init_xy)
	rotate_y(init_xz)
	velocity -= transform.basis.z * force

func fire(strength: float):
	force *= strength

func _process(delta: float) -> void:
	if time > 10:
		queue_free()
	time += delta

func _physics_process(delta: float) -> void:
	if !cast.is_colliding():
		velocity += gravity * delta * speed
		look_at(transform.origin + velocity.normalized(), Vector3.UP)
		move_and_collide(velocity*delta*speed)
		
	else:
		collision.disabled = true
		freeze = true
