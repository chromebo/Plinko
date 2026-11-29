class_name Constants

enum EggTypes {
	DEFAULT,
	OSTRICH,
	ROTTEN,
	GOLDEN,
	TIME,
	INVULNERABLE,
	INVESTMENT,
	SPEED,
	BOMB,
	BOUNCE,
	LIVING,
	TTEEEEEST
}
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
	ROOF_COLLIDE,
	TIRE_COLLIDE,
	HAY_COLLIDE,
	COW_COLLIDE,
	WOOD_COLLIDE,
	METAL_COLLIDE,
	GLASS_COLLIDE,
	GLASS_DESTRUCTED,
	BOOM,
	BUFF_PICKUPED
}

enum ShopItems {
	HP,
	SIZE,
	SPEED,
	TIME_EGG,
	INVULNERABLE_EGG,
	INVESTMENT_EGG,
	SPEED_EGG,
	COW = 100,
	RED_GRID,
	WHEAT,
	FLOWERS,
	POOR_BIN = 200,
	FINE_BIN,
	RICH_BIN,
	ROPE_BIN,
	METAL_BIN,
	AQUA_BIN,
	DEFAULT_BIN,
}

enum PinTypes { DEFAULT, RUBBER, RESOUNDING, DESCTRUCTIBLE }
enum LevelThemes { FIELD, BASEMENT, APPARTAMENTS, BARN }

const SCREEN_RESOLUTION: Vector2 = Vector2(1080, 2408)
const HALF_SCREEN_WIDTH: int = roundi(SCREEN_RESOLUTION.x / 2)
const POINTS_TO_MONEY_RATIO := 0.1
const BASE_HP := 3

const BUFFS = [
	EggTypes.TIME,
	EggTypes.INVULNERABLE,
	EggTypes.INVESTMENT,
	EggTypes.SPEED,
]
const BUFF_SPAWN_CHANCE := 0.1
const INVESTMENT_DURATION := 10.0
const INVESTMENT_MULTIPLIER := 1.5
const INVULNERABLE_DURATION := 10.0
const TIME_DURATION := 10.0
const SPEED_DURATION := 10.0
const SPEED_MULTIPLIER := 1.5

const EGG_TO_BASE_SCORE: Dictionary[EggTypes, int] = {
	EggTypes.DEFAULT: 10,
	EggTypes.OSTRICH: 20,
	EggTypes.ROTTEN: -50,
	EggTypes.GOLDEN: 100,
}
const SHOP_ITEM_TO_MAX_COUNT: Dictionary[ShopItems, int] = {
	ShopItems.HP: 3,
	ShopItems.SIZE: 3,
	ShopItems.SPEED: 3,
	ShopItems.TIME_EGG: 1,
	ShopItems.INVULNERABLE_EGG: 1,
	ShopItems.INVESTMENT_EGG: 1,
	ShopItems.SPEED_EGG: 1,
	ShopItems.COW: 1,
	ShopItems.RED_GRID: 1,
	ShopItems.WHEAT: 1,
	ShopItems.FLOWERS: 1,
	ShopItems.POOR_BIN: 1,
	ShopItems.FINE_BIN: 1,
	ShopItems.RICH_BIN: 1,
	ShopItems.ROPE_BIN: 1,
	ShopItems.METAL_BIN: 1,
	ShopItems.AQUA_BIN: 1,
	ShopItems.DEFAULT_BIN: 1,
}

const BUFF_TO_UPGRADE: Dictionary[EggTypes, ShopItems] = {
	EggTypes.TIME: ShopItems.TIME_EGG,
	EggTypes.INVULNERABLE: ShopItems.INVULNERABLE_EGG,
	EggTypes.INVESTMENT: ShopItems.INVESTMENT_EGG,
	EggTypes.SPEED: ShopItems.SPEED_EGG,
}

const EGG_TYPE_TO_HIS_SKINS: Dictionary[EggTypes, Array] = {
	EggTypes.DEFAULT:
	[
		ShopItems.COW,
		ShopItems.RED_GRID,
		ShopItems.WHEAT,
		ShopItems.FLOWERS,
	],
	EggTypes.OSTRICH: [],
	EggTypes.ROTTEN: [],
	EggTypes.GOLDEN: [],
	EggTypes.TIME: [],
	EggTypes.INVULNERABLE: [],
	EggTypes.INVESTMENT: [],
	EggTypes.SPEED: [],
	EggTypes.BOMB: [],
	EggTypes.BOUNCE: [],
	EggTypes.LIVING: [],
}
