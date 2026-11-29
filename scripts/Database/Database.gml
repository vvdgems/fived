enum MODE
{
	NEVER = 0,
	ALWAYS = 1,
	VARIES = 2
}

global.actionLibrary =
{
	attack:
	{
		name: "Attack",
		description: "{0} attacks!",
		subMenu: -1,
		targetRequired: true,
		targetEnemyByDefault: true,
		canTargetParty: false,
		targetAll: MODE.NEVER,
		userAnimation: "attack",
		effectSprite: spr_boom,
		effectOnTarget: MODE.ALWAYS,
		func: function(_user, _targets)
		{
			var _damage = ceil(_user.strength + random_range(-_user.strength * 0.25, _user.strength * 0.25));
			BattleChangeHP(_targets[0], -_damage, 0);
			if (_user.sanity < _user.maxSanity)
			{
				BattleChangeMP(_user, 5, true);
			}
		}
	},

	defend:
	{
		name: "Defend",
		description: "{0} Stands Guard.",
		subMenu: -1,
		targetRequired: false,
		targetEnemyByDefault: false,
		canTargetParty: true,
		targetAll: MODE.NEVER,
		userAnimation: "attack",
		effectSprite: spr_dark_corner,
		effectOnTarget: MODE.ALWAYS,
		func: function(_user, _targets)
		{
			_user.defending = true;
		}
	},

	threttack:
	{
		name: "threttack",
		description: "uh oh..",
		subMenu: -1,
		targetRequired: true,
		targetEnemyByDefault: true,
		canTargetParty: false,
		targetAll: MODE.NEVER,
		userAnimation: "threttack",
		effectSprite: spr_boom,
		effectOnTarget: MODE.ALWAYS,
		waitFrames: 120,
		func: function(_user, _targets)
		{
			for (var i = 0; i < 3; i++)
			{
				var _hit = method({ user: _user, target: _targets[0] }, function()
				{
					if (!instance_exists(user) || !instance_exists(target)) exit;
					if (target.hp <= 0) exit;

					var _damage = ceil(user.strength + random_range(-user.strength * 0.25, user.strength * 0.25));
					BattleChangeHP(target, -_damage, 0);
				});

				call_later(i * 45, time_source_units_frames, _hit);
			}

			if (_user.sanity < _user.maxSanity)
			{
				BattleChangeMP(_user, 5, true);
			}
		}
	},

	confuspell:
	{
		name: "Confuspell",
		description: "{0} uses Confuspell!",
		subMenu: "Magic",
		mpCost: 50,
		targetRequired: true,
		targetEnemyByDefault: true,
		canTargetParty: false,
		targetAll: MODE.VARIES,
		userAnimation: "attack",
		effectSprite: spr_dark_corner,
		effectOnTarget: MODE.ALWAYS,
		func: function(_user, _targets)
		{
			if (!variable_instance_exists(_user, "confuspellUses")) _user.confuspellUses = 0;
			var _bonus = min(_user.confuspellUses, 10) * 5;

			for (var i = 0; i < array_length(_targets); i++)
			{
				var _damage = irandom_range(15, 20) + _bonus;
				if (array_length(_targets) > 1) _damage = ceil(_damage * 0.75);
				BattleChangeHP(_targets[i], -_damage);
			}

			_user.confuspellUses++;
		}
	},

	healing:
	{
		name: "Healing I",
		description: "Heals 20 HP.",
		subMenu: "Magic",
		mpCost: 10,
		targetRequired: false,
		targetEnemyByDefault: false,
		canTargetParty: true,
		targetAll: MODE.NEVER,
		userAnimation: "attack",
		effectSprite: spr_dark_corner,
		effectOnTarget: MODE.ALWAYS,
		func: function(_user, _targets)
		{
			BattleChangeHP(_user, 20);
			BattleChangeMP(_user, -10, true);
		}
	},

	healingt:
	{
		name: "Healing II",
		description: "Heals 40 HP.",
		subMenu: "Magic",
		mpCost: 20,
		targetRequired: false,
		targetEnemyByDefault: false,
		canTargetParty: true,
		targetAll: MODE.NEVER,
		userAnimation: "attack",
		effectSprite: spr_dark_corner,
		effectOnTarget: MODE.ALWAYS,
		func: function(_user, _targets)
		{
			BattleChangeHP(_user, 40);
			BattleChangeMP(_user, -20, true);
		}
	},
	
	dilemma_crush:
	{
	    name: "Crush",
	    description: "{0} distorts the space around you!",
	    subMenu: -1,
	    targetRequired: true,
	    targetEnemyByDefault: true,
	    canTargetParty: false,
	    targetAll: MODE.NEVER,
	    userAnimation: "attack",
	    effectSprite: spr_boom,
	    effectOnTarget: MODE.ALWAYS,
	    func: function(_user, _targets)
	    {
	        var _damage = ceil(_user.strength * 1.5 + random_range(-2, 3));
	        BattleChangeHP(_targets[0], -_damage, 0);
	    }
	},

	dilemma_glitch:
	{
	    name: "Glitch",
	    description: "{0} makes reality skip!",
	    subMenu: -1,
	    targetRequired: true,
	    targetEnemyByDefault: true,
	    canTargetParty: false,
	    targetAll: MODE.NEVER,
	    userAnimation: "attack",
	    effectSprite: spr_dark_corner,
	    effectOnTarget: MODE.ALWAYS,
	    func: function(_user, _targets)
	    {
	        var _damage = ceil(_user.strength * 0.8 + random_range(-2, 2));
	        BattleChangeHP(_targets[0], -_damage, 0);
	    }
	},

	dilemma_catastrophe:
	{
	    name: "Catastrophe",
	    description: "{0} unleashes a catastrophic wave!",
	    subMenu: -1,
	    targetRequired: true,
	    targetEnemyByDefault: true,
	    canTargetParty: false,
	    targetAll: MODE.ALWAYS,
	    userAnimation: "attack",
	    effectSprite: spr_boom,
	    effectOnTarget: MODE.ALWAYS,
	    func: function(_user, _targets)
	    {
	        for (var i = 0; i < array_length(_targets); i++)
	        {
	            if (_targets[i].hp <= 0) continue;

	            var _damage = ceil(_user.strength * 1.2 + random_range(-3, 3));
	            BattleChangeHP(_targets[i], -_damage, 0);
	        }
	    }
	},

	dilemma_reversal:
	{
	    name: "Reversal",
	    description: "{0} reverses the flow of the battle!",
	    subMenu: -1,
	    targetRequired: false,
	    targetEnemyByDefault: false,
	    canTargetParty: true,
	    targetAll: MODE.NEVER,
	    userAnimation: "attack",
	    effectSprite: spr_dark_corner,
	    effectOnTarget: MODE.ALWAYS,
	    func: function(_user, _targets)
	    {
	        BattleChangeHP(_user, 15);
	    }
	}
};

global.player =
[
	{
		name: "Amari",
		level: 20,
		xp: 20000,
		hp: 9990,
		hpMax: 9990,
		sanity: 50,
		maxSanity: 50,
		strength: 8,
		sprites: { idle: spr_player_up, attack: spr_player_jump_up, defend: spr_player_left, down: spr_player_fall },
		actions: [global.actionLibrary.attack, global.actionLibrary.healing],
		growth: { hpMax: 10, maxSanity: 10, strength: 2 },
		unlocks: [
			{ level: 2, skill: "healing" },
			{ level: 3, skill: "timesmack" },
			{ level: 5, skill: "confuspell" }
		]
	}
];

global.enemies =
{
	test:
	{
		name: "Creep",
		hp: 20,
		hpMax: 20,
		level: 5,
		xpValue: 10,
		goldValue: 100,
		strength: 6,
		sanity: 100,
		maxSanity: 100,
		sprites: { idle: spr_creep },
		actions: [global.actionLibrary.attack],
		AIscript: function()
		{
			var _action = actions[0];
			var _alive = array_filter(obj_battle_mgr.partyUnits, function(_unit, _index)
			{
				return (_unit.hp > 0);
			});

			if (array_length(_alive) == 0) return -1;

			var _target = _alive[irandom(array_length(_alive) - 1)];
			return [_action, _target];
		}
	},
	
		oddball:
	{
		name: "Oddball",
		hp: 30,
		hpMax: 30,
		level: 3,
		xpValue: 30,
		goldValue: 50,
		strength: 8,
		sanity: 10,
		maxSanity: 100,
		sprites: { idle: spr_monsterthing, attack: spr_monsterthing_hurt },
		actions: [global.actionLibrary.attack, global.actionLibrary.healing],
		AIscript: function()
		{
			var _action = global.actionLibrary.attack;
			if (irandom(99) < 30) _action = global.actionLibrary.healing;

			var _alive = array_filter(obj_battle_mgr.partyUnits, function(_unit, _index)
			{
				return (_unit.hp > 0);
			});

			if (array_length(_alive) == 0) return -1;

			var _target = _alive[irandom(array_length(_alive) - 1)];
			return [_action, _target];
		}
	},


	boss:
	{
	    name: "Dilemma",
	    hp: 300,
	    hpMax: 300,
	    level: 20,
	    strength: 12,
	    sanity: 10,
	    maxSanity: 100,
	    sprites:
	    {
	        idle: spr_creepyfuck,
	        attack: spr_creepyfuck_attack,
	        threttack: spr_creepyfuck_threttack
	    },

	    actions:
	    [
	        global.actionLibrary.attack,
	        global.actionLibrary.threttack,
	        global.actionLibrary.dilemma_crush,
	        global.actionLibrary.dilemma_glitch,
	        global.actionLibrary.dilemma_catastrophe,
	        global.actionLibrary.dilemma_reversal
	    ],

		AIscript: function()
		{
		    var _alive = array_filter(obj_battle_mgr.partyUnits, function(_unit, _index)
		    {
		        return _unit.hp > 0;
		    });

		    if (array_length(_alive) == 0) return -1;

		    var _target = _alive[irandom(array_length(_alive) - 1)];
		    var _hpPercent = hp / hpMax;

		    // PHASE 1 — Testing
		    if (_hpPercent > 0.70)
		    {
		        var _roll = irandom(99);

		        if (_roll < 45)
		        {
		            show_debug_message("[DILEMMA] Uses Attack");
		            return [global.actionLibrary.attack, _target];
		        }

		        if (_roll < 75)
		        {
		            show_debug_message("[DILEMMA] Uses Threttack");
		            return [global.actionLibrary.threttack, _target];
		        }

		        show_debug_message("[DILEMMA] Uses Glitch");
		        return [global.actionLibrary.dilemma_glitch, _target];
		    }

		    // PHASE 2 — Unraveling
		    if (_hpPercent > 0.35)
		    {
		        var _roll = irandom(99);

		        if (_roll < 25)
		        {
		            show_debug_message("[DILEMMA] Uses Attack");
		            return [global.actionLibrary.attack, _target];
		        }

		        if (_roll < 50)
		        {
		            show_debug_message("[DILEMMA] Uses Threttack");
		            return [global.actionLibrary.threttack, _target];
		        }

		        if (_roll < 80)
		        {
		            show_debug_message("[DILEMMA] Uses Crush");
		            return [global.actionLibrary.dilemma_crush, _target];
		        }

		        show_debug_message("[DILEMMA] Uses Reversal");
		        return [global.actionLibrary.dilemma_reversal, _target];
		    }

		    // PHASE 3 — Absolute Chaos
		    var _roll = irandom(99);

		    if (_roll < 20)
		    {
		        show_debug_message("[DILEMMA] Uses Threttack");
		        return [global.actionLibrary.threttack, _target];
		    }

		    if (_roll < 55)
		    {
		        show_debug_message("[DILEMMA] Uses Crush");
		        return [global.actionLibrary.dilemma_crush, _target];
		    }

		    if (_roll < 85)
		    {
		        show_debug_message("[DILEMMA] Uses Catastrophe");
		        return [global.actionLibrary.dilemma_catastrophe, _target];
		    }

		    show_debug_message("[DILEMMA] Uses Glitch");
		    return [global.actionLibrary.dilemma_glitch, _target];
		}
	}
};