extends GutTest

class TestCoinExists:
	extends GutTest

	func test_coin_exists():
		var _coin : Coin = Coin.new()
		assert_not_null(_coin, "Coin should not be null")
		_coin.free()

class TestCoinRandomizer:
	extends GutTest

	var _coin : Coin

	func before_each():
		_coin = Coin.new()

	func after_each():
		_coin.free()
	
	func test_randomizer_method_exists():
		assert_has_method(_coin, "randomizer", "randomizer method should exist")
	
	func test_do_not_return_number_less_than_0():
		for n in 50:
			assert_gte(_coin.randomizer(), 0, "Randomizer should not be less than 0")

	func test_do_not_return_number_greater_than_1():
		for n in 50:
			assert_lte(_coin.randomizer(), 1, "Randomizer should not be more than 1")

	func test_do_not_return_always_the_same_value():
		var _values = {}
		for n in 50:
			var _rand = _coin.randomizer()
			if not _values.has(_rand):
				_values[_rand] = 0
			_values[_rand] += 1
		assert_gt(_values[0], 0, "Should have return at least one '0' times")
		assert_gt(_values[1], 0, "Should have return at least one '1' times")

class TestCoinChangeSpriteFrame:
	extends GutTest

	var _coin : Coin

	func before_each():
		_coin = Coin.new()

	func after_each():
		_coin.free()
	
	func test_change_sprite_frame_method_exists():
		assert_has_method(_coin, "change_sprite_frame", "change_sprite_frame method should exist")
	
	func test_return_false_if_sprite_is_null():
		assert_false(_coin.change_sprite_frame(null, 0), "Should return false if sprite is not defined")

	func test_return_true_if_sprite_is_correct():
		var _sprite : Sprite2D = Sprite2D.new()
		assert_true(_coin.change_sprite_frame(_sprite, 0), "Should return true if sprite is defined")
		_sprite.free()
	
	func test_change_frame_of_sprite():
		var _sprite : Sprite2D = Sprite2D.new()
		_sprite.vframes = 2
		_sprite.frame = 0
		_coin.change_sprite_frame(_sprite, 1)
		assert_eq(_sprite.frame, 1, "Frame of Sprite should be 1")
		_sprite.free()

	func test_change_frame_of_sprite_cannot_be_below_zero():
		var _sprite : Sprite2D = Sprite2D.new()
		_sprite.vframes = 2
		_sprite.frame = 1
		_coin.change_sprite_frame(_sprite, -1)
		assert_eq(_sprite.frame, 0, "Frame of Sprite should be 0")
		_sprite.free()

	func test_change_frame_of_sprite_cannot_be_above_limit_1x2():
		var _sprite : Sprite2D = Sprite2D.new()
		_sprite.vframes = 2
		_sprite.frame = 0
		_coin.change_sprite_frame(_sprite, 10)
		assert_eq(_sprite.frame, 1, "Frame of Sprite should be 1")
		_sprite.free()


	func test_change_frame_of_sprite_cannot_be_above_limit_1x3():
		var _sprite : Sprite2D = Sprite2D.new()
		_sprite.vframes = 3
		_sprite.frame = 0
		_coin.change_sprite_frame(_sprite, 10)
		assert_eq(_sprite.frame, 2, "Frame of Sprite should be 2")
		_sprite.free()

	func test_change_frame_of_sprite_cannot_be_above_limit_2x3():
		var _sprite : Sprite2D = Sprite2D.new()
		_sprite.hframes = 2
		_sprite.vframes = 3
		_sprite.frame = 0
		_coin.change_sprite_frame(_sprite, 10)
		assert_eq(_sprite.frame, 5, "Frame of Sprite should be 5")
		_sprite.free()


class TestCoinToss:
	extends GutTest

	var _coin : Coin

	func before_each():
		_coin = Coin.new()

	func after_each():
		_coin.free()

	func test_toss_method_exists():
		assert_has_method(_coin, "toss", "toss method should exist")
	
	func test_change_toss_side_randomly():
		var _sprite : Sprite2D = Sprite2D.new()
		var _values = {}
		_sprite.vframes = 2
		for n in 50:
			_coin.toss(_sprite)
			if not _values.has(_sprite.frame):
				_values[_sprite.frame] = 0
			_values[_sprite.frame] += 1
		assert_gt(_values[0], 0, "Should have return at least one '0' times")
		assert_gt(_values[1], 0, "Should have return at least one '1' times")
		_sprite.free()

