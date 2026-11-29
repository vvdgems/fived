function new_encounter(_enemies,_bg){
	instance_create_depth
	(
		camera_get_view_x(view_camera[0]),
		camera_get_view_y(view_camera[0]),
		-999,
		obj_battle_mgr,
		{enemies: _enemies, creator: id, battleBack: _bg}
	)
}

function BattleChangeHP(_target, _amount, _AliveDeadOrNeither = 0)
{
	var _failed = false;
	if (_AliveDeadOrNeither == 0) && (_target.hp <= 0) _failed = true;
	if (_AliveDeadOrNeither == 1) && (_target.hp > 0) _failed = true;

	if (!_failed && _amount < 0 && variable_instance_exists(_target, "defending") && _target.defending)
	{
		_amount = min(-1, ceil(_amount * 0.5));
	}

	var _col = c_white;
	if (_amount > 0) _col = c_lime;
	if (_failed)
	{
		_col = c_white;
		_amount = "failed";
	}

	instance_create_depth
	(
		_target.x,
		_target.y,
		_target.depth - 1,
		obj_battle_floating_text,
		{ font: fnt_text, col: _col, text: string(_amount) }
	);

	if (!_failed) _target.hp = clamp(_target.hp + _amount, 0, _target.hpMax);
}

function BattleChangeMP(_target, _amount, _silent = false)
{
    var _failed = (_target.sanity <= 0);
    var _col = c_white;
    var _displayText = string(_amount);
    
    if (_failed)
    {
        _displayText = "MISS";
    }
    else if (_amount > 0)
    {
        _col = c_lime;
    }
    if _silent = false
	{
		instance_create_depth(
	        _target.x,
	        _target.y,
	        _target.depth - 1,
	        obj_battle_floating_text,
	        {
	            font: fnt_text, 
	            col: _col, 
	            text: _displayText
	        }
	    );
	}

    if (!_failed)
    {
        _target.sanity = clamp(_target.sanity + _amount, 0, _target.maxSanity);
    }
}

function draw_self_ext(_w, _h)
{
	draw_sprite_ext(sprite_index,image_index,x,y,_w,_h,image_angle,image_blend,image_alpha);
}