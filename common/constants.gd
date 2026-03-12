class_name Constants

enum EggTypes { DEFAULT, OSTRICH, ROTTEN, GOLDEN }
enum BoardUpgrades { HP, SIZE, SPEED }
enum Music { MAIN_MENU, INGAME }

enum Sound {
	BUTTON_CLICK,
	BUTTON_FOCUSED,
	UPGRADE_BOUGHT,
	ROTTEN_COLLECTED,
	GOLDEN_COLLECTED,
	EGG_COLLECTED,
	LOSE,
	WIN,
	EGG_COLLIDE,
}

const SCREEN_RESOLUTION: Vector2 = Vector2(1080, 1980)
const HALF_SCREEN_WIDTH: int = roundi(SCREEN_RESOLUTION.x / 2)
const POINTS_TO_MONEY_RATIO := 0.1
const BASE_HP := 3

const EGG_TO_BASE_SCORE: Dictionary[EggTypes, int] = {
	EggTypes.DEFAULT: 10,
	EggTypes.OSTRICH: 20,
	EggTypes.ROTTEN: -50,
	EggTypes.GOLDEN: 100,
}
const UPGRADE_TO_MAX_LEVEL: Dictionary[BoardUpgrades, int] = {
	BoardUpgrades.HP: 3,
	BoardUpgrades.SIZE: 3,
	BoardUpgrades.SPEED: 3,
}
