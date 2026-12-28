extends Area2D



func _ready() -> void:
	pass 

func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Patrick":
		body.global_position = Vector2(50, 500)
		$"Som Teleporte".play()
