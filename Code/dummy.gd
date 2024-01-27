extends StaticBody3D

var health = 100.0
var maxHealth = 100.0

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	$Sprite3D.scale.x = health/maxHealth
	$Sprite3D.look_at(GlobalPosition.position)
	if health <= 0 :
		queue_free()


func _on_area_3d_body_entered(body):
	if body.has_meta("bullet") :
		health -= 10
