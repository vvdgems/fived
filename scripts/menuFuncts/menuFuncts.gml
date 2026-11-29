// ============================================================
// scr_menu  -  replaces your existing Menu / subMenu / menuGoBack /
// menuSelectAction. Adds menuRefreshSize(), which recalculates how many
// rows are visible whenever the options list changes.
// ============================================================

function Menu(_x, _y, _options, _description = -1, _width = undefined, _height = undefined, _GUI = false)
{
	// Allow skipping the description with an empty argument
	if (_description == undefined) _description = -1;
	
	with (instance_create_depth(_x, _y, -99999, obj_menu))
	{
		options     = _options;
		description = _description;
		gui         = _GUI;
		
		// State (safe to set again even if obj_menu's Create already did)
		hover         = 0;
		subMenuLevel  = 0;
		optionsAbove  = [];
		scrollOffset  = 0;
		scrolling     = false;
		
		xmargin    = 36;
		ymargin    = 2;
		draw_set_font(fnt_inventory);
		heightLine = 12;
		
		var _optionsCount = array_length(_options);
		var _hasDesc      = (description != -1);
		
		// ---- Width ----
		if (_width == undefined)
		{
			width = 1;
			if (_hasDesc) width = max(width, string_width(_description));
			for (var i = 0; i < _optionsCount; i++)
			{
				width = max(width, string_width(_options[i][0]));
			}
			widthFull = width + xmargin * 2;
		}
		else
		{
			widthFull = _width;
		}
		
		// ---- Height ----
		fixedHeight = (_height != undefined);
		
		if (!fixedHeight)
		{
			height     = heightLine * (_optionsCount + _hasDesc);
			heightFull = height + ymargin * 2;
		}
		else
		{
			heightFull = _height;
		}
		
		// ---- Visible rows / scrolling ----
		menuRefreshSize();
	}
}

// Recalculates visibleOptionsMax and scrolling for the CURRENT options list.
// Call from inside obj_menu whenever options changes.
function menuRefreshSize()
{
	var _count     = array_length(options);
	var _descLines = (description != -1) ? 1 : 0;
	
	if (fixedHeight)
	{
		var _rows = max(1, (heightFull - ymargin * 2) div heightLine - _descLines);
		scrolling         = (_count > _rows);
		visibleOptionsMax = min(_count, _rows);
	}
	else
	{
		scrolling         = false;
		visibleOptionsMax = _count;
	}
	
	// Keep the scroll position valid
	scrollOffset = clamp(scrollOffset, 0, max(0, _count - visibleOptionsMax));
}

function subMenu(_options)
{
	optionsAbove[subMenuLevel] = options;
	subMenuLevel++;
	options      = _options;
	hover        = 0;
	scrollOffset = 0;
	menuRefreshSize();
}

function menuGoBack()
{
	subMenuLevel--;
	options      = optionsAbove[subMenuLevel];
	hover        = 0;
	scrollOffset = 0;
	menuRefreshSize();
}

function menuSelectAction(_user, _action)
{
	with (obj_menu) active = false;
	
	with (obj_battle_mgr)
	{
		if (_action.targetRequired)
		{
			with (cursor)
			{
				active       = true;
				activeAction = _action;
				targetAll    = _action.targetAll;
				if (targetAll == MODE.VARIES) targetAll = true;
				activeUser   = _user;
				
				if (_action.targetEnemyByDefault)
				{
					targetIndex  = 0;
					targetSide   = obj_battle_mgr.enemyUnits;
					activeTarget = obj_battle_mgr.enemyUnits[targetIndex];
				}
				else
				{
					targetSide   = obj_battle_mgr.partyUnits;
					activeTarget = activeUser;
					var _findSelf = function(_element)
					{
						return (_element == activeTarget);
					}
					targetIndex = array_find_index(obj_battle_mgr.partyUnits, _findSelf);
				}
			}
		}
		else
		{
			BeginAction(_user, _action, -1);
			with (obj_menu) instance_destroy();
		}
	}
}
