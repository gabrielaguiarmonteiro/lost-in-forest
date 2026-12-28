extends Node

var tempo = 120
var posicao_inicial: Vector2

func _ready() -> void:
	$"Tela Menu".hide()
	$"Tela Final".hide()
	$Fase1.show()
	$Fase2.hide()
	$"Tela Menu/Audio Menu".stop()
	$"Som Jogo".play()
	$"Tela Final/Som Vitoria".stop()
	
	posicao_inicial = $Patrick.position

	$"Fase2/Barreiras 2".collision_enabled = false

	$Tempo.wait_time = 1.0
	$Tempo.start()
	atualizar_tempo()

func _on_tempo_timeout() -> void:
	tempo -= 1
	atualizar_tempo()

	if tempo <= 0:
		$Tempo.stop()
		$"Tela Menu".hide()
		$Fase1.hide()
		$Fase2.hide()
		$Patrick.hide()
		$"Som Jogo".stop()
		$"Tela Final/Mensagem Final".text = "DERROTA! VOCÊ NÃO ESCAPOU A TEMPO."
		$"Tela Final/Mensagem Final".add_theme_color_override("font_color", Color("ff0000"))
		$"Tela Final/Som Derrota".play()
		$"Tela Final".show()

func atualizar_tempo() -> void:
	var minutos = tempo / 60
	var segundos = tempo % 60
	$"Mostra Tempo".text = "TEMPO RESTANTE: %02d:%02d" % [minutos, segundos]


func _on_som_jogo_finished() -> void:
	$"Som Jogo".play()
