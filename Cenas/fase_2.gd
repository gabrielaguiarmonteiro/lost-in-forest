extends Node2D

func _ready() -> void:
	pass


func _process(delta: float) -> void:
	pass

func _on_botão_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Cenas/tela_menu.tscn")

func _on_placa_body_entered(body: Node2D) -> void:
	if body.name == "Patrick":
		get_tree().change_scene_to_file("res://Cenas/tela_final.tscn")
