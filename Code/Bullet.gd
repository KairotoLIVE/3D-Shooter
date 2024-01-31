extends RigidBody3D

func _on_timer_timeout():
	queue_free()

func _on_area_3d_body_entered(body):
	if not body.has_meta("Player") :
		queue_free()


func _on_body_entered(body):
	if not body.has_meta("Player") :
		queue_free()
