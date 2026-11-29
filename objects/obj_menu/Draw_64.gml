if gui 
{
	// --- 1. ANIMATION PROGRESS ---
	var _targetProgress = menuOpen ? 1 : 0;
	menuProgress = lerp(menuProgress, _targetProgress, menuSpeed);

	// Snap to the ends so it doesn't creep forever
	if (abs(menuProgress - _targetProgress) < 0.001) menuProgress = _targetProgress;

	// Skip drawing entirely when hidden
	if (menuProgress <= 0.01) exit;

	// --- 2. POSITION (lerp between start and destination) ---
	var _drawX = lerp(menuStartX, menuEndX, menuProgress);
	var _drawY = lerp(menuStartY, menuEndY, menuProgress);

	// Optional 

	// --- 3. DRAW ---
	draw_sprite_stretched(spr_textbox, 0, _drawX, _drawY, widthFull, heightFull);
	draw_set_color(c_white);
	draw_set_font(fnt_top);
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);

	var _desc = !(description == -1);
	var _scrollPush = max(0, hover - (visibleOptionsMax - 1));

	for (l = 0; l < (visibleOptionsMax + _desc); l++)
	{
		if (l >= array_length(options)) break;
		draw_set_halign(fa_middle);
		draw_set_color(c_white);

		if (l == 0) && (_desc)
		{
			draw_text(_drawX + xmargin, _drawY + ymargin, description);
		}
		else
		{
			var _optionToShow = l - _desc + _scrollPush;
			var _str = options[_optionToShow][0];

			if (hover == _optionToShow - _desc)
			{
				draw_set_color(c_yellow);
			}
			if (options[_optionToShow][3] == false) draw_set_color(c_gray);

			draw_text(_drawX + xmargin, _drawY + ymargin + l * heightLine, _str);
		}
	}

	// Cursor
	draw_sprite(spr_arrow, 0, _drawX + xmargin + 8, _drawY + ymargin + ((hover - _scrollPush) * heightLine) + 7);

	// "More below" arrow
	if (visibleOptionsMax < array_length(options)) && (hover < array_length(options) - 1)
	{
		draw_sprite(spr_player_down, 0, _drawX + widthFull * 0.5, _drawY + heightFull - 7);
	}

	// Reset alpha if you used it
	// draw_set_alpha(1);
	
}