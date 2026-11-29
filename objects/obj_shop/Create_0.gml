audio_play_sound(mus_shop, 1, true);

var _cam = view_camera[0];
x = camera_get_view_x(_cam);
y = camera_get_view_y(_cam);

global.shop = id;

instance_deactivate_all(true);

bgSprite   = spr_shop_bg;
bustSprite = spr_shopkeeper_bust;
bustX      = x + 150;
bustY      = y + 120;
bustTimer  = 0;

sellRatio = 0.5;

talking   = false;
talkDelay = 0;

ItemName = function(_key)
{
	return global.itemLibrary[$ _key].name;
}

GetPrice = function(_key)
{
	for (var i = 0; i < array_length(stock); i++)
	{
		if (stock[i].key == _key) return stock[i].price;
	}
	var _item = global.itemLibrary[$ _key];
	if (!is_undefined(_item) && !is_undefined(_item[$ "value"])) return _item.value;
	return 0;
}

BuyLabel = function(_item)
{
	var _owned = InventoryCount(_item.key);
	return ItemName(_item.key) + "  " + string(_item.price) + "g" + ((_owned > 0) ? "  (" + string(_owned) + ")" : "");
}

RefreshAvailability = function()
{
	with (obj_menu)
	{
		var _lists = [options];
		if (variable_instance_exists(id, "optionsAbove"))
		{
			for (var l = 0; l < array_length(optionsAbove); l++) array_push(_lists, optionsAbove[l]);
		}
		
		for (var l = 0; l < array_length(_lists); l++)
		{
			var _list = _lists[l];
			for (var i = 0; i < array_length(_list); i++)
			{
				var _args = _list[i][2];
				if (is_array(_args) && array_length(_args) > 0 && is_struct(_args[0]) && variable_struct_exists(_args[0], "price"))
				{
					_list[i][0] = global.shop.BuyLabel(_args[0]);
					_list[i][3] = (global.gold >= _args[0].price);
				}
			}
		}
	}
}

BuyItem = function(_item)
{
	var _shop = global.shop;
	if (global.gold < _item.price) return;
	
	global.gold -= _item.price;
	InventoryAdd(_item.key);
	
	_shop.RefreshAvailability();
}

SellItem = function(_key)
{
	var _shop = global.shop;
	if (!InventoryRemove(_key)) return;
	
	global.gold += floor(_shop.GetPrice(_key) * _shop.sellRatio);
	
	var _opts = _shop.BuildSellOptions();
	with (obj_menu)
	{
		options = _opts;
		hover = clamp(hover, 0, max(0, array_length(options) - 1));
		menuRefreshSize();
	}
	
	_shop.RefreshAvailability();
}

LeaveShop = function()
{
	keyboard_clear(ord("E"));
	keyboard_clear(vk_enter);
	
	with (obj_menu) instance_destroy();
	instance_activate_all();
	audio_stop_sound(mus_shop);
	instance_destroy(global.shop);
}

BuildBuyOptions = function()
{
	var _opts = [];
	for (var i = 0; i < array_length(stock); i++)
	{
		var _item = stock[i];
		array_push(_opts, [BuyLabel(_item), BuyItem, [_item], (global.gold >= _item.price)]);
	}
	array_push(_opts, ["Back", menuGoBack, -1, true]);
	return _opts;
}

BuildSellOptions = function()
{
	var _opts = [];
	for (var i = 0; i < array_length(global.inventory); i++)
	{
		var _slot  = global.inventory[i];
		var _value = floor(GetPrice(_slot.key) * sellRatio);
		var _label = ItemName(_slot.key) + " x" + string(_slot.count) + "  " + string(_value) + "g";
		array_push(_opts, [_label, SellItem, [_slot.key], (_value > 0)]);
	}
	
	if (array_length(_opts) == 0)
	{
		array_push(_opts, ["(nothing to sell)", -1, -1, false]);
	}
	
	array_push(_opts, ["Back", menuGoBack, -1, true]);
	return _opts;
}

StartTalk = function(_topic)
{
	var _shop = global.shop;
	
	var _text = instance_create_depth(0, 0, _shop.depth - 20, obj_textbox);
	_text.dialogue          = _topic.dialogue;
	_text.dialogue_index    = 0;
	_text.post_talk_event   = -1;
	_text.pt_which          = 0;
	_text.pt_argument_one   = 0;
	_text.pt_argument_two   = 0;
	_text.pt_argument_three = 0;
	
	keyboard_clear(ord("E"));
	keyboard_clear(vk_enter);
	instance_deactivate_object(obj_menu);
	_shop.talking   = true;
	_shop.talkDelay = 0;
}

BuildTopicOptions = function(_list)
{
	var _opts = [];
	for (var i = 0; i < array_length(_list); i++)
	{
		var _topic = _list[i];
		if (variable_struct_exists(_topic, "children"))
		{
			array_push(_opts, [_topic.name, OpenTopicMenu, [_topic.children], true]);
		}
		else
		{
			array_push(_opts, [_topic.name, StartTalk, [_topic], true]);
		}
	}
	array_push(_opts, ["Back", menuGoBack, -1, true]);
	return _opts;
}

OpenTopicMenu = function(_list)
{
	var _opts = global.shop.BuildTopicOptions(_list);
	with (obj_menu) subMenu(_opts);
}

OpenTalkMenu = function()
{
	global.shop.OpenTopicMenu(global.shop.topics);
}

OpenBuyMenu = function()
{
	var _opts = global.shop.BuildBuyOptions();
	with (obj_menu) subMenu(_opts);
}

OpenSellMenu = function()
{
	var _opts = global.shop.BuildSellOptions();
	with (obj_menu) subMenu(_opts);
}

OpenMainMenu = function()
{
	var _mainOptions =
	[
		["Buy",   OpenBuyMenu,  -1, true],
		["Sell",  OpenSellMenu, -1, true],
		["Talk",  OpenTalkMenu, -1, true],
		["Leave", LeaveShop,    -1, true]
	];
	
	Menu(x - 118, y - 20, _mainOptions, , 75, 90);
}

OpenMainMenu();
