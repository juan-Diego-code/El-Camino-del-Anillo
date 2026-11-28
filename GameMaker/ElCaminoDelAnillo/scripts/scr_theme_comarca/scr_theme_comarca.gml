/// Datos visuales del tema. El constructor del mundo solo interpreta estos valores.
function theme_comarca() {
    return {
        sky_colour: make_colour_rgb(189, 201, 198),
        parallax: [
            {
                layer: "BG_Far",
                depth: 900,
                sprite: "spr_bg_comarca_sky",
                factor_x: 0.95,
                factor_y: 0.95,
                anchor_y: 0,
                tiled: true
            },
            {
                layer: "BG_Mid",
                depth: 800,
                sprite: "spr_bg_comarca_far",
                factor_x: 0.8,
                factor_y: 0.8,
                anchor_y: 0,
                tiled: true
            },
            {
                layer: "BG_Near",
                depth: 700,
                sprite: "spr_bg_shire",
                factor_x: 0.55,
                factor_y: 0.55,
                anchor_y: 0,
                tiled: true
            },
            {
                layer: "FG_Parallax",
                depth: -300,
                sprite: "spr_bg_comarca_near",
                factor_x: 0.2,
                factor_y: 0.2,
                anchor_y: 0,
                tiled: true
            }
        ],
        tilesets: {
            ground: "ts_comarca_ground",
            wood: "ts_comarca_wood",
            cave: "ts_comarca_cave"
        },
        // Índice del tile = máscara + 1. El índice 0 queda reservado al tile vacío.
        autotile: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16],
        decor_sets: {
            homes: ["spr_decor_comarca_house", "spr_decor_comarca_house_large"],
            nature: ["spr_decor_comarca_party_tree", "spr_decor_comarca_bush", "spr_decor_comarca_flower"],
            props: ["spr_decor_comarca_round_door", "spr_decor_comarca_sign", "spr_decor_comarca_fence", "spr_decor_comarca_lantern"]
        }
    };
}
