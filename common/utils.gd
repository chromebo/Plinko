class_name Utils


static func reset_tween(node: Node, tween: Tween) -> Tween:
	if tween:
		tween.kill()

	tween = node.create_tween()
	return tween
