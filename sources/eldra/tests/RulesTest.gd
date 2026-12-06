extends SceneTree
const Rules = preload("res://sources/eldra/EldraRules.gd")

func _initialize() -> void:
	var failures: Array[String] = []
	if Rules.xp_next(1) != 353 or Rules.xp_next(600) != 0:
		failures.append("XP curve")
	if Rules.advance(1, 0, 353) != {"level": 2, "xp": 0}:
		failures.append("Level advance")
	if Rules.advance(30, 0, 999999) != {"level": 30, "xp": 0}:
		failures.append("Content cap")
	if not is_equal_approx(Rules.effective_aptitude(600), 185.0):
		failures.append("Marginal aptitude")
	if not is_equal_approx(float(Rules.resolve_damage(100.0, "physical", "fire", {"physicalDefense": 100, "fireResistance": 0.2})["damage"]), 40.0):
		failures.append("Elemental damage")
	if Rules.map_band(600)["id"] != "hunt-60" or Rules.familiar_cap(600) != 120:
		failures.append("World and familiar progression")
	if Rules.doctrine_priority("balanced", ["barrier", "eclipse"], 0.4, true, 4) != ["barrier", "eclipse"]:
		failures.append("Doctrine priority")
	for failure: String in failures:
		push_error(failure)
	print("ELDRA rules: ", "PASS" if failures.is_empty() else "FAIL")
	quit(0 if failures.is_empty() else 1)
