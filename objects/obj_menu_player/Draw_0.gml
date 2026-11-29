UpdateLayout();

if (backdrop != -1 && !surface_exists(blurSurf)) BuildBlur();

if (surface_exists(blurSurf))
{
	draw_surface_stretched(blurSurf, vx, vy, vw, vh);
}
else
{
	draw_set_color(c_black);
	draw_rectangle(vx, vy, vx + vw, vy + vh, false);
}
draw_set_alpha(1);

draw_set_font(fnt_top);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

DrawBox(cmdX, cmdY, cmdW, cmdH);
for (var i = 0; i < array_length(commands); i++)
{
	var _hot = (i == hover);
	draw_set_color(_hot ? c_yellow : c_white);
	var _prefix = (_hot && screen == "main") ? "> " : "  ";
	draw_text(cmdX + 10, cmdY+ 2 + i * lineH, _prefix + commands[i]);
}

DrawBox(cmdX, goldY, cmdW, goldH);
draw_set_color(c_gray);
draw_text(cmdX + 10, goldY + 5, "Gold");
draw_set_color(c_yellow);
draw_text(cmdX + 10, goldY + 5 + lineH, string(global.gold));

var _hints = ["Z  Select", "X  Back", "Q  Close"];
for (var i = 0; i < 3; i++)
{
	var _hy = vy + vh - pad - lineH * (3 - i);
	draw_set_color(c_black);
	draw_text(cmdX + 5, _hy + 1, _hints[i]);
	draw_set_color(c_ltgray);
	draw_text(cmdX + 4, _hy, _hints[i]);
}

DrawBox(rx, ry, rw, rh);

var _partyCount = array_length(global.player);

if (screen == "main")
{
	var _spr = spr_player_down;
	var _c = global.player[member];
	var _boxW = 44;
	var _boxH = 52;
	var _s = max(1, floor(min(_boxW / sprite_get_width(_spr), _boxH / sprite_get_height(_spr))));
	var _sx = rx + 8 + (_boxW - sprite_get_width(_spr) * _s) * 0.5 + sprite_get_xoffset(_spr) * _s;
	var _sy = ry + 8 + (_boxH - sprite_get_height(_spr) * _s) * 0.5 + sprite_get_yoffset(_spr) * _s;
	draw_sprite_ext(_spr, 0, _sx, _sy, _s, _s, 0, c_white, 1);

	var _ix = rx + _boxW + 16;
	var _re = rx + rw - 8;
	var _barW = _re - _ix;
	var _need = xp_needed(_c.level);
	var _maxed = (_c.level >= MAX_LEVEL);

	draw_set_color(c_white);
	draw_text(_ix-50, ry + 8, _c.name);
	draw_set_halign(fa_right);
	draw_set_color(c_yellow);
	draw_text(_re, ry + 8, "Lv " + string(_c.level));

	var _hpColor = c_lime;
	if (_c.hp < _c.hpMax * 0.5) _hpColor = c_orange;
	if (_c.hp <= _c.hpMax * 0.25) _hpColor = c_red;
	
	DrawBar(_ix, ry + 36, _barW, 3, _c.hp, _c.hpMax, _hpColor);
	DrawBar(_ix, ry + 53, _barW, 3, _c.sanity, _c.maxSanity, c_aqua);
	DrawBar(_ix, ry + 82, _barW, 3, _maxed ? 1 : _c.xp, _maxed ? 1 : _need, c_fuchsia);

	draw_set_color(c_white);
	draw_text(_re, ry + 22, string(_c.hp) + "/" + string(_c.hpMax));
	draw_text(_re, ry + 39, string(_c.sanity) + "/" + string(_c.maxSanity));
	draw_text(_re, ry + 56, string(_c.strength));
	draw_text(_re, ry + 68, _maxed ? "MAX" : string(_c.xp) + "/" + string(_need));
	draw_set_halign(fa_left);
	
	draw_set_color(c_gray);
	draw_text(_ix, ry + 22, "HP");
	draw_text(_ix, ry + 39, "MP");
	draw_text(_ix, ry + 56, "ATK");
	draw_text(_ix, ry + 68, "EXP");

	var _skills = "";
	for (var i = 0; i < array_length(_c.actions); i++)
	{
		if (i > 0) _skills += ", ";
		_skills += _c.actions[i].name;
	}
	draw_set_color(c_gray);
	draw_text(rx + 8, ry + 90, "Skills");
	draw_set_color(c_white);
	draw_text_ext(rx + 8, ry + 90 + lineH, _skills, lineH - 2, rw - 16);

	if (_partyCount > 1)
	{
		draw_set_halign(fa_center);
		draw_set_color(c_gray);
		draw_text(rx + rw * 0.5, ry + rh - lineH - 4, "<  " + string(member + 1) + "/" + string(_partyCount) + "  >");
		draw_set_halign(fa_left);
	}
}
else
{
	draw_set_color(c_yellow);
	if (mode == "item")
	{
		draw_text(rx + 8, ry + 6, "Items");
	}
	else
	{
		var _caster = global.player[member];
		draw_text(rx + 8, ry + 6, "Magic");
		draw_set_halign(fa_right);
		draw_set_color(c_white);
		draw_text(rx + rw - 8, ry + 6, string(_caster.sanity) + "/" + string(_caster.maxSanity) + " MP");
		draw_set_halign(fa_left);
	}

	if (screen == "list")
	{
		var _count = array_length(entries);
		for (var i = 0; i < visibleRows; i++)
		{
			var _idx = listScroll + i;
			if (_idx >= _count) break;
			var _e = entries[_idx];
			var _ey = listTop + i * lineH;
			var _on = (_idx == listHover);
			if (_e.enabled) draw_set_color(_on ? c_yellow : c_white);
			else draw_set_color(_on ? c_olive : c_gray);
			draw_text(rx + 8, _ey, (_on ? "> " : "  ") + _e.label);
			draw_set_halign(fa_right);
			draw_text(rx + rw - 18, _ey, _e.right);
			draw_set_halign(fa_left);
		}

		if (_count == 0)
		{
			draw_set_color(c_gray);
			draw_text(rx + 8, listTop, "Nothing here.");
		}

		draw_set_color(c_gray);
		if (listScroll > 0) draw_text(rx + rw - 14, listTop, "^");
		if (listScroll + visibleRows < _count) draw_text(rx + rw - 14, listTop + (visibleRows - 1) * lineH, "v");
	}
	else
	{
		for (var i = 0; i < _partyCount; i++)
		{
			var _p = global.player[i];
			var _ey = listTop + i * lineH;
			var _on = (i == targetHover);
			draw_set_color(_on ? c_yellow : c_white);
			draw_text(rx + 8, _ey, (_on ? "> " : "  ") + _p.name);
			draw_set_halign(fa_left);
		}
	}

	var _dy = ry + rh - descH - 4;
	DrawBox(rx + 4, _dy, rw - 8, descH);
	var _text = message;
	if (_text == "" && screen == "list" && array_length(entries) > 0) _text = entries[listHover].description;
	if (_text == "" && screen == "target") _text = "Use on who?";
	draw_set_color(message != "" ? c_aqua : c_white);
	draw_text_ext(rx + 12, _dy + 6, _text, lineH - 2, rw - 24);
}

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);
