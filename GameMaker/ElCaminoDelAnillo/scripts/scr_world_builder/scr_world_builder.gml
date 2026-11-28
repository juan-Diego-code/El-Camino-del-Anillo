// Mantiene incluidos los recursos que el constructor resuelve por nombre.
gml_pragma("MarkTagAsUsed", "world_runtime_assets");

/// Crea o recupera una capa con el depth indicado.
function world_layer_get(_name, _depth) {
    if (layer_exists(_name)) return layer_get_id(_name);
    return layer_create(_depth, _name);
}

/// Consulta ocupación del terreno; los bordes laterales y el inferior cierran el mapa.
function world_cell_occupied(_grid, _cx, _cy, _cols, _rows) {
    if (_cx < 0 || _cx >= _cols || _cy >= _rows) return true;
    if (_cy < 0) return false;
    return ds_grid_get(_grid, _cx, _cy) != 0;
}

/// Construye los elementos de una definición de nivel usando el terreno como fuente de datos.
function world_build(_level) {
    var _theme = _level.theme;
    var _cell = 32;
    var _cols = floor(room_width / _cell);
    var _rows = floor(room_height / _cell);

    if (room_width != _level.size[0] || room_height != _level.size[1]) {
        show_debug_message("Aviso: tamaño de " + _level.room + " no coincide con la definición del nivel.");
    }

    // La capa Background vacía de la room pinta un color sólido encima del parallax.
    if (layer_exists("Background")) layer_set_visible("Background", false);

    var _layers = {
        BG_Far: world_layer_get("BG_Far", 900),
        BG_Mid: world_layer_get("BG_Mid", 800),
        BG_Near: world_layer_get("BG_Near", 700),
        Deco_Back: world_layer_get("Deco_Back", 400),
        Tiles_Terrain: world_layer_get("Tiles_Terrain", 100),
        Deco_Front: world_layer_get("Deco_Front", -100),
        FG_Parallax: world_layer_get("FG_Parallax", -300)
    };

    global.world_parallax = [];
    for (var _bg_i = 0; _bg_i < array_length(_theme.parallax); _bg_i++) {
        var _bg = _theme.parallax[_bg_i];
        var _sprite = asset_get_index(_bg.sprite);
        if (_sprite == -1) {
            show_debug_message("Aviso: falta el sprite opcional " + _bg.sprite + ".");
        } else {
            var _bg_element = layer_background_create(variable_struct_get(_layers, _bg.layer), _sprite);
            layer_background_htiled(_bg_element, _bg.tiled);
            layer_background_vtiled(_bg_element, false);
            array_push(global.world_parallax, {
                layer_id: variable_struct_get(_layers, _bg.layer),
                factor_x: _bg.factor_x,
                factor_y: _bg.factor_y,
                base_y: room_height - sprite_get_height(_sprite) + _bg.anchor_y,
                tiled: _bg.tiled
            });
        }
    }

    var _grid = ds_grid_create(_cols, _rows);
    ds_grid_clear(_grid, 0);

    // El suelo aporta dos filas de colisión y un relleno visual hasta el fondo.
    for (var _seg_i = 0; _seg_i < array_length(_level.terrain.ground); _seg_i++) {
        var _segment = _level.terrain.ground[_seg_i];
        var _start = max(0, _segment[0]);
        var _end = min(_cols, _segment[1]);
        var _surface = _segment[2];
        for (var _cx = _start; _cx < _end; _cx++) {
            for (var _cy = _surface; _cy < _rows; _cy++) {
                ds_grid_set(_grid, _cx, _cy, (_cy < _surface + 2) ? 1 : 2);
            }
        }
    }

    // Las plataformas existentes conservan el formato de bloques en píxeles.
    for (var _plat_i = 0; _plat_i < array_length(_level.terrain.platforms); _plat_i++) {
        var _platform = _level.terrain.platforms[_plat_i];
        var _left = floor(_platform[0] / _cell);
        var _top = floor(_platform[1] / _cell);
        for (var _px = 0; _px < _platform[2]; _px++) {
            for (var _py = 0; _py < _platform[3]; _py++) {
                var _gx = _left + _px;
                var _gy = _top + _py;
                if (_gx >= 0 && _gx < _cols && _gy >= 0 && _gy < _rows) {
                    ds_grid_set(_grid, _gx, _gy, 1);
                }
            }
        }
    }

    var _tileset = asset_get_index(_theme.tilesets.ground);
    var _tilemap = -1;
    if (_tileset != -1) {
        _tilemap = layer_tilemap_create(_layers.Tiles_Terrain, 0, 0, _tileset, _cols, _rows);
        for (var _ty = 0; _ty < _rows; _ty++) {
            for (var _tx = 0; _tx < _cols; _tx++) {
                if (ds_grid_get(_grid, _tx, _ty) != 0) {
                    var _mask = 0;
                    if (world_cell_occupied(_grid, _tx, _ty - 1, _cols, _rows)) _mask += 1;
                    if (world_cell_occupied(_grid, _tx + 1, _ty, _cols, _rows)) _mask += 2;
                    if (world_cell_occupied(_grid, _tx, _ty + 1, _cols, _rows)) _mask += 4;
                    if (world_cell_occupied(_grid, _tx - 1, _ty, _cols, _rows)) _mask += 8;
                    var _tile_index = _theme.autotile[_mask];
                    if (_tile_index > 0) tilemap_set(_tilemap, _tile_index, _tx, _ty);
                }
            }
        }
    } else {
        show_debug_message("Aviso: falta el tileset " + _theme.tilesets.ground + "; el terreno usa obj_solid como reserva.");
    }

    for (var _row = 0; _row < _rows; _row++) {
        for (var _col = 0; _col < _cols; _col++) {
            var _cell_value = ds_grid_get(_grid, _col, _row);
            if (_cell_value == 1) {
                var _solid = instance_create_layer(_col * _cell, _row * _cell, "Instances", obj_solid);
                if (_tilemap != -1) _solid.visible = false;
            }
        }
    }
    ds_grid_destroy(_grid);

    for (var _deco_i = 0; _deco_i < array_length(_level.decor); _deco_i++) {
        var _item = _level.decor[_deco_i];
        var _deco_sprite = asset_get_index(_item[0]);
        if (_deco_sprite == -1) {
            show_debug_message("Aviso: falta el sprite decorativo opcional " + _item[0] + ".");
        } else {
            var _deco_layer = variable_struct_get(_layers, _item[3]);
            var _deco_element = layer_sprite_create(_deco_layer, _item[1], _item[2], _deco_sprite);
            layer_sprite_xscale(_deco_element, _item[4].xscale);
            layer_sprite_yscale(_deco_element, _item[4].yscale);
        }
    }

    for (var _exit_i = 0; _exit_i < array_length(_level.exits); _exit_i++) {
        var _exit_data = _level.exits[_exit_i];
        var _exit = instance_create_layer(_exit_data.x, _exit_data.y, "Instances", obj_exit);
        _exit.zone_w = _exit_data.width;
        _exit.zone_h = _exit_data.height;
        _exit.destination = _exit_data.destination;
        _exit.destination_spawn = _exit_data.spawn;
    }
}
