extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5

const maxAmmo = 9
var bulletsLeft = 9

var ads = false

@onready var bullet = preload("res://Scenes/bullet.tscn")
@onready var Cam = $Camera3D
@onready var GunCam = $Camera3D/SubViewportContainer/SubViewport/GunCam

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func _ready():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event):
	if event is InputEventMouseMotion :
		if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED :
			$Camera3D.rotation.x -= deg_to_rad(event.relative.y * 0.1)
			$Camera3D.rotation.x = clamp($Camera3D.rotation.x,deg_to_rad(-90),deg_to_rad(90))
			rotation.y -= deg_to_rad(event.relative.x * 0.1)

func _process(_delta):
	GunCam.global_transform = Cam.global_transform
	
	GlobalPosition.position = position
	
	if Input.is_action_just_pressed("shoot") :
		if bulletsLeft > 0 and not $Camera3D/AnimationPlayer.is_playing() :
			if not ads :
				$Camera3D/AnimationPlayer.play("shot")
			else :
				$Camera3D/AnimationPlayer.play("ads_shot")
			bulletsLeft -= 1
			var shot = bullet.instantiate()
			add_sibling(shot)
			shot.transform = $Camera3D/Node3D/Node3D.global_transform
			shot.linear_velocity = $Camera3D/Node3D/Node3D.global_transform.basis.z * -1 * 30
		elif bulletsLeft == 0 and not $Camera3D/AnimationPlayer.is_playing() :
			bulletsLeft = maxAmmo
			$Camera3D/AnimationPlayer.play("relaod")
	if Input.is_action_just_pressed("reload"):
		if not $Camera3D/AnimationPlayer.is_playing() :
			bulletsLeft = maxAmmo
			$Camera3D/AnimationPlayer.play("relaod")
	if Input.is_action_just_pressed("ads"):
		if not ads :
			if not $Camera3D/AnimationPlayer.is_playing() :
				$Camera3D/AnimationPlayer.play("ads")
				ads = true
		else :
			if not $Camera3D/AnimationPlayer.is_playing() :
				$Camera3D/AnimationPlayer.play_backwards("ads")
				ads = false

func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= gravity * delta

	# Handle Jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		if ads :
			$Camera3D/AnimationPlayer.play_backwards("ads")
		ads = false

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir = Input.get_vector("left", "right", "forward", "backwards")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		
	sprint()
	
	if ads :
		velocity.x *= 0.65
		velocity.z *= 0.65
	
	if not is_on_floor() :
		velocity.x = move_toward(velocity.x, velocity.x*0.75, 1)
		velocity.z = move_toward(velocity.z, velocity.x*0.85, 1)
	
	move_and_slide()
	
func sprint() :
	if Input.is_action_pressed("forward") and Input.is_action_pressed("sprint") :
		if not (Input.is_action_just_pressed("backwards") or Input.is_action_just_pressed("right") or Input.is_action_just_pressed("left")) :
			velocity.z *= 1.15
			velocity.x *= 1.15
			return true
