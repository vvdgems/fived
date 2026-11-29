global.menuLocked = false;
global.inventory = [];

function FieldRestore(_char, _stat, _amount)
{
	var _max = (_stat == "hp") ? _char.hpMax : _char.maxSanity;
	var _before = _char[$ _stat];
	_char[$ _stat] = clamp(_before + _amount, 0, _max);
	return _char[$ _stat] - _before;
}

function InventoryCount(_key)
{
	for (var i = 0; i < array_length(global.inventory); i++)
	{
		if (global.inventory[i].key == _key) return global.inventory[i].count;
	}
	return 0;
}

function InventoryAdd(_key, _count = 1)
{
	for (var i = 0; i < array_length(global.inventory); i++)
	{
		if (global.inventory[i].key == _key)
		{
			global.inventory[i].count += _count;
			return;
		}
	}
	array_push(global.inventory, { key: _key, count: _count });
}

function InventoryRemove(_key, _count = 1)
{
	for (var i = 0; i < array_length(global.inventory); i++)
	{
		if (global.inventory[i].key == _key)
		{
			if (global.inventory[i].count < _count) return false;
			global.inventory[i].count -= _count;
			if (global.inventory[i].count <= 0) array_delete(global.inventory, i, 1);
			return true;
		}
	}
	return false;
}

global.itemLibrary =
{
	dodecandy:
	{
		name: "DodecaCandy",
		description: "+40 Sanity",
		usableInMenu: true,
		func: function(_target)
		{
			if (_target.sanity >= _target.maxSanity) return undefined;
			var _amount = FieldRestore(_target, "sanity", 30);
			return _target.name + " recovered " + string(_amount) + " MP!";
		}
	},
	hotice:
	{
		name: "HotIce",
		description: "+20 Sanity",
		usableInMenu: true,
		func: function(_target)
		{
			if (_target.sanity >= _target.maxSanity) return undefined;
			var _amount = FieldRestore(_target, "sanity", 20);
			return _target.name + " recovered " + string(_amount) + " MP!";
		}
	},
	restowel:
	{
		name: "RestTowel",
		description: "???",
		usableInMenu: true,
		func: function(_target)
		{
			if (_target.hp >= _target.hpMax && _target.sanity >= _target.maxSanity) return undefined;
			FieldRestore(_target, "hp", -30);
			FieldRestore(_target, "sanity", 30);
			return _target.name + "... uh...?";
		}
	},
	oldboot:
	{
		name: "Old Boot",
		description: "Did someone want this?.",
		usableInMenu: false,
		func: function(_target)
		{
			return undefined;
		}
	}
};

InventoryAdd("dodecandy", 3);
InventoryAdd("hotice", 2);
InventoryAdd("restowel", 83493249239234);
InventoryAdd("oldboot", 1);
