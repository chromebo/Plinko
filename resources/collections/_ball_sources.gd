class_name BallSources
extends Resource

@export var standard_skins: Dictionary[Constants.EggTypes, Texture2D]

@export var default_skins: Dictionary[Constants.ShopItems, Texture2D]
@export var ostrich_skins: Dictionary[Constants.ShopItems, Texture2D]
@export var rotten_skins: Dictionary[Constants.ShopItems, Texture2D]
@export var golden_skins: Dictionary[Constants.ShopItems, Texture2D]
@export var time_skins: Dictionary[Constants.ShopItems, Texture2D]
@export var invulnerable_skins: Dictionary[Constants.ShopItems, Texture2D]
@export var investment_skins: Dictionary[Constants.ShopItems, Texture2D]
@export var speed_skins: Dictionary[Constants.ShopItems, Texture2D]
@export var bomb_skins: Dictionary[Constants.ShopItems, Texture2D]
@export var bounce_skins: Dictionary[Constants.ShopItems, Texture2D]
@export var living_skins: Dictionary[Constants.ShopItems, Texture2D]


func get_skin_by_egg_type(egg_type: Constants.EggTypes) -> Texture2D:
	return standard_skins[egg_type]


func get_skin_by_shop_id(shop_id: Constants.ShopItems):
	var res: Texture2D
	match shop_id:
		Constants.ShopItems.COW, Constants.ShopItems.RED_GRID, Constants.ShopItems.WHEAT, Constants.ShopItems.FLOWERS:
			res = default_skins[shop_id]
		_:
			printerr(
				shop_id,
				Constants.ShopItems.find_key(shop_id),
				" in Constants.ShopItems cannot be found"
			)

	return res


func get_skin_dict_by_egg_type(egg_type: Constants.EggTypes):
	var res: Dictionary
	match egg_type:
		Constants.EggTypes.DEFAULT:
			res = default_skins
		Constants.EggTypes.OSTRICH:
			res = ostrich_skins
		Constants.EggTypes.ROTTEN:
			res = rotten_skins
		Constants.EggTypes.GOLDEN:
			res = golden_skins
		Constants.EggTypes.TIME:
			res = time_skins
		Constants.EggTypes.INVULNERABLE:
			res = invulnerable_skins
		Constants.EggTypes.INVESTMENT:
			res = investment_skins
		Constants.EggTypes.SPEED:
			res = speed_skins
		Constants.EggTypes.BOMB:
			res = bomb_skins
		Constants.EggTypes.BOUNCE:
			res = bounce_skins
		Constants.EggTypes.LIVING:
			res = living_skins
	return res
