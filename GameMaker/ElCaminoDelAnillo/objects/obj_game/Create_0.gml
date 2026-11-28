/// Create Event de obj_game
show_debug_message("El Camino del Anillo: obj_game iniciado");

level_theme = undefined;
level_definition = level_get(room);

if (is_undefined(level_definition)) {
    // Flujo original para rooms sin datos de nivel (incluida rm_init).
    var _size = sprite_get_width(spr_solid);
    var _floor_y = room_height - _size;

    for (var _x = 0; _x < room_width; _x += _size) {
        instance_create_layer(_x, _floor_y, "Instances", obj_solid);
    }

    instance_create_layer(96, _floor_y - 4, "Instances", obj_player);
    platforms_build(level_comarca_platforms());

    // Los enemigos y las plataformas del prototipo se colocan en el editor de rooms.
    instance_create_layer(0, 0, "Instances", obj_camera);
    instance_create_layer(0, 0, "Instances", obj_hud);
    exit;
}

level_theme = level_definition.theme;
world_build(level_definition);

// La llegada se busca por nombre; al reiniciar la room se conserva el spawn global.
var _spawn = level_definition.spawns[0];
var _has_run = variable_global_exists("run");
if (_has_run) {
    for (var _spawn_i = 0; _spawn_i < array_length(level_definition.spawns); _spawn_i++) {
        if (level_definition.spawns[_spawn_i].name == global.run.spawn_name) {
            _spawn = level_definition.spawns[_spawn_i];
            break;
        }
    }
}

var _player = instance_create_layer(_spawn.x, _spawn.y, "Instances", obj_player);
if (!_has_run) {
    global.run = {hp: _player.max_hp, spawn_name: _spawn.name, fade_in: false};
} else {
    _player.hp = clamp(global.run.hp, 1, _player.max_hp);
}

instance_create_layer(0, 0, "Instances", obj_camera);
instance_create_layer(0, 0, "Instances", obj_hud);
instance_create_layer(0, 0, "Instances", obj_parallax);

if (global.run.fade_in) {
    global.run.fade_in = false;
    if (!instance_exists(obj_fade)) {
        var _fade_in = instance_create_layer(0, 0, "Instances", obj_fade);
        _fade_in.mode = "entrada";
    }
}
