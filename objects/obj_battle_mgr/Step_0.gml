transitionProgress += clamp(transitionTarget - transitionProgress, -transitionSpeed, transitionSpeed);
battleState();

//Cursor control
if (cursor.active)
{
    with (cursor)
    {
        //input
        var _keyUp = keyboard_check_pressed(ord("W"));
        var _keyDown = keyboard_check_pressed(ord("S"));
        var _keyLeft = keyboard_check_pressed(ord("A"));
        var _keyRight = keyboard_check_pressed(ord("D"));
        var _keyToggle = false;
        var _keyConfirm = false;
        var _keyCancel = false;
        confirmDelay++;
        if (confirmDelay > 1)
        {
            _keyConfirm = keyboard_check_pressed(ord("E"));
            _keyCancel = keyboard_check_pressed(ord("Q"));
            _keyToggle = keyboard_check_pressed(ord("R"));
        }
		var _moveH = _keyRight - _keyLeft;
		var _moveV = _keyDown - _keyUp;

		// Only allow switching to party units if the action permits it!
		if (_moveH == -1) 
		{
		    if (!variable_struct_exists(activeAction, "canTargetParty") || activeAction.canTargetParty == true)
		    {
		        targetSide = obj_battle_mgr.partyUnits;
		    }
		}

		if (_moveH == 1) 
		{
		    targetSide = obj_battle_mgr.enemyUnits;
		}

        //verify target list
        if (targetSide == obj_battle_mgr.enemyUnits)
        {
            targetSide = array_filter(targetSide, function(_element, _index)
            {
                return _element.hp > 0;
            });
        }

        //move between targets
        if (targetAll == false) //Single target mode
        {
            if (_moveV == 1) targetIndex++;
            if (_moveV == -1) targetIndex--;

            //wrap
            var _targets = array_length(targetSide);
            if (targetIndex < 0) targetIndex = _targets - 1;
            if (targetIndex > (_targets - 1)) targetIndex = 0;

            //identify target
            activeTarget = targetSide[targetIndex];

            //toggle all mode
            if (activeAction.targetAll == MODE.VARIES) && (_keyToggle) //switch to all mode
            {
                targetAll = true;
            }
        }
        else //target all mode
        {
            activeTarget = targetSide;
            if (activeAction.targetAll == MODE.VARIES) && (_keyToggle) //switch to single mode
            {
                targetAll = false;
            }
        }

        //Confirm action
        if (_keyConfirm)
        {
            with (obj_battle_mgr) BeginAction(cursor.activeUser, cursor.activeAction, cursor.activeTarget);
            with (obj_menu) instance_destroy();
            active = false;
            confirmDelay = 0;
        }

        //Cancel & return to menu
        if (_keyCancel) && (!_keyConfirm)
        {
            with (obj_menu) active = true;
            active = false;
            confirmDelay = 0;
        }
    }
}