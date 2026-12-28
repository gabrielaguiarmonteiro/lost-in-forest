extends Control

var tempofinal = 120

func _ready() -> void:
	$"Som Vitoria".play()


func _process(delta: float) -> void:
	pass


func _on_botão_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Cenas/tela_menu.tscn")
