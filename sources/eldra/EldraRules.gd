extends RefCounted
class_name EldraRules

## Port of ELDRA level-system.js, elemental-system.js and item-standard.js.
## Pure rules; the native game will use these through a migration adapter.
const MAX_LEVEL: int = 600
const CONTENT_LEVEL: int = 30
const INVENTORY_SLOTS: int = 100
const MAX_REFINEMENT: int = 12
const ERAS: Array[String] = ["Despertar", "Consagração", "Dominação", "Ascensão", "Transcendência", "Eternidade"]
const ORIGINS: Array[String] = ["varda", "sylvar", "lyrn", "nocthar", "aethron"]
const ELEMENTS: Array[String] = ["ice", "nature", "lightning", "abyss", "fire"]
const RESISTANCE_KEYS: Dictionary = {"fire": "fireResistance", "ice": "iceResistance", "nature": "natureResistance", "lightning": "lightningResistance", "abyss": "abyssResistance"}
const CLASSES: Dictionary = {
	"guardian": {"name": "Vanguarda", "resource": "impeto", "live": true, "primary": "physicalAttack", "penetration": "armorPenetration", "weapons": ["sword", "hammer", "spear"], "offhands": ["shield"], "armor": "plate"},
	"arcanist": {"name": "Runomante", "resource": "mana", "live": true, "primary": "magicAttack", "penetration": "magicPenetration", "weapons": ["scepter", "staff", "wand"], "offhands": ["tome", "focus"], "armor": "cloth"},
	"ranger": {"name": "Rastreador", "resource": "concentracao", "live": false, "primary": "physicalAttack", "penetration": "armorPenetration", "weapons": ["bow", "crossbow", "longbow"], "offhands": ["quiver"], "armor": "leather"},
	"shadow": {"name": "Lâmina do Véu", "resource": "energia", "live": false, "primary": "physicalAttack", "penetration": "armorPenetration", "weapons": ["daggers", "dualblade", "claws"], "offhands": ["offblade"], "armor": "leather"}
}
const STAT_CAPS: Dictionary = {"critChance": 0.60, "critMultiplier": 2.8, "moveSpeed": 310.0, "attackSpeed": 1.65, "cooldownReduction": 0.35, "healthRegen": 6.0, "absorption": 0.20, "blockChance": 0.35, "lifeSteal": 0.10, "basicDamage": 0.30, "skillDamage": 0.30, "bossDamage": 0.25}
const AFFIX_COUNT: Array[int] = [0, 1, 2, 3, 4, 4]
const DOCTRINES: Dictionary = {
	"balanced": {"label": "Adaptativa", "order": ["abyss", "frost", "grove", "storm", "eclipse", "ember"]},
	"offense": {"label": "Explosão", "order": ["eclipse", "abyss", "storm", "ember", "grove", "frost"]},
	"control": {"label": "Controle de grupos", "order": ["frost", "grove", "storm", "abyss", "eclipse", "ember"]},
	"boss": {"label": "Chefe", "order": ["eclipse", "abyss", "ember", "storm", "frost", "grove"]},
	"safe": {"label": "Sobrevivência", "order": ["barrier", "frost", "grove", "abyss", "storm", "ember", "eclipse"]}
}

static func level(n: int) -> int:
	return clampi(n, 1, MAX_LEVEL)

static func xp_next(n: int) -> int:
	var lv: float = float(level(n))
	if lv >= MAX_LEVEL:
		return 0
	var legacy: int = roundi(76.0 + 20.0 * lv + 2.2 * lv * lv) if lv <= 30.0 else roundi(100.0 * lv * (1.0 + lv / 180.0 + lv * lv / 180000.0))
	var factor: float = 3.6 if lv <= 10.0 else (3.6 - (lv - 10.0) * 0.045 if lv <= 30.0 else 2.7)
	return roundi(float(legacy) * factor)

static func advance(current_level: int, current_xp: int, amount: int, ceiling: int = CONTENT_LEVEL) -> Dictionary:
	var lv: int = level(current_level)
	var limit: int = maxi(lv, level(ceiling))
	var xp: int = maxi(0, current_xp) + maxi(0, amount)
	while lv < limit and xp >= xp_next(lv):
		xp -= xp_next(lv)
		lv += 1
	if lv >= limit:
		xp = 0
	return {"level": lv, "xp": xp}

static func effective_aptitude(points: float) -> float:
	var n: float = clampf(points, 0.0, 600.0)
	return minf(n, 50.0) + 0.6 * minf(100.0, maxf(0.0, n - 50.0)) + 0.3 * minf(150.0, maxf(0.0, n - 150.0)) + 0.1 * maxf(0.0, n - 300.0)

static func item_band(n: int) -> int:
	return clampi(25 * floori(float(level(n)) / 25.0), 1, MAX_LEVEL)

static func item_scale(minimum: int, n: int) -> float:
	return 1.0 + float(maxi(0, item_band(n) - level(minimum))) * 0.008

static func familiar_cap(n: int) -> int:
	var half: int = floori(float(level(n)) / 2.0)
	return mini(120, maxi(1, 5 + half + mini(15, half)))

static func resolve_damage(raw: float, channel: String, element: String, defender: Dictionary, penetration: float = 0.0) -> Dictionary:
	var defense_key: String = "magicDefense" if channel == "magic" else "physicalDefense"
	var defense: float = maxf(0.0, float(defender.get(defense_key, 0.0)))
	var resistance: float = 0.0
	if RESISTANCE_KEYS.has(element):
		resistance = clampf(float(defender.get(RESISTANCE_KEYS[element], 0.0)), -0.25, 0.5)
	var neutral: float = maxf(0.0, raw) * 100.0 / (100.0 + maxf(0.0, defense - maxf(0.0, penetration)))
	return {"damage": neutral * (1.0 - resistance), "resistance": resistance, "neutral": neutral}

static func map_band(hero_level: int) -> Dictionary:
	var i: int = floori(float(level(hero_level) - 1) / 10.0)
	return {"id": "hunt-%02d" % (i + 1), "region": floori(float(i) / 5.0) + 1, "min": i * 10 + 1, "max": i * 10 + 10, "origin": ORIGINS[i % 5]}

static func xp_factor(map_min: int, map_max: int, hero_level: int) -> float:
	if hero_level >= map_min and hero_level <= map_max:
		return 1.2
	if hero_level < map_min:
		return 0.70 if hero_level >= map_min - 3 else 0.15
	var gap: int = hero_level - map_max
	if gap <= 5:
		return 1.2 - float(gap) * 0.11
	if gap <= 10:
		return 0.65 - float(gap - 5) * 0.07
	if gap <= 20:
		return 0.30 - float(gap - 10) * 0.025
	return 0.01

static func field_rewards(monster_level: int, rank: String, hero_level: int, map_min: int, map_max: int) -> Dictionary:
	var lv: float = float(level(monster_level))
	var factor: float = xp_factor(map_min, map_max, hero_level)
	var rank_scale: float = 5.0 if rank == "boss" else (2.0 if rank == "elite" else 1.0)
	var gold_rank: float = 12.0 if rank == "boss" else (3.0 if rank == "elite" else 1.0)
	var base: int = roundi(6.0 + lv * 1.15 + pow(lv, 1.35) * 0.16)
	return {"xp": floori((21.0 + lv * 2.05) * rank_scale * factor), "gold": maxi(1, floori(float(base) * gold_rank * minf(1.2, factor)))}

static func doctrine_priority(mode: String, learned: Array, health_ratio: float, boss: bool, enemies: int) -> Array[String]:
	var key: String = mode if DOCTRINES.has(mode) else "balanced"
	if key == "balanced":
		if health_ratio < 0.55:
			key = "safe"
		elif boss:
			key = "boss"
		elif enemies >= 3:
			key = "control"
	var order: Array = DOCTRINES[key]["order"].duplicate()
	if not order.has("barrier"):
		order.append("barrier")
	var result: Array[String] = []
	for skill: String in order:
		if learned.has(skill):
			result.append(skill)
	return result
