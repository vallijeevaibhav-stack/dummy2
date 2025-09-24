extends Area2D

func _ready() -> void:
	connect("body_entered", Callable(self, "_on_death_zone_body_entered"))

func _on_death_zone_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):  # only trigger for the Player
		print("☠️ Player fell! Restarting level...")
		get_tree().reload_current_scene()  # restart level

		# OR if you want to switch game instead of restart:
		# PortalBridge.goto_other_game({"reason": "fall"})
