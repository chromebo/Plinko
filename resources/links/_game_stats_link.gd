class_name GameStatsLink
extends Resource

signal ball_collected
signal data_changed
signal level_finished
signal hp_changed

var balls_collected: int
var points: int
var last_ball_position: Vector2
var last_ball_points: int
var last_ball_type: Constants.EggTypes
var current_level_stars: int
var gained_money: int
var hp: int = 3

var current_level: LevelLoader.Level
var is_new_record: bool = false


func collect_ball(ball_position: Vector2, egg_type: Constants.EggTypes):
	last_ball_position = ball_position
	last_ball_points = Constants.EGG_TO_BASE_SCORE[egg_type]
	last_ball_type = egg_type

	points += last_ball_points
	balls_collected += 1
	ball_collected.emit()
	data_changed.emit()


func end_level():
	var level_index = LevelLoader.levels.find(current_level)

	var maximum_points_per_level: int = 0
	for key in current_level.egg_to_count:
		if key == Constants.EggTypes.ROTTEN:
			continue

		maximum_points_per_level += (
			current_level.egg_to_count[key] * Constants.EGG_TO_BASE_SCORE[key]
		)

	print("Maximum points: ", maximum_points_per_level)
	print("Current points: ", points)

	var complete_percentage: float = float(points) / float(maximum_points_per_level)
	print("Percent: ", complete_percentage)

	if complete_percentage > 0.35:
		current_level_stars = 1
	if complete_percentage > 0.6:
		current_level_stars = 2
	if complete_percentage > 0.8:
		current_level_stars = 3

	if current_level_stars > SaveLoader.current_save.level_stars[level_index]:
		SaveLoader.current_save.level_stars[level_index] = current_level_stars

	if points > SaveLoader.current_save.level_records[level_index]:
		SaveLoader.current_save.level_records[level_index] = points
		is_new_record = true

	gained_money = int(points * Constants.POINTS_TO_MONEY_RATIO)
	SaveLoader.current_save.money += gained_money
	SaveLoader.write_save()

	level_finished.emit()


#Executes when level loaded
func clear_data():
	balls_collected = 0
	points = 0

	current_level_stars = 0
	is_new_record = false
	gained_money = 0
	hp = SaveLoader.current_save.upgrades[Constants.BoardUpgrades.HP] + Constants.BASE_HP

	data_changed.emit()


func change_hp(hp_delta: int):
	hp += hp_delta
	hp_changed.emit()

	if hp <= 0:
		end_level()
