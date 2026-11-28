/// Step Event de obj_fade
var _step_alpha = 1 / duration;

if (mode == "entrada") {
    alpha = max(0, alpha - _step_alpha);
    if (alpha <= 0) instance_destroy();
    exit;
}

if (reversing) {
    alpha = max(0, alpha - _step_alpha);
    if (alpha <= 0) {
        instance_destroy();
    }
    exit;
}

alpha = min(1, alpha + _step_alpha);
if (alpha < 1) exit;

var _destination = asset_get_index(destination);
if (_destination == -1) {
    show_debug_message("Aviso: no existe la room destino " + destination + "; se cancela la salida.");
    if (instance_exists(source_exit)) source_exit.blocked_after_failure = true;
    reversing = true;
    exit;
}

if (!room_exists(_destination)) {
    show_debug_message("Aviso: no existe la room destino " + destination + "; se cancela la salida.");
    if (instance_exists(source_exit)) source_exit.blocked_after_failure = true;
    reversing = true;
    exit;
}

var _player = instance_find(obj_player, 0);
if (instance_exists(_player)) global.run.hp = _player.hp;
global.run.spawn_name = destination_spawn;
global.run.fade_in = true;
room_goto(_destination);
