/// Devuelve los datos de la room actual o undefined si no pertenece al sistema de niveles.
function level_get(_room_index) {
    var _room_name = room_get_name(_room_index);

    if (_room_name == "rm_comarca_01") {
        return level_comarca_01();
    }

    return undefined;
}
