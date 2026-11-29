#macro MAX_LEVEL 20

function xp_needed(_level) {
    return floor(20 * power(_level, 1.5));
}

function give_xp(_char, _amount) {
    _char.xp += _amount;
    var _gains = [];

    while (_char.level < MAX_LEVEL && _char.xp >= xp_needed(_char.level)) {
        _char.xp -= xp_needed(_char.level);
        array_push(_gains, level_up(_char));
    }

    if (_char.level >= MAX_LEVEL) _char.xp = 0;
    return _gains;
}

function level_up(_char) {
    _char.level++;
    var _summary = { level: _char.level, stats: {}, skills: [] };

    var _stats = struct_get_names(_char.growth);
    for (var i = 0; i < array_length(_stats); i++) {
        var _stat = _stats[i];
        var _gain = _char.growth[$ _stat];
        _char[$ _stat] += _gain;
        _summary.stats[$ _stat] = _gain;
    }

    _char.hp = _char.hpMax;
    _char.sanity = _char.maxSanity;

    for (var i = 0; i < array_length(_char.unlocks); i++) {
        var _u = _char.unlocks[i];
        if (_u.level == _char.level) {
            array_push(_char.actions, global.actionLibrary[$ _u.skill]);
            array_push(_summary.skills, _u.skill);
        }
    }

    return _summary;
}
function ScaleXP(_baseXP, _enemyLevel, _charLevel)
{
	var _mult = clamp(1 + (_enemyLevel - _charLevel) * 0.1, 0.25, 2);
	return max(1, round(_baseXP * _mult));
}

