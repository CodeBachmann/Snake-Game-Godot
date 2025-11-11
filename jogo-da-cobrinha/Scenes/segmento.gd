# Segmento.gd (script anexado ao nó raiz Node2D)
extends Node2D

@onready var sprite = $Sprite2D # Agora 'sprite' existe neste contexto!
enum frames {LINE = 65, CURVE = 129, TAILX = 256, TAILY = 129}

func update_visuals(limb: int, angle: float):
	sprite.region_enabled = true

	if limb == 1:
		sprite.region_rect = Rect2(frames.CURVE, 0, 64, 64)
	if limb == 0:
		sprite.region_rect = Rect2(frames.LINE, 0, 64, 64)
	if limb == 2:
		sprite.region_rect = Rect2(frames.TAILX, frames.TAILY, 64, 64)
		
	sprite.rotation = angle # Aplica a rotação do vetor
