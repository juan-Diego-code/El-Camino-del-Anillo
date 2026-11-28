/// Step Event de obj_exit
if (zone_w <= 0 || zone_h <= 0) exit;

var _player = collision_rectangle(x, y, x + zone_w, y + zone_h, obj_player, false, true);

// Una salida fallida permanece bloqueada hasta abandonar por completo el rectángulo.
if (blocked_after_failure) {
    if (_player == noone) {
        blocked_after_failure = false;
        triggered = false;
    }
    exit;
}

if (triggered || _player == noone || instance_exists(obj_fade)) exit;

triggered = true;
var _fade = instance_create_layer(0, 0, "Instances", obj_fade);
_fade.mode = "salida";
_fade.alpha = 0;
_fade.destination = destination;
_fade.destination_spawn = destination_spawn;
_fade.source_exit = id;
