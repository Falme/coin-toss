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
		assert_gte(_coin.randomizer(), 0, "Randomizer should not be less than 0")

class TestCoinToss:
	extends GutTest

	var _coin : Coin

	func before_each():
		_coin = Coin.new()

	func after_each():
		_coin.free()

	func test_toss_method_exists():
		assert_has_method(_coin, "toss", "toss method should exist")
	
	func test_toss_expect_null_sprite():
		pending("toss method is not ready for testing yet")
