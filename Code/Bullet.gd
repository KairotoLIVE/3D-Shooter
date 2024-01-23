extends RigidBody3D

var timer = Timer.new()

# Called when the node enters the scene tree for the first time.
func _ready():
	timer.wait_time = 0.5
	timer.autostart = true
	add_child(timer)
	position = Vector3(0.35,0.59,-0.53)
	
	
func _process(_delta):
	await timer.timeout
	free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	
	linear_velocity = get_parent().global_transform.basis.z * -1 * 30
