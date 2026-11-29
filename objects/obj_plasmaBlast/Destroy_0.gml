var _enemy = instance_nearest(x,y,obj_enemy_parent);
_enemy.hp-=5;

instance_create_depth(x,y,depth-1,obj_boom);