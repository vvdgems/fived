instance_deactivate_all(true);

units = [];
turn = 0;
unitTurnOrder = [];
unitRenderOrder = [];

cursor =
{
	activeUser: noone,
	activeTarget: noone,
	activeAction: -1,
	targetSide: -1,
	targetIndex: 0,
	targetAll: false,
	confirmDelay: 0,
	active: false
};

turnCount = 0;
roundCount = 0;
battleWaitTimeFrames = 30;
battleWaitTimeRemaining = 0;
battleText = "";
currentUser = noone;
currentAction = -1;
currentTargets = noone;

resultLines = [];
statLabels = { hpMax: "Max HP", maxSanity: "Max MP", strength: "Strength" };

transitionProgress = 1;
transitionTarget   = 0;
transitionSpeed    = 0.025;

battleResult   = "";
resultProgress = 0;
resultTimer    = 0;
rewardXP       = 0;
rewardGold     = 0;

partyResults = [];

function BattleClearGuard(_unit)
{
	if (variable_instance_exists(_unit, "defending")) _unit.defending = false;
}

for (var i = 0; i < array_length(enemies); i++)
{
	if (variable_struct_exists(enemies[i], "xpValue"))   rewardXP   += enemies[i].xpValue;
	if (variable_struct_exists(enemies[i], "goldValue")) rewardGold += enemies[i].goldValue;
}

for (var i = 0; i < array_length(enemies); i++)
{
	enemyUnits[i] = instance_create_depth(x+80+(i*71), y+68, depth-10, obj_battle_unit_enemy, enemies[i]);
	array_push(units, enemyUnits[i]);
}

for (var i = 0; i < array_length(global.player); i++)
{
	partyUnits[i] = instance_create_depth(x+106.5+(i*20), y+96, depth-10, obj_battle_unit_player, global.player[i]);
	array_push(units, partyUnits[i]);
}

unitTurnOrder = array_shuffle(units);

InputConfirm = function()
{
	return keyboard_check_pressed(vk_enter) || keyboard_check_pressed(ord("E"));
}

CountAlive = function(_array)
{
	var _n = 0;
	for (var i = 0; i < array_length(_array); i++)
	{
		if (instance_exists(_array[i])) && (_array[i].hp > 0) _n++;
	}
	return _n;
}

RefreshRenderOrder = function()
{
	unitRenderOrder = [];
	array_copy(unitRenderOrder, 0, units, 0, array_length(units));
	array_sort(unitRenderOrder, function(_1, _2)
	{
		return _1.y - _2.y;
	});
}
RefreshRenderOrder();

AddResultLine = function(_text, _color = c_white, _gap = 0)
{
	array_push(resultLines, { text: _text, color: _color, gap: _gap });
}

BuildResultLines = function()
{
	resultLines = [];

	if (battleResult == "victory")
	{
		AddResultLine("VICTORY!", c_yellow, 6);
		AddResultLine("Gold +" + string(rewardGold), c_white, 4);

		for (var i = 0; i < array_length(partyResults); i++)
		{
			var _r = partyResults[i];
			AddResultLine(_r.name + "  EXP +" + string(_r.xp));

			for (var l = 0; l < array_length(_r.levels); l++)
			{
				var _lv = _r.levels[l];
				AddResultLine("LEVEL UP!  Lv " + string(_lv.level), c_yellow);

				var _names = struct_get_names(_lv.stats);
				for (var s = 0; s < array_length(_names); s++)
				{
					var _key = _names[s];
					var _label = is_undefined(statLabels[$ _key]) ? _key : statLabels[$ _key];
					AddResultLine("  " + _label + " +" + string(_lv.stats[$ _key]), c_lime);
				}

				for (var k = 0; k < array_length(_lv.skills); k++)
				{
					AddResultLine("  Learned " + global.actionLibrary[$ _lv.skills[k]].name + "!", c_aqua);
				}
			}
		}
	}
	else
	{
		AddResultLine("DEFEATED...", c_red);
	}
}

GrantRewards = function()
{
	partyResults = [];

	for (var i = 0; i < array_length(global.player); i++)
	{
		var _char = global.player[i];
		var _unit = partyUnits[i];

		if (instance_exists(_unit))
		{
			_char.hp     = max(1, _unit.hp);
			_char.sanity = _unit.sanity;
		}
		else _char.hp = 1;

		var _xp = 0;
		for (var j = 0; j < array_length(enemies); j++)
		{
			var _e     = enemies[j];
			var _base  = is_undefined(_e[$ "xpValue"]) ? 0 : _e.xpValue;
			var _eLvl  = is_undefined(_e[$ "level"])   ? 1 : _e.level;
			_xp += ScaleXP(_base, _eLvl, _char.level);
		}

		var _levels = give_xp(_char, _xp);

		array_push(partyResults, {
			name:     _char.name,
			xp:       _xp,
			levels:   _levels,
			newLevel: _char.level
		});
	}

	global.gold += rewardGold;
}

function BattleStateStart()
{
	transitionTarget = 0;
	if (transitionProgress <= 0) battleState = BattleStateSelectAction;
}

function BattleStateSelectAction()
{
    if (!instance_exists(obj_menu))
    {
        var _unit = unitTurnOrder[turn];

        if (!instance_exists(_unit)) || (_unit.hp <= 0)
        {
            battleState = BattleStateVictoryCheck;
            exit;
        }

        BattleClearGuard(_unit);

        if (_unit.object_index == obj_battle_unit_player)
        {
			var _menuOptions = [];
			var _subMenus = {};
			
			var _actionList = _unit.actions;
			
			for (var i = 0; i < array_length(_actionList); i++)
			{
				var _action = _actionList[i];
				var _available = true;
				var _nameAndCount = _action.name;
				
				if (_action.subMenu == -1)
				{
					array_push(_menuOptions, [_nameAndCount, menuSelectAction, [_unit, _action], _available]);
				}
				else
				{
					if (is_undefined(_subMenus[$ _action.subMenu]))
					{
						variable_struct_set(_subMenus, _action.subMenu, [[_nameAndCount, menuSelectAction, [_unit, _action], _available]]);
					}
					else
					{
						array_push(_subMenus[$ _action.subMenu], [_nameAndCount, menuSelectAction, [_unit, _action], _available]);
					}
				}
			}
			
			var _subMenusArray = variable_struct_get_names(_subMenus);
			for (var i = 0; i < array_length(_subMenusArray); i++)
			{
				array_push(_subMenus[$ _subMenusArray[i]], ["Back", menuGoBack, -1, true]);
				array_push(_menuOptions, [_subMenusArray[i], subMenu, [_subMenus[$ _subMenusArray[i]]], true]);
			}
			
			Menu(x+10, y+10, _menuOptions, , 74, 60);
		}
		else
		{
			var _enemyAction = _unit.AIscript();
			if (_enemyAction != -1) BeginAction(_unit.id, _enemyAction[0], _enemyAction[1]);
		}
	}
}

function BeginAction(_user, _action, _targets)
{
	currentUser = _user;
	currentAction = _action;
	currentTargets = _targets;
	if (!is_array(currentTargets)) currentTargets = [currentTargets];
	battleWaitTimeRemaining = _action[$ "waitFrames"] ?? battleWaitTimeFrames;
	with (_user)
	{
		acting = true;
		if (!is_undefined(_action[$ "userAnimation"])) && (!is_undefined(_user.sprites[$ _action.userAnimation]))
		{
			sprite_index = sprites[$ _action.userAnimation];
			image_index = 0;
		}
	}
	battleState = BattleStatePerformAction;
}

function BattleStatePerformAction()
{
	if (currentUser.acting)
	{
		if (currentUser.image_index >= currentUser.image_number - 1)
		{
			with (currentUser)
			{
				sprite_index = sprites.idle;
				image_index = 0;
				acting = false;
			}
			
			if (variable_struct_exists(currentAction, "effectSprite"))
			{
				if ((currentAction.effectOnTarget == MODE.ALWAYS) || ((currentAction.effectOnTarget == MODE.VARIES) && (array_length(currentTargets) <= 1)))
				{
					for (var i = 0; i < array_length(currentTargets); i++)
					{
						instance_create_depth(currentTargets[i].x, currentTargets[i].y, currentTargets[i].depth-100, obj_battle_effect, {sprite_index : currentAction.effectSprite});
					}
				}
				else
				{
					var _effectSprite = currentAction.effectSprite;
					if (variable_struct_exists(currentAction, "effectSpriteNoTarget")) _effectSprite = currentAction.effectSpriteNoTarget;
					instance_create_depth(x, y, depth-1000, obj_battle_effect, {sprite_index : _effectSprite});
				}
			}
			currentAction.func(currentUser, currentTargets);
		}
	}
	else
	{
		if (!instance_exists(obj_battle_effect))
		{
			battleWaitTimeRemaining--;
			if (battleWaitTimeRemaining == 0)
			{
				battleState = BattleStateVictoryCheck;
			}
		}
	}
}

function BattleStateVictoryCheck()
{
	if (CountAlive(enemyUnits) <= 0)
	{
		battleResult = "victory";
		resultTimer = 0;
		battleText = "";
		GrantRewards();
		BuildResultLines();
		battleState = BattleStateResult;
	}
	else if (CountAlive(partyUnits) <= 0)
	{
		battleResult = "defeat";
		resultTimer = 0;
		battleText = "";
		BuildResultLines();
		battleState = BattleStateResult;
	}
	else
	{
		battleState = BattleStateTurnProgression;
	}
}

function BattleStateTurnProgression()
{
	battleText = "";
	turnCount++;
	turn++;
	if (turn > array_length(unitTurnOrder) - 1)
	{
		turn = 0;
		roundCount++;
	}
	battleState = BattleStateSelectAction;
}

function BattleStateResult()
{
	resultTimer++;
	resultProgress = lerp(resultProgress, 1, 0.15);
	
	if (resultTimer > 45) && (InputConfirm())
	{
		battleState = BattleStateEnd;
	}
}

function BattleStateEnd()
{
	transitionTarget = 1;
	
	if (transitionProgress >= 1)
	{
		var _creator = variable_instance_exists(id, "creator") ? creator : noone;
		var _result  = battleResult;
		
		global.lastBattle = {
			result: _result,
			gold:   (_result == "victory") ? rewardGold : 0,
			party:  partyResults,
			rounds: roundCount
		};
		
		instance_destroy(obj_battle_unit_enemy);
		instance_destroy(obj_battle_unit_player);
		instance_destroy(obj_battle_effect);
		instance_activate_all();
		
		if (_result == "victory") && (instance_exists(_creator)) instance_destroy(_creator);
		
		instance_destroy();
	}
}

battleState = BattleStateStart;
