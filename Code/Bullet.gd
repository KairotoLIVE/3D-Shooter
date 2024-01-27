extends RigidBody3D

func _on_timer_timeout():
	queue_free()

func _on_area_3d_body_entered(body):
	if not body.has_meta("Player") and not body.has_meta("bullet") :
		queue_free()
