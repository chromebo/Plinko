class_name BinSources
extends Resource

@export var shop_id_to_texture: Dictionary[Constants.ShopItems, Texture2D]


func get_bin_skin_by_shop_id(shop_id: Constants.ShopItems):
	return shop_id_to_texture[shop_id]
