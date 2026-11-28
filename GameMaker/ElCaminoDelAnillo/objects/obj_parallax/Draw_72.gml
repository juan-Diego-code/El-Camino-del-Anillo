/// Draw Begin Event de obj_parallax
if (!variable_global_exists("world_parallax")) exit;

var _camera_instance = instance_find(obj_camera, 0);
if (_camera_instance == noone) exit;

var _camera_x = camera_get_view_x(_camera_instance.camera);
var _camera_y = camera_get_view_y(_camera_instance.camera);
var _view_h = _camera_instance.cam_h;
var _bottom_camera_y = room_height - _view_h;

for (var _i = 0; _i < array_length(global.world_parallax); _i++) {
    var _layer = global.world_parallax[_i];
    layer_x(_layer.layer_id, _camera_x * (1 - _layer.factor_x));
    layer_y(_layer.layer_id, _layer.base_y + (_camera_y - _bottom_camera_y) * (1 - _layer.factor_y));
}
