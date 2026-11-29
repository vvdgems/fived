if (application_surface_is_enabled() && surface_exists(application_surface))
{
	backdrop = sprite_create_from_surface(application_surface, 0, 0, surface_get_width(application_surface), surface_get_height(application_surface), false, false, 0, 0);
}
else
{
	backdrop = -1;
}

instance_deactivate_all(true);

lineH = 12;
screen = "main";
mode = "item";
commands = ["Items", "Magic", "Close"];
hover = 0;
member = 0;
entries = [];
listHover = 0;
listScroll = 0;
targetHover = 0;
pending = undefined;
message = "";
messageTimer = 0;
openGrace = 2;
closing = 0;

InputUp      = function() { return keyboard_check_pressed(vk_up); }
InputDown    = function() { return keyboard_check_pressed(vk_down); }
InputLeft    = function() { return keyboard_check_pressed(vk_left); }
InputRight   = function() { return keyboard_check_pressed(vk_right); }
InputConfirm = function() { return keyboard_check_pressed(vk_enter) || keyboard_check_pressed(ord("Z")); }
InputCancel  = function() { return keyboard_check_pressed(vk_escape) || keyboard_check_pressed(ord("X")) || keyboard_check_pressed(vk_backspace); }
InputClose   = function() { return keyboard_check_pressed(ord("Q")); }

UpdateLayout = function()
{
	vx = camera_get_view_x(view_camera[0]);
	vy = camera_get_view_y(view_camera[0]);
	vw = camera_get_view_width(view_camera[0]);
	vh = camera_get_view_height(view_camera[0]);
	pad = 6;
	cmdX = vx+pad;
	cmdY = vy+pad;
	cmdW = 68;
	cmdH = array_length(commands) * lineH + 14;
	goldY = cmdY + cmdH + 4;
	goldH = 40;
	rx = cmdX + cmdW + pad;
	ry = vy + pad;
	rw = vx + vw - pad - rx;
	rh = vh - pad * 2;
	descH = 38;
	listTop = ry + lineH + 12;
	visibleRows = max(1, (ry + rh - descH - 10 - listTop) div lineH);
}

ShowMessage = function(_text)
{
	message = _text;
	messageTimer = 120;
}

CloseMenu = function()
{
	closing = 2;
}

DrawBar = function(_x, _y, _w, _h, _value, _max, _color)
{
	draw_set_color(c_black);
	draw_rectangle(_x, _y, _x + _w, _y + _h, false);
	var _fill = (_max > 0) ? floor(_w * clamp(_value / _max, 0, 1)) : 0;
	if (_fill > 0)
	{
		draw_set_color(_color);
		draw_rectangle(_x, _y, _x + _fill, _y + _h, false);
	}
	draw_set_color(c_gray);
	draw_rectangle(_x, _y, _x + _w, _y + _h, true);
	draw_set_color(c_white);
}

BuildItemList = function()
{
	entries = [];
	for (var i = 0; i < array_length(global.inventory); i++)
	{
		var _slot = global.inventory[i];
		var _item = global.itemLibrary[$ _slot.key];
		array_push(entries, {
			kind: "item",
			key: _slot.key,
			label: _item.name,
			right: "x" + string(_slot.count),
			enabled: _item.usableInMenu,
			description: _item.description,
			reason: "That can't be used here."
		});
	}
}

BuildMagicList = function()
{
	entries = [];
	var _caster = global.player[member];
	for (var i = 0; i < array_length(_caster.actions); i++)
	{
		var _a = _caster.actions[i];
		if (is_undefined(_a[$ "subMenu"]) || _a.subMenu == -1) continue;
		var _cost = is_undefined(_a[$ "mpCost"]) ? 0 : _a.mpCost;
		var _hasField = !is_undefined(_a[$ "menuFunc"]);
		var _desc = is_undefined(_a[$ "menuDescription"]) ? string_ext(_a.description, [_caster.name]) : _a.menuDescription;
		array_push(entries, {
			kind: "spell",
			action: _a,
			cost: _cost,
			label: _a.name,
			right: string(_cost) + " MP",
			enabled: _hasField && (_caster.sanity >= _cost),
			description: _desc,
			reason: _hasField ? "Not enough MP." : "Can only be used in battle."
		});
	}
}

RebuildList = function()
{
	if (mode == "item") BuildItemList(); else BuildMagicList();
	listHover = clamp(listHover, 0, max(0, array_length(entries) - 1));
}

OpenList = function(_mode)
{
	mode = _mode;
	listHover = 0;
	listScroll = 0;
	RebuildList();
	screen = "list";
}

UpdateMain = function()
{
	var _count = array_length(commands);
	if (InputUp())   hover = (hover - 1 + _count) mod _count;
	if (InputDown()) hover = (hover + 1) mod _count;

	var _party = array_length(global.player);
	if (_party > 1)
	{
		if (InputLeft())  member = (member - 1 + _party) mod _party;
		if (InputRight()) member = (member + 1) mod _party;
	}

	if (InputCancel())
	{
		CloseMenu();
		return;
	}

	if (InputConfirm())
	{
		switch (commands[hover])
		{
			case "Items": OpenList("item"); break;
			case "Magic": OpenList("spell"); break;
			case "Close": CloseMenu(); break;
		}
	}
}

UpdateList = function()
{
	var _count = array_length(entries);

	if (_count > 0)
	{
		if (InputUp())   listHover = (listHover - 1 + _count) mod _count;
		if (InputDown()) listHover = (listHover + 1) mod _count;
	}

	var _party = array_length(global.player);
	if (mode == "spell" && _party > 1)
	{
		if (InputLeft())
		{
			member = (member - 1 + _party) mod _party;
			listHover = 0;
			listScroll = 0;
			RebuildList();
			return;
		}
		if (InputRight())
		{
			member = (member + 1) mod _party;
			listHover = 0;
			listScroll = 0;
			RebuildList();
			return;
		}
	}

	listScroll = clamp(listScroll, max(0, listHover - visibleRows + 1), min(listHover, max(0, _count - visibleRows)));

	if (InputCancel())
	{
		message = "";
		messageTimer = 0;
		screen = "main";
		return;
	}

	if (InputConfirm() && _count > 0)
	{
		var _entry = entries[listHover];
		if (_entry.enabled)
		{
			pending = _entry;
			targetHover = member;
			screen = "target";
		}
		else
		{
			ShowMessage(_entry.reason);
		}
	}
}

UpdateTarget = function()
{
	var _party = array_length(global.player);
	if (InputUp())   targetHover = (targetHover - 1 + _party) mod _party;
	if (InputDown()) targetHover = (targetHover + 1) mod _party;

	if (InputCancel())
	{
		screen = "list";
		return;
	}

	if (InputConfirm())
	{
		var _target = global.player[targetHover];
		var _result = undefined;

		if (pending.kind == "item")
		{
			var _item = global.itemLibrary[$ pending.key];
			_result = _item.func(_target);
			if (!is_undefined(_result)) InventoryRemove(pending.key);
		}
		else
		{
			var _caster = global.player[member];
			_result = pending.action.menuFunc(_caster, _target);
			if (!is_undefined(_result)) _caster.sanity -= pending.cost;
		}

		ShowMessage(is_undefined(_result) ? "It would have no effect." : _result);
		RebuildList();
		screen = "list";
	}
}

blurSurf = -1;
blurRadius = 3;
blurPasses = 2;
boxBorder = 5;

DrawBox = function(_x, _y, _w, _h)
{
	draw_sprite_stretched(spr_textbox, 0, floor(_x), floor(_y), max(16, floor(_w)), max(16, floor(_h)));
}

BuildBlur = function()
{
	var _w = sprite_get_width(backdrop);
	var _h = sprite_get_height(backdrop);
	var _r = max(1, round(blurRadius * _w / vw));
	var _src = surface_create(_w, _h);
	var _dst = surface_create(_w, _h);

	surface_set_target(_src);
	draw_clear_alpha(c_black, 1);
	gpu_set_blendenable(false);
	draw_sprite(backdrop, 0, 0, 0);
	gpu_set_blendenable(true);
	gpu_set_colorwriteenable(false, false, false, true);
	draw_set_color(c_white);
	draw_set_alpha(1);
	draw_rectangle(0, 0, _w, _h, false);
	gpu_set_colorwriteenable(true, true, true, true);
	surface_reset_target();

	for (var p = 0; p < blurPasses * 2; p++)
	{
		var _horizontal = (p mod 2 == 0);
		var _k = 0;

		surface_set_target(_dst);
		draw_clear_alpha(c_black, 0);
		for (var o = 0; o <= _r; o++)
		{
			for (var s = -1; s <= 1; s += 2)
			{
				if (o == 0 && s == 1) continue;
				var _off = o * s;
				draw_surface_ext(_src, _horizontal ? _off : 0, _horizontal ? 0 : _off, 1, 1, 0, c_white, 1 / (_k + 1));
				_k++;
			}
		}
		surface_reset_target();

		var _tmp = _src;
		_src = _dst;
		_dst = _tmp;
	}

	surface_free(_dst);
	blurSurf = _src;
}


UpdateLayout();
