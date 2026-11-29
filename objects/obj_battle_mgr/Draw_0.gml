draw_sprite_tiled(battleBack, image_index/40, x, y);

var _unitWithCurrentTurn = noone;
if (instance_exists(unitTurnOrder[turn])) _unitWithCurrentTurn = unitTurnOrder[turn].id;

for (var i = 0; i < array_length(unitRenderOrder); i++)
{
	if (!instance_exists(unitRenderOrder[i])) continue;
	with (unitRenderOrder[i])
	{
		draw_self();
	}
}

draw_sprite_ext(spr_textbox, 0, x+82, y+100, 3, 3.1, 0, c_white, 1);

#macro COLUMN_ENEMY 30
#macro COLUMN_NAME 90
#macro COLUMN_HP 90
#macro COLUMN_MP 90

draw_set_font(fnt_cool);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_colour(c_gray);

draw_text(x+COLUMN_HP+8, y+114, "H P");
draw_text(x+COLUMN_MP+7, y+129, "M P");

for (var i = 0; i < array_length(partyUnits); i++)
{
	draw_set_font(fnt_top);
	draw_set_halign(fa_left);
	draw_set_color(c_white);
	var _char = partyUnits[i];
	if (_char.id == _unitWithCurrentTurn) && (battleResult == "") draw_set_color(c_yellow);
	if (_char.hp <= 0) draw_set_color(c_red);
	draw_text(x+COLUMN_NAME, y+100+(i*10), _char.name);
	
	draw_set_halign(fa_right);

	draw_set_color(c_white);
	if (_char.hp < (_char.hpMax * 0.5)) draw_set_color(c_orange);
	if (_char.hp <= 0) draw_set_color(c_red);
	draw_text(x+COLUMN_HP+34, y+115+(i*10), string(_char.hp) + "/" + string(_char.hpMax));

	draw_set_color(c_white);
	if (_char.sanity < (_char.maxSanity * 0.5)) draw_set_color(c_orange);
	if (_char.hp <= 0) draw_set_color(c_red);
	draw_text(x+COLUMN_MP+34, y+130+(i*12), string(_char.sanity) + "/" + string(_char.maxSanity));

	draw_set_color(c_white);
}

if (cursor.active)
{
	with (cursor)
	{
		if (activeTarget != noone)
		{
			if (!is_array(activeTarget))
			{
				draw_sprite(spr_npc, 0, activeTarget.x, activeTarget.y);
			}
			else
			{
				draw_set_alpha(sin(get_timer()/50000)+1);
				for (var i = 0; i < array_length(activeTarget); i++)
				{
					draw_sprite(spr_npc, 0, activeTarget[i].x, activeTarget[i].y);
				}
				draw_set_alpha(1.0);
			}
		}
	}
}

if (battleText != "")
{
	draw_set_font(fnt_top);
	var _w = string_width(battleText) + 20;
	draw_sprite_stretched(spr_textbox, 0, x+160-(_w*0.5), y+5, _w, 25);
	draw_set_halign(fa_center);
	draw_set_color(c_white);
	draw_text(x+160, y+10, battleText);
}

if (battleResult != "")
{
	draw_set_font(fnt_top);
	draw_set_valign(fa_top);
	draw_set_halign(fa_center);

	// size the panel to fit the text
	var _lineH = 12;
	var _textW = 0;
	var _textH = 0;
	for (var i = 0; i < array_length(resultLines); i++)
	{
		_textW = max(_textW, string_width(resultLines[i].text));
		_textH += _lineH + resultLines[i].gap;
	}

	var _panelW = max(80, _textW + 24);
	var _panelH = 8 + _textH + 22;                // top pad + text + room for "Press Enter"
	var _panelX = x + 107 - _panelW * 0.5;
	var _startY = y + camera_get_view_height(view_camera[0]) + 10;   // just below the screen
	var _endY   = y + 90 - _panelH * 0.5;                            // resting spot
	var _panelY = lerp(_startY, _endY, resultProgress);

	draw_sprite_stretched(spr_textbox, 0, _panelX, _panelY, _panelW, _panelH);

	// lines are left-aligned inside the panel so stat rows line up
	draw_set_halign(fa_left);
	var _ty = _panelY + 8;
	for (var i = 0; i < array_length(resultLines); i++)
	{
		draw_set_color(resultLines[i].color);
		draw_text(_panelX + 12, _ty, resultLines[i].text);
		_ty += _lineH + resultLines[i].gap;
	}

	draw_set_halign(fa_center);
	if (resultTimer > 45) && ((current_time div 500) mod 2 == 0)
	{
		draw_set_color(c_gray);
		draw_text(x+107, _panelY + _panelH - 16, "Press E");
	}

	draw_set_halign(fa_left);
	draw_set_color(c_white);
}


if (transitionProgress > 0)
{
	var _tw = camera_get_view_width(view_camera[0]);
	var _th = camera_get_view_height(view_camera[0]);
	var _strips = 80;
	var _stripH = ceil(_th / _strips);
	
	draw_set_alpha(1);
	draw_set_color(c_black);
	for (var i = 0; i < _strips; i++)
	{
		var _p = clamp(transitionProgress * 1.5 - (i / _strips) * 0.5, 0, 1);
		var _barW = ceil(_tw * _p);
		var _bx = (i mod 2 == 0) ? x : x + _tw - _barW;
		draw_rectangle(_bx, y + i * _stripH, _bx + _barW, y + (i + 1) * _stripH, false);
	}
	draw_set_color(c_white);
}